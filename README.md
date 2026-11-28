# Cantor sets of subsums with continuum many representations

[![Repository verification](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/verify.yml/badge.svg)](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/verify.yml)
[![Exact paired-weight example](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/diagnostics.yml/badge.svg)](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/diagnostics.yml)
[![Partial Lean check · coordinate overwrite](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/lean.yml/badge.svg)](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/lean.yml)
[![PDF build](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/pdf.yml/badge.svg)](https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums/actions/workflows/pdf.yml)
[![DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.24638411-blue)](https://doi.org/10.5281/zenodo.24638411)

Proof for catalog Q3243. Given an absolutely summable real sequence with infinitely many nonzero terms, every subsum with continuum many representations lies in a Cantor set of such subsums inside any prescribed neighborhood.

A perfect subset of one fiber can be chosen with infinitely many coordinates fixed. Varying a sparse subsequence of those coordinates changes the output sum and retains continuum many representations of each output.

[![3D guide preview](figures/guide.gif)](figures/guide.html)

- [Manuscript](paper/main.pdf) and [LaTeX source](paper/main.tex)
- [Full proof](proof/PROOF.md)
- [Interactive 3D guide](figures/guide.html). Download or clone the repository and open the HTML file locally.
- [Independent mathematics and literature review](audits/PRIORITY_AND_MATHEMATICS.md)
- [Replay](REPRODUCIBILITY.md) and [partial Lean verification](formalization/README.md)
- [Citation](CITATION.cff), [claim scope](CLAIMS_EVIDENCE_MATRIX.md), and [review status](STATUS.md)

The target is Głąb–Marchwicki's Problem 2.7 for strictly positive summable sequences. The proof covers signed coefficients with infinite support. [Original question, p. 9](https://link.springer.com/content/pdf/10.1007/s00025-020-01260-x.pdf#page=9)
