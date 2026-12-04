# CS 140 — Study Session Planner (Flask in Codespaces)

Starter repo for the CS140 lecture *"Putting Python on the Web: Flask in a Codespace."*

## What this is

A premade Flask app students experiment with. They warm up with the
`recommend()` function in `warmup.ipynb`, then connect the same function to
an HTML form served by Flask — form → request → server → response.

## Setup (automatic)

Open the repo in GitHub Codespaces. On first open, the dev container:

1. Installs the Python + Jupyter VS Code extensions
2. Runs `postCreateCommand`: creates `.venv` and installs `requirements.txt`
   (flask, ipykernel) into it
3. Lets the Python extension discover the workspace's `.venv`
4. Pre-forwards port 5000

Wait for the setup to finish before running the app. If you already have a
codespace from before this configuration was added, run **Codespaces: Rebuild
Container** from the Command Palette.

If Python does not select `.venv` automatically, use **Python: Select
Interpreter** in the Command Palette and choose `.venv`. Select the same
environment as the kernel when opening the notebook.

## Run the app

Open a terminal in the codespace (it activates `.venv` automatically):

```bash
python app.py
```

Flask prints `http://127.0.0.1:5000` — click the forwarded link
(`https://CODESPACENAME-5000.app.github.dev`) or open the Ports panel.
Try `/?minutes=25` and `/?minutes=10`.

## Files

| Path | Purpose |
|---|---|
| `.devcontainer/devcontainer.json` | Container config: venv setup, extensions, port 5000 |
| `app.py` | Flask app with `recommend()` + routes |
| `templates/index.html` | The form (Jinja template) |
| `static/style.css` | Styling with element + class selectors |
| `warmup.ipynb` | Notebook warm-up + exit ticket |
| `requirements.txt` | flask, ipykernel (gradio commented out) |

## Notes

- Port visibility stays **Private** (default) — only you can see your app.
- Stop your codespace when class ends; idle containers burn quota.
- Flask runs from the terminal, **not** a notebook cell: `app.run()` blocks.
- `use_reloader=False` and `host="0.0.0.0"` are deliberate container settings.
