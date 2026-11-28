# Manuscript build

Run from this directory with a standard LaTeX distribution.

    latexmk -pdf -halt-on-error main.tex

The checked-in PDF was built with a local cached Tectonic TeX bundle.

    tectonic -X compile --only-cached --bundle "$TEX_BUNDLE" main.tex

The bibliography is embedded in the TeX source.

The accompanying references.bib provides the same references for reuse.
