#!/bin/bash

PROJ="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJ"

[ -d .venv ] || python3 -m venv .venv
source .venv/bin/activate
    python -m pip install -r install/requirements.txt
    python -m pip install ipykernel
    python -m ipykernel install --user --name house_prices \
        --display-name "Python (house_prices)"
deactivate
