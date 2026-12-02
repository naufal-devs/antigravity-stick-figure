# Research, Story Pacing & Audio-Visual Sync (`/stick-figure`)
> **Antigravity Edition** by [naufal-devs](https://github.com/naufal-devs)

## 1. Mandatory Fact-Checking Before Animating
- Verify every factual claim (names, institutions, numbers, scientific mechanisms) using web search or primary documentation before finalizing `script.json`.
- Distinguish proven facts from theories (hedge uncertain claims: *"para ilmuwan menduga..."* / *"scientists think..."*).
- Keep explanations accurate yet crystal-clear for a general audience — replace jargon immediately with a relatable analogy (e.g., *"Lembaga Switching — semacam kantor pos kilat"*).

## 2. Visual Pacing & Camera Movement
- **Frame-1 Action:** Start immediately in motion on frame 1 (someone scanning, swinging, dropping, reacting) — never open on a static title card.
- **Shot Rhythm:** Change visual setups every **2.5 to 5.5 seconds** (roughly 1 new setup per distinct idea, 10–14 shots for a 45–75 second explainer).
- **Constant Living Motion:** Every single shot needs:
  - Subtle handheld camera drift (`handheld(t, 3.5)`) + slow push-in (`cam.z: 1.0 -> 1.03..1.05`).
  - Living character micro-motion (breathing `bob`, occasional `blink`, expressive `browUp` / `headTilt`).
  - Clear visual anticipation + payoff (`backOut` pop-ins, `burst()` + `shake()` on impacts, `sparkle()` on reveals).
- **Whip Transitions:** Connect adjacent shots with `tr: 'whip'` (6-frame motion blur) paired with a crisp `whoosh()` SFX ~0.18s before the cut.

## 3. Audio-Visual Balance
- **Voiceover is King:** Narrator sits front and center (`0 dB` reference).
- **Music Underscore:** Light plucked/glockenspiel underscore ducked automatically under the voice (`~0.20 * duck`), brightening slightly at the finale payoff. Never start with a loud jarring loop.
- **Cartoon SFX:** Crisp, short, non-fatiguing cues (`whoosh`, `pop`, `beep`, `thud`, `ding_success`, `tick`) sitting cleanly under the voice (`gain ~0.35–0.45`).
- **Captions:** 1–2 words max per chunk, lowercase, bold white Poppins with dark outline, centered at `y = 1345`, synced to exact word timestamps.
