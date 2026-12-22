# Two acyclic color classes in orientations of planar graphs

## Original statement

Can the vertices of every orientation of a finite simple planar graph be colored with two colors so that each color class induces an acyclic digraph?

## Source or original work

Víctor Neumann-Lara posed the conjecture in 1985. The Garden post by mdevos cites his Waterloo report. The drawing and two-color conventions follow @pyaf’s statement in Open Math Agents. Here the cycle condition uses the subtype of each color class.

## Definitions and assumptions

Each edge receives exactly one direction. A color may be unused. Adjacent vertices may have the same color. Acyclicity forbids directed cycles of every length, including directed triangles.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

The Two Color Conjecture

https://www.openproblemgarden.org/op/partitioning_planar_digraphs

Paper 6b28196bf485edd10a633848 / 4 / root

SHA-256: 713c1d08ed60392e54555280a5db158dadcd82299644c69853b32abcf5844f44

Open Problem Garden 169, Conjecture

Conjecture If $ G $ is an orientation of a simple planar graph, then there is a partition of $ V(G) $ into $ \{X_1,X_2\} $ so that the graph induced by $ X_i $ is acyclic for $ i=1,2 $.
