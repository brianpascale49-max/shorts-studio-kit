# Quickstart for Free Starter

Extract the ZIP. Open a terminal in the extracted folder and check that Python 3.10 or newer is available.

```sh
python --version
python cli/run_studio_pipeline.py --mode demo --input examples/sample_01_saas_launch.txt --out first-run
```

On Windows, try `py -3` in place of `python` if needed. The demo uses a prepared Loopline product-ad example. It requires no account, credentials or Python packages. Expect the QA score to be 92 and four JSON files under `first-run/`. Choose a fresh output folder for each run.

Start with `02_script.json` and compare its opening scene to the first shot in `03_storyboard.json`. Open `04_qa_audit.json` to see why the demo passes and which detail still merits a phone-size preview.

For your own brief, use the skills included in this edition in your preferred agent. Full live CLI and n8n automation come with Pro and Studio.
