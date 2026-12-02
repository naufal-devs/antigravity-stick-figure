# Composition, Proportions, 9:16 Safe Zones & Studio Backdrops (`/stick-figure`)
> **Antigravity Editorial Edition** by [naufal-devs](https://github.com/naufal-devs)

## 1. Golden Editorial Rule: One Clear Hero per Shot
Never cram 4–5 small UI boxes and tiny characters into the same frame. Give every shot **generous negative space** and **one unmistakable focal point**:
- **Hero Close-Up Shot (Phone / Card / Clock):** Giant prop (`bigPhone(ctx, 540, 720, 600, 1000, ...)` or centered icon radius `220–280`) over a **softly blurred indoor backdrop** (`ctx.save(); ctx.filter = 'blur(8px)'; roomBG(...); ctx.restore();`) for Pixar-style shallow depth of field!
- **Diagram / Concept Shot:** Clean bokeh backdrop (`boardBG(ctx, t, cam, '#2f6fd6')` — **NEVER busy wireframe grids!**), one clean white sentence-case pill header at `y = 260..290` (`pillHeader` / `signLabel`), and one bold visual metaphor in the center (`y = 500..1080`).
- **Character Story Shot:** Grounded indoor/outdoor horizon at **`y = 1150`** (`roomBG` wood floor, warung counter, or night sidewalk) so characters stand naturally **above** the caption band (`y = 1345`)!

---

## 2. Proven Character Scale & Placement Table (`1080 × 1920`)
Use these exact studio-tested proportions so characters always look crisp, balanced, and never collide with captions or each other:

| Shot Framing | Stick Size (`s`) | Floor Contact (`y`) | Horizontal Positions (`x`) | Notes |
| --- | --- | --- | --- | --- |
| **Hero Bust / Medium Close-Up** | `720 – 850` | `1720 – 2120` *(feet off-screen)* | `330 – 380` (left) or `740` (right) | Great for reacting to a floating thought bubble or prop beside them. |
| **Corner Reactor Peek** | `460 – 540` | `1920 – 2020` | `760` (bottom-right) | Peeks happily under a centered giant icon (`y = 660`) without touching caption. |
| **Single Standing Full-Body** | `480 – 540` | `1165 – 1200` | `260 – 340` or `540` | Stands cleanly on `y = 1150` floor; head sits around `y = 750`, well above caption. |
| **Two-Person Conversation** | `450 – 500` | `1175 – 1200` | `250` & `830` (`580 px` apart) | Zero arm/head collision; leaves room in center (`x = 540`) for shared prop. |
| **Three-Person Lineup (Finale)** | `440 – 490` | `1175 – 1200` | `190`, `540`, `890` (`350 px` apart) | Clean symmetrical family/team ending on `roomBG` wooden floor! |

- **Strict Back-to-Front Z-Sorting:** Always draw characters sorted by ascending `y` (`smaller y` behind, `larger y` in front).
- **Modern Everyday Characters:** Prefer solid editorial clothing (`PAL.orange`, `PAL.sage`, `PAL.rose`, `PAL.sky`, `PAL.slate`, `PAL.purple`) + `hat: 'none'` + `headMid: hairCap('#2a1c14', .45)` / `guardCap` + `headFront: roundGlasses` / `coolShades` + `headBack: hairBun()` + `robe` over pirate stripes!

---

## 3. Strict 9:16 Safe Zones (`1080 × 1920`)

| Band (`y` px) | Purpose | Rules |
| --- | --- | --- |
| `0 – 210` | Top breathing margin | No text or faces (notch & platform header). |
| `220 – 340` | Editorial pill header | Use `pillHeader` or `signLabel` (calm white pill, dark sentence-case text, e.g. `QR = identitas toko, bukan uang`). |
| `350 – 1180` | **Primary Action Stage** | Hero phone, giant metaphor icon, room window/wall art, standing characters (`y = 1150` horizon). |
| `1240 – 1430` | **Caption Band (`y = 1345`)** | **KEEP CLEAN!** Never place faces, text labels, or key props here. |
| `1440 – 1920` | Ground / lower bokeh | Wood floorboards (`roomBG`) or calm bokeh (`boardBG`) extending cleanly to bottom edge. |

- **Horizontal safe margins:** Keep key text & faces inside `x = 110 .. 970`.
- **Zero em dashes (`—`):** Never draw em dashes on screen (use `•`, `=`, `→`, or clean spacing).

---

## 4. Built-in Studio Helpers (`web/editorial.js`)
Every new project copied from `engine/template` already includes `editorial.js` with:
- `roomBG(ctx, t, cam, { wall, floor, night })` — striped cozy room + 4-pane window + wall art + perspective wood floorboards.
- `boardBG(ctx, t, cam, col)` — clean editorial bokeh background (cobalt `#2f6fd6`, deep navy `#142754`, ocean `#2374b5`).
- `bigPhone(ctx, x, y, w, h, drawScreenFn)` — giant clipped hero smartphone with soft drop shadow & top notch.
- `pillHeader` & `signLabel` — crisp editorial white pill banners (plain or numbered `1`, `2`, `3`).
- `bigCheck`, `bigX`, `heartIcon`, `camOf`, `popIn`, `ring`, `tint`, `pulse`, `pop`.
