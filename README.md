# Convex position minimizes the number of pointed pseudotriangulations

## Original statement

Among all planar sets of the same number of points in general position, with at least three points, every set in convex position has at most as many pointed pseudotriangulations as any other such set.

## Source or original work

The Open Problems Project credits Oswin Aichholzer, Franz Aurenhammer, Hannes Krasser and Bettina Speckmann. Their conference paper proves the minimum in Corollary 1.

## Definitions and assumptions

Both point sets are finite, with distinct points and no three collinear within either set. Convex position means every point is a vertex of its convex hull. Count each geometric edge set once. A pointed pseudotriangulation is a maximal noncrossing straight-line graph in which the neighbors of each vertex lie in one open half-plane bounded by a line through that vertex.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

The Number of Pointed Pseudotriangulations

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000040

File SHA-256: 13fb648a51aa1fc077f7b0bef7ecf45a80f87020ade7e37638a3ff2267cc5c89

Problem 40, Partial and Related Results, minimum in convex position

Aichholzer et al.~\cite{aaks-cmp-02} establish that the number of pointed
pseudotriangulations on $n$ points is minimized when the points are in
convex position.
