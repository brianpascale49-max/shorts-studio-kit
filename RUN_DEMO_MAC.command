#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
echo "Running ShortForm Studio offline demo..."
python3 cli/run_studio_pipeline.py --mode demo --input examples/sample_01_saas_launch.txt --out demo-output
echo "Done! Output written to ./demo-output"
if [ -f "app/ShortForm_Studio_App.html" ]; then
  open "app/ShortForm_Studio_App.html" || true
fi
open "demo-output" || true
