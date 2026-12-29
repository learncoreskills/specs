# Group 20 (g4 geometry) briefs
Shared: all six are text-only quizzes (no figure shown, child reads a description and taps a word). Redesign each so a drawn figure is shown and the child manipulates or taps ON it. Reuse existing engine scenes (activity-engine/scenes) first; targets >=44px, reduced-motion = no animation, static highlight; aria-label describes the figure (key-based, en+fr). French ~30% longer: term labels only, no sentences baked in SVG.

## points-lines-segments-rays-parallel-perpendicular (G4.GEO.1) REDESIGN
Objective: recognise and build lines/segments/rays, parallel/perpendicular. Scene: SVG figure scene; tap-to-classify the drawn object (endpoints show as dots, arrows as arrowheads). Ladder: L1 segment/ray/line tap-sort; L2 pick the parallel/perpendicular pair in a rectangle/grid map. Feedback: ray vs line (arrowhead at both ends?), perpendicular vs "just crossing" (show right-angle square).
Keys: geo.lines.{segment,ray,line,parallel,perpendicular}, geo.lines.prompt.which, geo.lines.hint.{endpoints,arrows,rightAngle}, geo.lines.aria.figure.

## names-acute-right-obtuse-straight-reflex-angles (G4.GEO.2) REDESIGN
Objective: classify drawn angles. Scene: draggable angle arm (reuse any rotation/dial scene) - child opens the arm to a target type, or sorts shown angles into 5 bins. Ladder: L1 acute/right/obtuse; L2 straight/reflex, 180/250 degrees. Feedback: compare against a right-angle corner overlay; reflex = measure the outside arc.
Keys: geo.angle.{acute,right,obtuse,straight,reflex}, geo.angle.prompt.{make,sort}, geo.angle.hint.{compareCorner,outsideArc}, geo.angle.aria.arm.

## classifies-triangles-by-sides-and-angles (G4.GEO.5) REDESIGN
Objective: classify drawn triangles by sides and angles. Scene: triangle shown with tick marks / right-angle box; child taps sorting bins (two axes). Ladder: L1 sides by tick marks; L2 angles, then both. Seeded numeric variants (sides e.g. 5,5,8; angles e.g. 100,40,40). Feedback: count the ticks; obtuse = one angle over 90.
Keys: geo.tri.{equilateral,isosceles,scalene,right,acute,obtuse}, geo.tri.prompt.{bySides,byAngles}, geo.tri.hint.{countTicks,bigAngle}, geo.tri.aria.figure.

## distinguishes-regular-from-irregular-polygons (G4.GEO.6) REDESIGN
Objective: reason about equal sides AND equal angles. Currently text true/false. Scene: show a polygon with measurement ticks; child drags into "regular / irregular" bins, or tweaks a vertex to see it break. Ladder: L1 square/rectangle/hexagon; L2 rhombus (equal sides, unequal angles), 3-4-5 triangle. Feedback: "equal sides is not enough" with rhombus angle marks.
Keys: geo.poly.{regular,irregular}, geo.poly.prompt.sort, geo.poly.hint.{sidesOnly,anglesOnly}, geo.poly.aria.figure.

## finds-lines-of-symmetry (G4.GEO.7) REDESIGN
Objective: find ALL lines of symmetry. Currently reads a shape name and types a number. Scene: shape drawn; child taps/draws candidate mirror lines (fold animation, static fold preview if reduced motion); count then confirmed. Ladder: L1 kite, rectangle, equilateral triangle; L2 square (diagonals), pentagon, hexagon, plus non-regular figures. Feedback: rectangle diagonals do NOT fold onto itself (show mismatch).
Keys: geo.sym.prompt.{tapLines,howMany}, geo.sym.hint.{diagonalRect,foldMismatch}, geo.sym.feedback.{found,more}, geo.sym.aria.{shape,line}.

## names-parts-of-a-circle (G4.GEO.8 partial) REDESIGN
Objective: name centre/radius/diameter and use d=2r. Scene: circle with highlighted segment, child taps the labelled chip; L2 radius->diameter via a draggable length ruler. Feedback: radius stops at the edge; diameter passes through the centre.
Keys: geo.circle.{centre,radius,diameter,edge}, geo.circle.prompt.{whichPart,diameterOf}, geo.circle.hint.{halfAcross,throughCentre}, geo.circle.aria.figure.

## NEW briefs
NEW symmetric-completion (G4.GEO.7): colour squares on a grid to mirror a figure across a vertical/horizontal/diagonal line; en+fr keys geo.mirror.*.
NEW compass-circle (G4.GEO.8): drag compass to draw circle of given radius; keys geo.compass.*.
