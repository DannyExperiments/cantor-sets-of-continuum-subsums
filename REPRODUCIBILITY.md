# Reproducibility

From the candidate directory, use Python 3 and the standard library.

    python3 -IB verification/check_example.py > /tmp/q3243-example.txt
    diff -u receipts/example.txt /tmp/q3243-example.txt
    shasum -a 256 -c SHA256SUMS.txt

The diagnostic exhausts the represented bit choices in the paper's finite paired-weight prefixes from one through six digits. Run the separate proof-step compilation from formalization/ and the PDF build from paper/.

The interactive guide opens locally in a browser and needs no dependencies.
