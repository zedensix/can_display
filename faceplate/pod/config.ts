// Dimensions (mm) of the vent pod, part of shared/config.ts's, which
// data/measured.json overrides. The pod (pod.ts): the dash in the driver's
// round air vent, in place of a 52 mm gauge. Seen from the back: x across,
// y up, the front at z = 0, z into the vent. The MCP2515's mount is the
// bar's (bar.mcp* in bar/config.ts), the Pico's enclosure's.
export const pod = {
  // The outside, read off the gauge's printed adapter (its STL is in the git history: README.md).
  bodyDiameter: 83, // what the vent's OEM ring holds
  lipDiameter: 73, // the front, on the driver's side
  lipLength: 2.2, // then a 45 degree step out to bodyDiameter (the adapter's is steeper: this one prints front down)
  depth: 24.5, // from the front to the body's back edge, where the ears are
  earWidth: 3, // the 2 ears at the back edge: across
  earOut: 1.5, // how far they stand out of the body
  earThickness: 2.5, // front to back
  earAngle: 0, // the ears' angle: 0 is left and right of the display; turn them if the vent wants them elsewhere
  wall: 2, // the body's wall
  // The front: the display as high, the encoder as low as the lip lets them.
  displayY: 3.4, // the display board's middle, above the pod's center
  shaftY: -24.7, // the encoder's shaft, under it
  // The can: a funnel in the body's open back, narrowing at 45 degrees to a
  // tube in the duct. 3 countersunk M3x8 screws go through the body's side
  // into the funnel's rim.
  canDiameter: 52, // the gauge's own: known to fit the duct
  canWall: 1.6,
  rimStart: 12, // the rim's front face, from the pod's front: the sled's wings rest on it
  rimLength: 5, // then the funnel narrows
  rimWall: 6, // what the screws bite into
  funnelWall: 2.8, // the funnel's, measured across (2 mm through)
  capThickness: 2.5, // the can's back end
  screwDiameter: 3.4, // an M3's hole through the body
  screwHead: 6, // its countersunk head
  screwPilot: 2.5, // the hole it bites into, in the rim
  // The sled: 2 plates back to back, the Pico on one, the MCP2515 on the
  // other, each printed flat.
  plateThickness: 1.6, // each half
  wireRoom: 20, // from the display board's back to the sled: the wires (19 wasn't enough on the bar, for the display and the Pico both)
  armWidth: 7, // the arms from the sled out to the rim, measured across
  wingLength: 5, // the arms' ends, in front of the rim: front to back
  wingInner: 28.5, // from the middle to the arms' inside: past the display's solder joints
  ribDepth: 1.4, // the can's ribs the sled slides between, from its wall inward
  ribWidth: 1.2,
  terminalRoom: 8.5, // from the MCP2515's terminal to the sled's end: CAN-H and CAN-L, and the zip tie that holds their cable
  zipSlot: [2.5, 3], // the zip tie's 2 slots through the sled, across and along
  plugHeight: 8, // the converter's plug, its overmold, across the thin way
  // The vents, a honeycomb like the adapter's grille (vents.ts).
  ventCell: 1.8, // each cell, center to corner
  ventWall: 0.8, // between two cells: 2 lines of a 0.4 mm nozzle
};
