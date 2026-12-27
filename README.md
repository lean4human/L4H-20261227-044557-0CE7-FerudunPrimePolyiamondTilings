# Can a triangle of prime side length be tiled by that many congruent polyiamonds?

## Original statement

Let $p>3$ be a prime. In the unit triangular grid, take an equilateral triangle of side $p$. Its $p^2$ unit triangles are the cells. A piece consists of $p$ cells, connected by paths of cells sharing full edges. Two pieces are congruent if a symmetry of the infinite grid takes one to the other. Translations, rotations and reflections are allowed.

Is it true that for every such $p$ there is no partition of all the cells into $p$ pairwise congruent pieces?

## Source or original work

Alper Ferudun posed the conjecture and reported computations through thirty-one. Michael Beeson treated triangular tiles. The paper curated by Paata Ivanisvili certifies the cell cases at seven and eleven even without connectivity.

## Definitions and assumptions

Each cell is used exactly once. The pieces may be nonconvex and need not be triangular. The source identifies tilings under the six symmetries of the board. Existence is unchanged by this identification.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Congruent polyiamond tilings of an equilateral triangle

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A397/A397706.seq

Paper 6b2e5b0ba3bf4a321ae9232c / 3 / root

SHA-256: e70f3461006a2564d86020eb0f0d8b250d2c09fa6b95bba556471b593b9c26b5

Alper Ferudun, OEIS A397706, revision fifty-five, triangle and congruence on lines four and five, prime conjecture on line eleven.

%N A397706 Number of ways to tile an equilateral triangle of side n in the triangular grid with n congruent polyiamonds, up to rotation and reflection of the triangle.
%C A397706 The triangle of side n consists of n^2 unit triangles, so each of the n pieces is an n-iamond. The pieces are congruent, i.e., each can be moved onto any other by a rotation, reflection and translation of the grid.
%C A397706 A399345 gives the number of tilings of the fixed triangle, not reduced for symmetry. For n = 3, 12, 24 and 27 no tiling has a reflection symmetry, and 2, 94, 8 and 17466 tilings, respectively, have 3-fold rotational symmetry.
%C A397706 a(n) = 0 for n == 2 (mod 4). Proof: the triangle contains n(n+1)/2 upward and n(n-1)/2 downward unit triangles. Let a piece have u upward and d downward unit triangles, so u+d = n. Suppose k of the n copies are placed by grid isometries that preserve the upward/downward classes; the other n-k copies interchange them. Counting upward triangles gives k*u + (n-k)*d = n(n+1)/2, and counting downward ones gives k*d + (n-k)*u = n(n-1)/2, so (2k-n)*(u-d) = n. Hence e = |u-d| divides n, and e and n/e both have the same parity as n. If n == 2 (mod 4), both e and n/e would be even, implying 4 divides n, a contradiction.
%C A397706 For k >= 1, a(k^2) >= 1, using k^2 triangles of side k, and a(3*k^2) >= 1. For the latter, partition the triangle of side 3*k^2 into k^2 triangles of side 3*k and tile each with a k-fold dilation of the n=3 tiling.
%C A397706 For 1 <= n <= 32, a(n) > 0 only for n = 1, 3, 4, 9, 12, 16, 24, 25, 27. Here 24 = 6*2^2 is neither a square nor three times a square. Compare with tilings of an equilateral triangle by congruent triangular tiles, without a triangular-grid constraint: these exist for N = k^2, 3*k^2 and 6*k^2 (Beeson 2012).
%C A397706 For 2 <= k <= 5 the only tiling of the triangle of side k^2 is the one into triangles of side k.
%C A397706 Conjecture: a(p) = 0 for every prime p > 3 (verified for p <= 31). Beeson (2018) proved the corresponding nonexistence result when the tiles are triangles; this does not cover general polyiamonds.
