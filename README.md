# CAIN-42 — reproduce in one command

**AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL**

```bash
docker build -t cain42-reproduce . && docker run --rm cain42-reproduce
```

or, without Docker:

```bash
pip install cryptography && ./reproduce.sh
```

It clones the eight **claim dossiers**, then runs each dossier's `verify_all.py --full`, which re-executes every bundle's own verifier in a temporary copy. Exit code 0 means every verifier passed. Output is the per-bundle PASS/FAIL table from `verify_all.py`, not a summary we wrote.

**Not included:** the study engines are withheld, so this reproduces the *record*, not the original training runs. A passing run proves the artifacts are internally consistent and signed against the pinned seal; it does not prove the claims are true. External reviewer attestations: **0**.

**AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL**
