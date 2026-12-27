# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counts of congruent polyiamond tilings of a triangle up to symmetry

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
