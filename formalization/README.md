# Partial Lean check

From this directory run the pinned Lean version with

    lean -DwarningAsError=true Overwrite.lean

The first theorem proves that replacing reserved bits by a fixed pattern is injective on binary sequences that already agree on the reserved coordinates. The second theorem proves joint injectivity in the original sequence and replacement pattern, with the pattern normalized outside the reserve. The Lean file prints the kernel dependencies of both theorems.

The perfect-set construction, summation, Cantor embedding, and full theorem are in the analytic proof.
