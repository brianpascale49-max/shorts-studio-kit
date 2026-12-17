# No-Code Playbook (ChatGPT & Claude Web Edition)

No Python, no terminal, and no API keys required. Use this 4-step copy-paste workflow in ChatGPT, Claude, or Gemini web chat to produce the exact same timed scripts, 9:16 storyboards, and QA audits as the automated CLI.

> **Tip**: In Standard, Pro, and Studio editions, double-click `app/ShortForm_Studio_App.html` to auto-fill these prompts, run with your own API key (BYOK), and export clean Markdown/PDF shot sheets visually.

---

## Step 1 — 0-3 Second Hook & Beat Breakdown

Paste your brief at the bottom of this prompt:

```text
You are a senior short-form video producer for YouTube Shorts, TikTok, and Reels.
Analyze the brief below and return ONLY valid JSON with:
- audience (string)
- promise (string: one concrete outcome)
- duration_s (integer: 30, 45, or 60)
- beats (array of {id, start_s, end_s, goal} with a dedicated 0-3s opening hook and contiguous whole seconds summing to duration_s)

Brief:
[PASTE YOUR BRIEF HERE]
```

## Step 2 — Timed Original Script

Reply in the same chat:

```text
Using the breakdown JSON above, write an original, speakable script matching every beat timecode.
Return ONLY valid JSON with:
- title (string)
- duration_s (integer matching breakdown)
- scenes (array of {id, start_s, end_s, narration, on_screen, action})
Keep every spoken line natural at ~2.5 words per second. Avoid hype buzzwords.
```

## Step 3 — 9:16 Shot-by-Shot Storyboard Prompts

Reply in the same chat:

```text
Using the script JSON above, write exactly ONE vertical 9:16 visual shot prompt per scene.
Copy every scene id, start_s, and end_s verbatim.
Describe concrete framing, subject motion, lighting, and continuity props so an editor or AI video model can shoot directly.
Return ONLY valid JSON: {shots: [{id, start_s, end_s, prompt}]}.
```

## Step 4 — Editorial QA Gate (Ship Only If Score >= 80)

Reply in the same chat:

```text
Act as an independent editorial QA reviewer. Score the script and storyboard above on a 0-100 scale across four categories: hook, pacing, consistency, shot_clarity.
Set overall_score to the floor average of the four scores.
List concrete fixes tied to exact scene IDs. If overall_score < 80 or any finding is critical, revise the weak scenes immediately.
```
