# The vent pod

![Pod, from the driver's side](renders/pod-front.png) ![Pod, cut open](renders/pod-open.png)

The dash in the driver's round air vent instead of on the column, where a
52 mm gauge sat in a printed adapter (its STL, too big to keep here:
`git show 2eb66c3^:faceplate/pod/resources/gauge_vent.stl`). The display and
the encoder are in the face, the Pico and the MCP2515 behind them in the
duct, back to back. It reaches 57 mm behind the adapter's back (15 cm and
more are free there), plus the plug and its cable. The converter stays out,
on the cable. Not printed yet: the first one is a test fit.

The display's board (58 x 37.5 mm) doesn't fit in a 52 mm gauge's body, so
the face replaces the adapter rather than going in it. Four parts, printed
with no supports:

- **The face** (`pod-face`) has the adapter's outside: its 73 mm lip on
  the driver's side, the 83 mm body in the vent's OEM ring, the 2 ears at
  the back. The step between the two is a 45 degree bevel, steeper on the
  adapter: the face prints front down. It's a cup open at the back, so the
  display and the encoder go in from there, and the soldering iron too.
  If the vent wants the ears elsewhere than left and right of the display,
  set `pod.earAngle`.
- **The can** (`pod-can`) closes the cup: a funnel, then a 52 mm tube into
  the duct. 3 countersunk M3x8 screws go through the cup's side into the
  funnel's rim. Its back end has the opening for the converter's plug and
  the hole for the CAN cable. It prints on that end.
- **The sled's 2 halves** (`pod-sled-pico`, `pod-sled-can`) go back to
  back into the can, between its ribs, with no screw: their wings are held
  between the can's rim and 2 pads in the face. Each prints flat.

![Face, from the back](renders/pod-face-back.png) ![The sled's halves](renders/pod-sled.png)

The vent still blows, through a honeycomb: in through the can's back end
and through the funnel around it, along the boards, and out around the
display. The display takes most of the face, so expect a lot less air than
with the adapter. In winter the electronics sit in hot air from that vent:
keep it off the hottest setting, and print in ASA (or PETG at least), not
PLA.

## Putting it together

1. Put the display on its 4 pins and the encoder on its 2, and melt the
   pins into heads with the soldering iron. The encoder's board goes with
   its 2 holes at the bottom, away from the display.
2. Do the same with the Pico and the MCP2515 on their halves. The Pico's
   USB socket and the MCP2515's terminal are at the back. The Pico goes
   either way up.
3. Solder the wires (no Dupont plug fits): the display's to the Pico's
   front end, where its pins are, the encoder's, and the MCP2515's around
   the sled's front edge. There are 20 mm between the display and the sled
   (`pod.wireRoom`).
4. Hold the CAN cable with a zip tie through the 2 slots behind the
   MCP2515, so pulling on it doesn't pull on the terminal.
5. Thread the cable through the can's hole, slide the sled in, close the
   face on it and put in the 3 screws.
6. Push the converter's plug into the Pico through the can's back end.

To flash over USB, take the pod out of the vent and swap the plug; the
Android app updates it in place.

Measure these before printing: the encoder's board and its holes, and the
MCP2515's terminal (`bar.mcpTallest`, shared with the bar). The
dimensions are in [`config.ts`](config.ts), the modules' in
[`shared/config.ts`](../shared/config.ts). `mise run pod` opens it in
OpenSCAD, cut open.
