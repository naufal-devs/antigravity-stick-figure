---
name: reel-script
description: >-
  Researches facts and writes high-retention educational short-form narration scripts
  (40 to 90 s) for YouTube Shorts, Instagram Reels, and TikTok, complete with viral 3-second
  hooks, scene-by-scene visual metaphor storyboards, script.json formatting, and ready-to-post
  titles, descriptions, and hashtags. Use when the user runs /reel-script or asks to write a
  narration, story script, hook, or storyboard for an educational short video or stick-figure reel.
  Built for Google Antigravity by github.com/naufal-devs.
---

# /reel-script — Antigravity Edition
> **Built for Google Antigravity** by **[naufal-devs](https://github.com/naufal-devs)** · Designed to pair seamlessly with `/stick-figure`.

Turns any question, curiosity topic, or educational concept into a fact-checked, high-retention short-form video script + visual storyboard ready to animate or record.

## Reference Playbook
Read [references/hooks-and-arcs.md](./references/hooks-and-arcs.md) for viral hook formulas, 6-beat story arcs, spoken-language rhythm rules, and visual metaphor patterns.

## Workflow
1. **Fact-Check First.** Search authoritative sources to verify every mechanism, institution, number, or historical detail. Identify the **single most surprising fact ("Aha! moment")** that makes viewers stay until the end.
2. **Choose Language & Target Duration.** Match the user's language (Indonesian or English) and requested length:
   - **~40 s reel:** 100–125 words (8–10 sentences)
   - **~60–90 s reel:** 165–225 words (12–16 sentences)
3. **Craft 3 Viral Hook Options.** Propose 1 recommended hook + 2 alternatives (using *Myth-Busting*, *Behind-the-Scenes*, or *What-If* angles).
4. **Write the 6-Beat Narrative Script.** One clear idea per sentence, natural spoken rhythm (short, punchy clauses — never stiff textbook prose):
   - **Beat 1 — Hook (0–5 s):** Drop straight into an everyday moment + curiosity gap.
   - **Beat 2 — Common Myth / Assumption:** State what most people wrongly believe.
   - **Beat 3 — The Turn ("Padahal..." / "But..."):** Flip the expectation.
   - **Beat 4 — Visual Mechanism (2–4 steps):** Explain how it actually works using vivid physical analogies (couriers, vaults, bridges, sorting hubs, trucks).
   - **Beat 5 — Surprising Twist / Bonus Fact:** One memorable hidden detail.
   - **Beat 6 — Clean Payoff:** Answer the opening hook in one crisp punchline.
5. **Clean Copyable Voiceover Block.** Always present the approved spoken narration cleanly inside a ` ```text ... ``` ` code block (plain flowing sentences ONLY — zero `Adegan 1:`, `Hook:`, or `[expression tags]` inside the block!) so the user can copy-paste it in one click into Edge-TTS, Google AI Studio, or ElevenLabs. Put brief tone/delivery notes *outside* the code block.
6. **Visual Storyboard Beat Sheet.** Map each beat to concrete cartoon scenes, suggested color palette mood (e.g., Cozy Striped Home, Clean Editorial Cobalt, Deep Midnight Spotlight), character expressions, and SFX moments so `/stick-figure` can animate it directly.
7. **YouTube Shorts / Reels Packaging.** Provide:
   - **1 Main Title + 2 Alternatives** (at least 4 words + fitting emoji at the end).
   - **Short Caption / Description** (1–2 sentences) + **5–7 relevant hashtags**.
8. **Hand-Off Option.** Ask the user for approval/edits, and offer to either save `script.json` or immediately animate it with `/stick-figure` (saved into `reels/stick-figure/<slug>/`).
