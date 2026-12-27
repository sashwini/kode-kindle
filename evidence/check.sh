#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
ref=bc8fcaa1fe9f1e15b6435e4e78695b194d9a7dc7
echo "Clean scaffold $ref"
git archive -o "$tmp/base.tar" "$ref"
LC_ALL=C tar -xf "$tmp/base.tar" -C "$tmp"
python3 --version
(
    cd "$tmp"
    python3 -m compileall -q src
    echo "Source compilation passed"
    cd src
    python3 -m zipfile -c ../scaffold.zip kode_kindle
    cd ..
    PYTHONPATH=scaffold.zip python3 -B -c 'import kode_kindle; assert "scaffold.zip" in kode_kindle.__file__; print("ZIP import passed")'
    PYTHONPATH=scaffold.zip python3 -B -m unittest discover -s tests -v
)
echo "Working tree including reference tests"
test -f tests/test_legacy_shop.py
PYTHONPATH=src python3 -B -m unittest discover -s tests -v
echo "Comparing fixture with Legacy Shop"
git -C ../legacy-shop rev-parse HEAD
diff -r -x .git -x __pycache__ tests/fixtures/legacy_shop ../legacy-shop
echo "Fixture matches"
