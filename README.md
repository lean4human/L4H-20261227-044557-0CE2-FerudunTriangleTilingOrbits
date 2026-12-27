# Counts of congruent polyiamond tilings of a triangle up to symmetry

## Original statement

For an integer $n\ge1$, take the equilateral triangle of side $n$ on the unit triangular grid. Partition its $n^2$ unit triangles into $n$ unlabelled pieces of $n$ cells each. The cells of each piece must be connected by paths across full edges. Any piece must be movable onto any other by a symmetry of the infinite triangular grid, allowing translations, rotations and reflections.

Let $a(n)$ count tilings up to the six symmetries of the entire triangle. The first $32$ counts are as follows.
$(a(1),\ldots,a(8))=(1,0,1,1,0,0,0,0)$  
$(a(9),\ldots,a(16))=(1,0,0,128,0,0,0,1)$  
$(a(17),\ldots,a(24))=(0,0,0,0,0,0,0,141)$  
$(a(25),\ldots,a(32))=(1,0,476239,0,0,0,0,0)$

## Source or original work

Alper Ferudun supplied the data, examples and enumeration program for both counting conventions.

## Definitions and assumptions

All cells are used once. Pieces may be nonconvex and may have holes. No marked orientation is imposed on a piece.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Congruent polyiamond tilings of an equilateral triangle

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A397/A397706.seq

Paper 6b2e5b0ba3bf4a321ae9232c / 3 / root

SHA-256: e70f3461006a2564d86020eb0f0d8b250d2c09fa6b95bba556471b593b9c26b5

Alper Ferudun, OEIS A397706, revision fifty-five, lines two to five, printed data and counting convention. The offset appears on line twenty-three.

%S A397706 1,0,1,1,0,0,0,0,1,0,0,128,0,0,0,1,0,0,0,0,0,0,0,141,1,0,476239,0,0,0,
%T A397706 0,0
%N A397706 Number of ways to tile an equilateral triangle of side n in the triangular grid with n congruent polyiamonds, up to rotation and reflection of the triangle.
%C A397706 The triangle of side n consists of n^2 unit triangles, so each of the n pieces is an n-iamond. The pieces are congruent, i.e., each can be moved onto any other by a rotation, reflection and translation of the grid.
