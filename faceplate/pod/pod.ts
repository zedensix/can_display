// The vent pod: the dash in the driver's round air vent, where a 52 mm gauge
// sat in a printed adapter, its boards in the duct's depth.
//
// - The face takes the adapter's outside, a cup open at the back: the
//   display in landscape behind its window, the encoder under it, both on
//   heat-staked pins, put in and melted from the open back.
// - The can closes it: a funnel whose rim goes into the cup, held by 3
//   screws through the cup's side, then a tube into the duct. Its back end
//   has the opening for the converter's plug and the CAN cable's hole.
// - The sled (sled.ts) slides into the can from the front, between 2 pairs
//   of ribs. Its wings are held between the can's rim and 2 pads in the cup.
//
// Seen from the back: x across, y up, the front at z = 0, z into the vent.
// Every part prints with no supports: the face front down, the can on its
// back end, the sled's halves flat.

import type { ScadObject } from "scad-js";
import { cylinder, difference, intersection, union } from "scad-js";
import type { Config } from "../shared/config";
import type { Front } from "../shared/front";
import { box, ENCODER_PINS, PITCH, type Rect } from "../shared/geometry";
import { display, encoder } from "../shared/mockups";
import { Sled } from "./sled";
import { cellHoles, honeycomb } from "./vents";

const SCREW_ANGLES = [90, 210, 330];

/** A cylinder along z through z0..z1, radius r (or r0 at z0 to r1 at z1), centered on (x, y). */
function alongZ(z0: number, z1: number, r: number | [number, number], x = 0, y = 0): ScadObject {
  return cylinder(z1 - z0, r, { center: false }).translate([x, y, z0]);
}

export class Pod {
  /** Where the step from the lip ends, at the body's full diameter. */
  readonly stepEnd: number;
  /** The rim's outside and inside, where the funnel starts to narrow, and the can's inside. */
  readonly rimOut: number;
  readonly rimIn: number;
  readonly funnelStart: number;
  readonly canIn: number;
  /** Where the funnel's inside meets the can's. */
  readonly canStart: number;
  readonly sled: Sled;
  /** The can's back end: its inner face, and its outer one. */
  readonly capFace: number;
  readonly canEnd: number;

  constructor(
    readonly c: Config,
    readonly front: Front,
  ) {
    const { pod: p, display: d, encoder: e, clearance } = c;
    this.stepEnd = p.lipLength + (p.bodyDiameter - p.lipDiameter) / 2;
    this.rimOut = p.bodyDiameter / 2 - p.wall - clearance;
    this.rimIn = this.rimOut - p.rimWall;
    this.funnelStart = p.rimStart + p.rimLength;
    this.canIn = p.canDiameter / 2 - p.canWall;
    this.canStart = this.funnelStart + this.rimOut - p.funnelWall - this.canIn;
    this.sled = new Sled(this);
    this.capFace = this.sled.end + clearance;
    this.canEnd = this.capFace + p.capThickness;

    // A layout that can't work stops the build with the key to fix.
    const boardCorner = Math.hypot(d.pcbLength / 2 + clearance, p.displayY + d.pcbWidth / 2 + clearance);
    if (boardCorner > this.cupIn(front.thickness - d.pcbThickness) + p.wall - 1) {
      throw new Error("pod: under 1 mm around the display's board: check pod.displayY");
    }
    const encoderCorner = Math.hypot(e.boardLength / 2, -p.shaftY + e.boardWidth / 2);
    if (encoderCorner + clearance > this.cupIn(front.encoderBoardFace)) {
      throw new Error("pod: the encoder's board runs into the wall: check pod.shaftY");
    }
    if (p.displayY - d.pcbWidth / 2 < p.shaftY + e.boardWidth / 2) {
      throw new Error("pod: the encoder's board overlaps the display's: check pod.displayY and pod.shaftY");
    }
    if (front.encoderBoardFace + e.pcbThickness + 2 > p.rimStart) {
      throw new Error("pod: the can's rim reaches the encoder's board: check pod.rimStart");
    }
  }

  /** The cup's inside radius at z: a wall inside the step, then the body. */
  private cupIn(z: number): number {
    const { pod: p } = this.c;
    return Math.min(p.lipDiameter / 2 + Math.max(0, z - p.lipLength), p.bodyDiameter / 2) - p.wall;
  }

  /** The front's display cutouts or mockup, turned to landscape, the board's middle at displayY. */
  private displayed(o: ScadObject): ScadObject {
    const { display: d, pod: p } = this.c;
    return o.rotate([0, 0, -90]).translate([d.pcbLength / 2, p.displayY, 0]);
  }

  /** The front's encoder cutouts or mockup, under the display, turned over: the pins of its board's 2 holes at the bottom, clear of the display. */
  private encoderPlaced(o: ScadObject): ScadObject {
    return o.translate([0, -this.front.shaftY, 0]).rotate([0, 0, 180]).translate([0, this.c.pod.shaftY, 0]);
  }

  /** The pins through the display board's 4 holes. */
  private get displayStakes(): ScadObject {
    const { display: d, enclosure: h, pod: p, clearance } = this.c;
    const t = this.front.thickness;
    return union(
      ...[-1, 1].flatMap((sx) =>
        [-1, 1].map((sy) =>
          alongZ(
            t - d.pcbThickness - 0.01,
            t + h.stakeLength,
            d.holeDiameter / 2 - clearance,
            (sx * d.holesApartY) / 2,
            p.displayY + (sy * d.holesApartX) / 2,
          ),
        ),
      ),
    );
  }

  /** The pins through the encoder board's 2 holes, on 2 of its standoffs (the bar's, bar.ts). */
  private get encoderStakes(): ScadObject {
    const { encoder: e, enclosure: h, clearance } = this.c;
    const f = this.front;
    return union(
      ...f.encoderBoardStandoffs
        .filter(([, y]) => y > f.shaftY)
        .map(([x, y]) =>
          alongZ(
            f.encoderBoardFace - 0.01,
            f.encoderBoardFace + e.pcbThickness + h.stakeLength,
            e.holeDiameter / 2 - clearance,
            x,
            y,
          ),
        ),
    );
  }

  /** Room for the solder joints of the encoder board's header, on its front, in the front's frame. */
  private get headerRelief(): ScadObject {
    const { encoder: e } = this.c;
    const f = this.front;
    const half = (ENCODER_PINS * PITCH) / 2;
    const z = f.encoderBoardFace;
    return box(e.pinsFromShaft - 1.5, e.pinsFromShaft + 1.5, f.shaftY - half, f.shaftY + half, z - 1.5, z + 1);
  }

  /** The adapter's outside: the lip, the step, the body, the 2 ears. */
  private get body(): ScadObject {
    const { pod: p } = this.c;
    const r = p.bodyDiameter / 2;
    const rl = p.lipDiameter / 2;
    return union(
      alongZ(0, p.lipLength, rl),
      alongZ(p.lipLength - 0.01, this.stepEnd, [rl, r]),
      alongZ(this.stepEnd - 0.01, p.depth, r),
      ...[0, 180].map((side) =>
        box(r - 0.5, r + p.earOut, -p.earWidth / 2, p.earWidth / 2, p.depth - p.earThickness, p.depth).rotate([
          0,
          0,
          p.earAngle + side,
        ]),
      ),
    );
  }

  /** The cup's inside, from the front's back out through the open back. */
  private get room(): ScadObject {
    const { pod: p } = this.c;
    const t = this.front.thickness;
    const widest = p.bodyDiameter / 2 - p.wall;
    return union(alongZ(t, this.stepEnd + 0.01, [this.cupIn(t), widest]), alongZ(this.stepEnd, p.depth + 1, widest));
  }

  /** The 2 pads that hold the sled's wings against the can's rim, up from the front's back. */
  private get pads(): Rect[] {
    const x0 = this.sled.wingEnd - 5;
    const x1 = this.c.pod.lipDiameter / 2 + 1;
    return [
      [-x1, -x0, -3, 3],
      [x0, x1, -3, 3],
    ];
  }

  /** The front's vents, around the display's board, the encoder's and the pads. */
  private get faceVents(): ScadObject {
    const { pod: p, display: d, encoder: e, clearance } = this.c;
    const t = this.front.thickness;
    const x = d.pcbLength / 2 + clearance;
    const y = d.pcbWidth / 2 + clearance;
    const ex = e.boardLength / 2 + clearance;
    const ey = e.boardWidth / 2 + clearance;
    const cells = honeycomb(p.ventCell, p.ventWall, 0, p.lipDiameter / 2 - 1.2, [
      [-x, x, p.displayY - y, p.displayY + y],
      [-ex, ex, p.shaftY - ey, p.shaftY + ey],
      ...this.pads,
    ]);
    return cellHoles(cells, p.ventCell, -1, t + 1);
  }

  /** One of the 3 screws' holes: a cylinder outward from the axis, radius r (or r0 to r1), from d0 to d1 off it. */
  private screwHoles(d0: number, d1: number, r: number | [number, number]): ScadObject {
    const { pod: p } = this.c;
    const z = p.rimStart + p.rimLength / 2;
    return union(
      ...SCREW_ANGLES.map((angle) =>
        cylinder(d1 - d0, r, { center: false })
          .rotate([0, 90, 0])
          .translate([d0, 0, z])
          .rotate([0, 0, angle]),
      ),
    );
  }

  /** The face, as built: front at z = 0, its back open. */
  get face(): ScadObject {
    const f = this.front;
    const { pod: p, clearance } = this.c;
    const r = p.bodyDiameter / 2;
    const sink = (p.screwHead - p.screwDiameter) / 2;
    const padEnd = this.sled.front - clearance;
    return union(
      difference(
        union(
          difference(this.body, this.room),
          // Cut below by the display's board and the encoder's body.
          this.encoderPlaced(f.encoderStandoffs),
          intersection(
            union(...this.pads.map(([x0, x1, y0, y1]) => box(x0, x1, y0, y1, f.thickness - 0.01, padEnd))),
            this.body,
          ),
        ),
        this.displayed(union(f.displayWindow, f.displayPockets)),
        this.encoderPlaced(union(f.encoderCutouts, this.headerRelief)),
        this.faceVents,
        this.screwHoles(this.rimOut - 1, r + 1, p.screwDiameter / 2),
        this.screwHoles(r - sink, r + 0.01, [p.screwDiameter / 2, p.screwHead / 2]),
      ),
      this.displayStakes,
      this.encoderPlaced(this.encoderStakes),
    );
  }

  /** The funnel and the tube's outside. */
  private get canOutside(): ScadObject {
    const { pod: p } = this.c;
    const r = p.canDiameter / 2;
    const narrowed = this.funnelStart + this.rimOut - r;
    return union(
      alongZ(p.rimStart, this.funnelStart, this.rimOut),
      alongZ(this.funnelStart - 0.01, narrowed, [this.rimOut, r]),
      alongZ(narrowed - 0.01, this.canEnd, r),
    );
  }

  /** The can's inside: through the rim, then narrowing with the funnel to the tube. */
  private get canInside(): ScadObject {
    const { pod: p } = this.c;
    const narrowing = this.canStart - (this.rimIn - this.canIn);
    return union(
      alongZ(p.rimStart - 1, narrowing + 0.01, this.rimIn),
      alongZ(narrowing, this.canStart, [this.rimIn, this.canIn]),
      alongZ(this.canStart - 0.01, this.capFace, this.canIn),
    );
  }

  /** The openings through the can's back end: the plug's, wide enough whichever way up the Pico goes, and the CAN cable's. */
  private get capOpenings(): Rect[] {
    const { enclosure: h, pod: p } = this.c;
    const w = h.usbSlotWidth / 2;
    const [low, high] = this.sled.usbY;
    const r = h.cableHole / 2;
    const y = this.sled.terminalY;
    return [
      [-w, w, low - p.plugHeight / 2, high + p.plugHeight / 2],
      [-r, r, y - r, y + r],
    ];
  }

  /** The can, as built. */
  get can(): ScadObject {
    const { pod: p, clearance } = this.c;
    const [plug, cable] = this.capOpenings;
    const plate = p.plateThickness + clearance;
    const [z0, z1] = [this.capFace - 1, this.canEnd + 1];
    const capVents = honeycomb(p.ventCell, p.ventWall, 0, this.canIn - 1, [
      plug,
      cable,
      [-this.canIn, this.canIn, -plate, plate],
    ]);
    const funnelVents = honeycomb(p.ventCell, p.ventWall, p.canDiameter / 2 + 0.3, this.rimIn - 0.3);
    return difference(
      union(
        difference(this.canOutside, this.canInside),
        ...[-1, 1].flatMap((sx) =>
          [-1, 1].map((sy) => {
            const x: [number, number] = [this.canIn - p.ribDepth, this.canIn + 0.5];
            const y: [number, number] = [plate, plate + p.ribWidth];
            return box(
              ...(sx < 0 ? ([-x[1], -x[0]] as const) : x),
              ...(sy < 0 ? ([-y[1], -y[0]] as const) : y),
              this.canStart,
              this.capFace + 0.01,
            );
          }),
        ),
      ),
      box(...plug, z0, z1),
      alongZ(z0, z1, this.c.enclosure.cableHole / 2, 0, this.sled.terminalY),
      cellHoles(capVents, p.ventCell, z0, z1),
      cellHoles(funnelVents, p.ventCell, p.rimStart - 1, this.canStart + 5),
      this.screwHoles(this.rimIn - 1, this.rimOut + 1, p.screwPilot / 2),
    );
  }

  /** Each part to print, as it lies on the bed. */
  get print(): Record<string, ScadObject> {
    return {
      "pod-face": this.face,
      "pod-can": this.can.rotate([180, 0, 0]).translate([0, 0, this.canEnd]),
      "pod-sled-pico": this.sled.picoHalf,
      "pod-sled-can": this.sled.mcpHalf,
    };
  }

  /** The modules in place, the encoder's bent pins cut (its wires are soldered on its legs): for the pictures, never printed. */
  get modules(): ScadObject {
    const cut = alongZ(-50, this.front.encoderBoardFace + 6, this.cupIn(this.front.encoderBoardFace) - 0.2);
    // The header's pins cut flush with its plastic.
    const flush = box(-50, 50, -50, 50, -1, this.front.thickness + 2.5);
    return union(
      intersection(this.displayed(display(this.c, this.front)), flush),
      intersection(this.encoderPlaced(encoder(this.c, this.front)), cut),
      this.sled.modules,
    );
  }

  /** Everything in place, or with the face and the can cut open: for the pictures, never printed. */
  assembly(open: boolean): ScadObject {
    const shown = (o: ScadObject) => (open ? difference(o, box(0, 60, -60, 60, -10, 200)) : o);
    return union(
      shown(this.face).color("gold"),
      shown(this.can).color("silver"),
      this.sled.assembled.color("tomato"),
      this.modules,
    );
  }
}
