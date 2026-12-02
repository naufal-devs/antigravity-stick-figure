# Composition, 9:16 Safe Zones & Background Recipes (`/stick-figure`)
> **Antigravity Edition** by [naufal-devs](https://github.com/naufal-devs)

## 1. Strict 9:16 Safe Zones (`1080 × 1920`)
TikTok, Instagram Reels, and YouTube Shorts overlay buttons on the right edge and bottom. Keep every important visual inside these exact vertical bands:

| Band (`y` px) | Purpose | Rules |
| --- | --- | --- |
| `0 – 210` | Top sky / breathing space | No text or faces (notch & platform header). |
| `220 – 360` | Optional crisp pill header | Max 2–4 uppercase words inside a rounded pill (`rrect`). |
| `360 – 1190` | **Primary Action Stage** | Faces, props, diagrams, stickmen, visual metaphors live here! |
| `1240 – 1430` | **Caption Zone (`y = 1345`)** | **KEEP CLEAN!** Never place faces, text labels, or key props here. |
| `1440 – 1920` | Floor / foreground extension | Extend floors, meadows, counters, or cliffs down to `2100+` so there is never a floating cut edge. |

- **Horizontal safe margins:** Keep key text & faces inside `x = 110 .. 970` (avoid the right-side like/comment icon column).

---

## 2. Three-Layer Depth Parallax Recipe
Never draw characters on a flat empty color. Always compose with `applyCam(ctx, cam, depth)`:
1. **Far Layer (`depth = 0.08 – 0.16`):** Gradient sky/wall, soft drifting clouds, subtle sunlit window or light tech grid, gentle floating particles.
2. **Mid Layer (`depth = 0.25 – 0.55`):** Contextual silhouettes — cafe menu chalkboard, distant buildings/banks, hills/pillars, sea horizon, or hanging lamps.
3. **Foreground Stage (`depth = 1.0`):** Solid grounded surface (wooden counter, road, meadow, vault floor), props with soft contact shadows, and expressive stick characters.

---

## 3. Character Layering & Spacing Rules
- **Always Z-sort** characters back-to-front by their floor contact `y` coordinate (`smaller y` drawn first, `larger y` drawn last).
- **Generous horizontal separation:** Keep two standing stickmen at least **320–550 px apart** horizontally (unless intentionally interacting via a clear prop between them) so arms/heads never collide.
- **No floating props or clipped text:** Always inspect rendered `stills/` before full video rendering. Check that:
  - Hats/caps sit cleanly above eyebrows.
  - Labels inside signboards, trucks, or pills have generous inner padding.
  - No em dashes (`—`) appear anywhere on screen (use `•` or clean spacing instead).

---

## 4. Reusable World Archetypes (Pick One per Story Act)
- **Everyday Place (Hook):** Warm Indonesian warung/cafe, living room, classroom, or bustling street with recognizable props (coffee cup, chalkboard menu, phone, tabletop stand).
- **Myth Stage (Misconception):** Clean warm editorial cream backdrop with a visual diagram of the wrong assumption → slammed by a bold cartoon red `X` with screen shake & buzzer SFX.
- **Mechanism World (Explainer):** Turn invisible systems into physical cartoon places — e.g., a vault with a spinning wheel, a railway/postal switching hub with a lever, a canyon bridge, or conveyor trucks.
- **Triumphant Payoff (Finale):** Open sunlit sky (`drawSky` + `drawSun` + `drawCloud`), curved green meadow, hero prop centered, and cheering characters jumping in rhythm.
