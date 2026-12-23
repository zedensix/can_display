// The pod's sled (pod.ts): 2 thin plates back to back across the can's
// middle, the Pico on the top one, the MCP2515 under the other, so the can
// is one board long instead of two. Each prints flat, its standoffs and
// heat-staked pins up. At the front, 2 arms reach out along the funnel to
// wings that sit in front of its rim; the wires go between the arms.
//
// The Pico's USB socket is at the back, for the converter's plug through
// the can's end, its display pins at the front (GP17 to GP22); the
// MCP2515's terminal is at the back too, its header at the front.

import type { ScadObject } from "scad-js";
import { cylinder, difference, polygon, union } from "scad-js";
import type { Config } from "../shared/config";
import { box, PICO_ROWS_APART } from "../shared/geometry";
import type { Pod } from "./pod";

type Hole = [x: number, z: number];

export class Sled {
  readonly c: Config;
  /** The wings' front, the plates' front edge between the arms, and their back end. */
  readonly front: number;
  readonly plateFront: number;
  readonly end: number;
  /** The wings' ends, from the middle. */
  readonly wingEnd: number;
  /** The boards along z. */
  readonly pico: [number, number];
  readonly mcp: [number, number];
  /** The USB socket's middle, in y, either way up the Pico goes; the MCP2515's terminal's. */
  readonly usbY: [number, number];
  readonly terminalY: number;

  constructor(readonly pod: Pod) {
    this.c = pod.c;
    const { pod: p, bar: b, boards, enclosure: h, clearance } = this.c;
    this.front = p.rimStart - p.wingLength;
    this.plateFront = pod.front.thickness + p.wireRoom;
    this.wingEnd = pod.rimOut - 0.5;
    const pico0 = this.plateFront + 1;
    this.pico = [pico0, pico0 + boards.pico.width];
    // The socket's mouth against the can's back end.
    this.end = this.pico[1] + h.picoUsbOverhang;
    const mcp1 = this.end - p.terminalRoom;
    this.mcp = [mcp1 - boards.mcp2515.width, mcp1];
    const face = p.plateThickness + h.picoStandoff;
    this.usbY = [face - 1.3, face + h.picoPcbThickness + 1.3];
    this.terminalY = -(p.plateThickness + b.mcpStandoff + b.mcpPcbThickness + b.mcpTallest / 2);

    if (this.mcp[0] < this.plateFront) {
      throw new Error("pod: the MCP2515 is longer than the sled: check pod.terminalRoom");
    }
    const picoTop = face + h.picoPcbThickness + 5; // its debug connector
    if (Math.hypot(boards.pico.length / 2, picoTop) + clearance > pod.canIn) {
      throw new Error("pod: the Pico doesn't fit in the can: check pod.canDiameter");
    }
    const mcpFace = p.plateThickness + b.mcpStandoff + b.mcpPcbThickness;
    if (
      Math.hypot(boards.mcp2515.length / 2, mcpFace) + clearance > pod.canIn ||
      Math.hypot(5, mcpFace + b.mcpTallest) + clearance > pod.canIn
    ) {
      throw new Error("pod: the MCP2515 doesn't fit in the can: check pod.canDiameter and bar.mcpTallest");
    }
  }

  /** A half's outline, x by z: the plate, the arms along the funnel, the wings in front of its rim. */
  private outline(): [number, number][] {
    const { pod: p } = this.c;
    const { rimIn, canStart, canIn } = this.pod;
    const play = 0.5; // inside the can and its funnel
    const half = canIn - play;
    const armOut = rimIn - play;
    const bend = canStart - (rimIn - canIn); // where the funnel's inside starts to narrow
    const inner = p.wingInner;
    // The arm's inside edge, parallel to the funnel, armWidth in from its outside one: x + z is constant along both.
    const inside = half + canStart - p.armWidth * Math.SQRT2;
    const innerBend = inside - inner;
    const innerEnd = inside - this.plateFront;
    const right: [number, number][] = [
      [innerEnd, this.plateFront],
      [inner, innerBend],
      [inner, this.front],
      [this.wingEnd, this.front],
      [this.wingEnd, p.rimStart],
      [armOut, p.rimStart],
      [armOut, bend],
      [half, canStart],
      [half, this.end],
    ];
    return [...right, ...right.map(([x, z]): [number, number] => [-x, z]).reverse()];
  }

  /**
   * A half as it lies on the bed: the outline, z along the bed's y (away
   * from it for flip = -1), the standoffs, their pins, the zip tie's slots.
   */
  private half(flip: 1 | -1, standoffs: ScadObject): ScadObject {
    const { pod: p } = this.c;
    const [w, l] = p.zipSlot;
    const z0 = this.mcp[1] + 0.5;
    const slot = (x: number) => box(x, x + w, ...this.along(flip, z0, z0 + l), -1, p.plateThickness + 1);
    return difference(
      union(polygon(this.outline().map(([x, z]) => [x, flip * z])).linear_extrude(p.plateThickness), standoffs),
      slot(3.5),
      slot(-3.5 - w),
    );
  }

  private along(flip: 1 | -1, z0: number, z1: number): [number, number] {
    return flip > 0 ? [z0, z1] : [-z1, -z0];
  }

  /** A board's 4 holes, its width along z. */
  private holes(z: [number, number], board: { holesApartX: number; holesApartY: number }): Hole[] {
    const middle = (z[0] + z[1]) / 2;
    return [-1, 1].flatMap((sz) =>
      [-1, 1].map((sx): Hole => [(sx * board.holesApartY) / 2, middle + (sz * board.holesApartX) / 2]),
    );
  }

  /** The Pico's half, on the bed: its standoffs cut flat inside, so its USB socket passes either way up (shared/case.ts). */
  get picoHalf(): ScadObject {
    const { pod: p, boards, enclosure: h, clearance } = this.c;
    const t = p.plateThickness;
    const top = t + h.picoStandoff;
    const gap = boards.pico.usbSocketWidth / 2 + clearance;
    const holes = this.holes(this.pico, boards.pico);
    const post = (d: number, z0: number, z1: number, [x, z]: Hole) =>
      cylinder(z1 - z0, d / 2, { center: false }).translate([x, -z, z0]);
    const middle = (this.pico[0] + this.pico[1]) / 2;
    return this.half(
      -1,
      union(
        difference(
          union(...holes.map((hole) => post(h.standoffDiameter, t - 0.01, top, hole))),
          box(-gap, gap, -this.end - 1, 0, t, top + 1),
        ),
        ...holes.map((hole) =>
          post(
            boards.pico.holeDiameter - 2 * clearance,
            top - 0.01,
            top + h.picoPcbThickness + (hole[1] > middle ? h.stakeNearUsb : h.stakeLength),
            hole,
          ),
        ),
      ),
    );
  }

  /** The MCP2515's half, on the bed. */
  get mcpHalf(): ScadObject {
    const { pod: p, bar: b, boards, enclosure: h, clearance } = this.c;
    const t = p.plateThickness;
    const top = t + b.mcpStandoff;
    return this.half(
      1,
      union(
        ...this.holes(this.mcp, boards.mcp2515).flatMap(([x, z]) => [
          cylinder(b.mcpStandoff + 0.01, b.mcpStandoffDiameter / 2, { center: false }).translate([x, z, t - 0.01]),
          cylinder(b.mcpPcbThickness + h.stakeLength + 0.01, boards.mcp2515.holeDiameter / 2 - clearance, {
            center: false,
          }).translate([x, z, top - 0.01]),
        ]),
      ),
    );
  }

  /** Both halves in place, back to back across y = 0. */
  get assembled(): ScadObject {
    return union(this.picoHalf.rotate([-90, 0, 0]), this.mcpHalf.rotate([90, 0, 0]));
  }

  /** The boards in place: for the pictures, never printed. */
  get modules(): ScadObject {
    const { pod: p, bar: b, boards, enclosure: h } = this.c;
    const y = p.plateThickness + h.picoStandoff;
    const top = y + h.picoPcbThickness;
    const [z0, z1] = this.pico;
    const w = boards.pico.length / 2;
    const m = -(p.plateThickness + b.mcpStandoff);
    const face = m - b.mcpPcbThickness;
    const [m0, m1] = this.mcp;
    const mw = boards.mcp2515.length / 2;
    const row = PICO_ROWS_APART / 2;
    return union(
      box(-w, w, y, top, z0, z1).color("green"),
      ...[-row, row].map((x) => box(x - 1.27, x + 1.27, y - h.picoHeaderHeight, y, z0 + 1, z1 - 1).color("black")),
      box(-4, 4, top, top + 2.6, z1 - 4, z1 + h.picoUsbOverhang).color("silver"),
      box(-mw, mw, face, m, m0, m1).color("navy"),
      box(-5, 5, face - b.mcpTallest, face, m1 - 7.5, m1).color("deepskyblue"), // terminal: H, L
      box(-8.9, 8.9, face - 2.5, face, m0 + 1.5, m0 + 4).color("black"), // header: 7 pins
    );
  }
}
