// A honeycomb like the gauge adapter's grille, for the pod's vents.

import type { ScadObject } from "scad-js";
import { cylinder, union } from "scad-js";
import type { Rect } from "../shared/geometry";

/**
 * The centers of a honeycomb's cells, each cell a hexagon r across its
 * corners, wall between two: every cell inside the ring rMin..rMax, clear
 * of each rect by wall.
 */
export function honeycomb(
  r: number,
  wall: number,
  rMin: number,
  rMax: number,
  keepOut: Rect[] = [],
): [number, number][] {
  const pitch = r * Math.sqrt(3) + wall; // between 2 cells' centers, across their flats
  const rowPitch = (pitch * Math.sqrt(3)) / 2;
  const cells: [number, number][] = [];
  const rows = Math.ceil(rMax / rowPitch);
  for (let i = -rows; i <= rows; i++) {
    for (let j = -rows - 1; j <= rows + 1; j++) {
      const x = j * pitch + (Math.abs(i) % 2) * (pitch / 2);
      const y = i * rowPitch;
      const d = Math.hypot(x, y);
      const clear = keepOut.every(
        ([x0, x1, y0, y1]) => x + r + wall < x0 || x - r - wall > x1 || y + r + wall < y0 || y - r - wall > y1,
      );
      if (d - r >= rMin && d + r <= rMax && clear) cells.push([x, y]);
    }
  }
  return cells;
}

/** The cells as hexagonal holes along z, z0..z1. */
export function cellHoles(cells: [number, number][], r: number, z0: number, z1: number): ScadObject {
  return union(
    ...cells.map(([x, y]) =>
      cylinder(z1 - z0, r, { center: false, $fn: 6 })
        .rotate([0, 0, 30])
        .translate([x, y, z0]),
    ),
  );
}
