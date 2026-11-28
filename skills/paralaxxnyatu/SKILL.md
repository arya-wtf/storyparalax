---
name: paralaxxnyatu
description: >-
  Build one of Arya's two signature scroll websites from a single prompt, start to live link.
  Type "scroll": a story whose chapters fuse into ONE continuous parallax world, where a camera travels a
  long landscape, the time of day changes, and the travellers stay on screen (the ninja "Iga Crossing" site).
  Type "poster": numbered chapters with dense micro-interactions matched to a studied reference site, plus a
  pinned scroll transformation (the "Astronout" site). Covers studying a reference, storyboarding, ordering
  art from Codex CLI, building, checking on desktop and phone, and deploying to Cloudflare.
  Use this whenever the user says paralaxxnyatu, "tipe ninja", "tipe astronout", "kayak website ninja",
  "kayak astronout", "parallax menyatu", "section-nya nyatu", "cerita satu kesatuan", scrollytelling,
  "one-scroll story", "micro-interaction kaya website ini", "pelajari website ini terus buat yang mirip",
  or asks for a story or showcase site driven by scroll animation, even if the skill is not named.
  Not for ordinary landing pages, dashboards or web apps.
---

# paralaxxnyatu

Two kinds of website, one way of working. Both were built once already, and this skill is what was
learned doing it: the mechanics that worked, the order that saved time, and the mistakes not to repeat.
The user wants to write one prompt and come back to a link.

| | **scroll** | **poster** |
|---|---|---|
| In one line | One long world; the camera travels it as you scroll | A poster in numbered chapters where everything reacts |
| Use it for | A story, a journey, a history, a process told as a trip | A person, team, product or subject presented in sections |
| Signature | Chapters with no seams: parallax layers, changing light, travellers that never leave | A pinned transformation of the hero, and motion as dense as the reference |
| Live example | vertical: https://lakon-diponegoro.helloelux1.workers.dev · horizontal: https://ninja.helloelux1.workers.dev | https://astronout.helloelux1.workers.dev |
| Read before building | `references/one-scroll-world.md`, then `references/vertical-world.md` for the vertical direction | `references/poster-site.md` |

Words like "menyatu", "nyatu", "cerita", "perjalanan", "gak berasa beda section" mean **scroll**.
A reference URL to imitate, "micro-interaction", "profil", "showcase" mean **poster**. A story that should
also borrow a reference's interactions is a scroll site with the poster's study step. Say which you picked.

**A scroll site has a direction.** Vertical (the camera descends a slope along a zigzag road; scroll and
travel point the same way) is the default: after the first horizontal build Arya asked for
"paralaxnya vertikal ya, jangan kaya ninja yg horisontal". Build horizontal (the camera tracks sideways
along one road, like a handscroll) only when they ask for it ("kayak ninja", "horizontal", "ke samping").
Name the direction in the opening message.

## Read the prompt, then start

Take what the prompt gives and decide the rest yourself; the choices below are the defaults that worked.
Ask a question only if there is no subject at all.

- **Subject and story.** Find the real shape first: a route with places, or a subject with facets.
- **Copy language:** whatever they ask for. If they do not say: Indonesian when the subject or the audience
  is Indonesian, otherwise English (both originals were English, from Indonesian prompts). Either way,
  put the choice in the opening message; it is the decision most likely to be overruled.
- **Chapters:** six for scroll (five to seven is fine), five for poster.
- **Pictures:** Codex CLI, flat cut-out illustrations. Everything else is drawn in code.
- **Folder:** a new `<slug>-web/` in the working directory, beside the user's earlier builds.
- **Hosting:** Cloudflare Workers on the user's own account (`<name>.<their-subdomain>.workers.dev`;
  `wrangler deploy` prints the address). The Worker name is theirs; if they did not give one, propose one.

Before the first long step, send one short message in the user's language with the decisions they would
want to overrule, then keep going without waiting:

```
Tipe:      scroll (satu dunia nyambung), arah vertikal
Cerita:    <one sentence>
Acuan:     <a specific thing you could find a picture of: an object, a print tradition, a place, a year>
Warna:     <4–6 inks, one of them owning the page>
Huruf:     <display / body / label>
Deploy:    <worker-name>  (bilang kalau mau nama lain)
```

**Do not reuse the two examples' looks.** Astronout is electric blue and magenta with Big Shoulders,
Instrument Sans and IBM Plex Mono. The ninja site is indigo, persimmon and washi cream with Anton,
Newsreader, DM Mono and Shippori Mincho. The Diponegoro site is batik-sogan brown, cream, gold and red
with Bodoni Moda, Alegreya and Alegreya Sans SC. A new subject earns its own acuan, inks and typefaces; the
skill is a method, and two sites from it should never be mistaken for each other. Pick the acuan as a
noun, not a mood ("an indigo-dyed cut-paper travel poster", not "modern and clean"), because a noun is
something you can commit to in every later decision.
What you may reuse freely are the tested numbers and mechanics: chapter length, spacing of text blocks,
the two zones, layer depths, the engine code. Those are structure, not look.

## If they only want the plan

"Jangan build dulu", "storyboard dulu", "rencananya dulu": stop before scaffolding and write one file
(where they say, otherwise `storyboard.md` or `plan.md` in the project folder). Put the decision block
above at the top of the file instead of sending it separately. Then, for a scroll site: the world number
line (every chapter's camera range, set piece, who is on screen), the light table with hex pairs and the
estimated ink flip points, the cast and what swaps behind each occluder, every block of text with its
position, the foreground props, and the full art list with briefs ready to render. For a poster site:
the study breakdown, the five chapters, the pinned transformation, and an equivalent for every
interaction kind. End with what you assumed and which facts still need checking. Sample briefs live in
the skill at `assets/example-scroll/prompt-*.md`. Say that a go-ahead starts the build from this file.

## The run

A full build takes roughly 30 to 60 minutes, most of it rendering in the background while you write code.
Keep the Mac awake for the run (`caffeinate -i -t <seconds> &`) and stop that process when you finish.

```bash
S=~/.claude/skills/paralaxxnyatu/scripts    # the scripts/ folder beside this SKILL.md, wherever it is installed
```

Needs: Node 18+ with Playwright and a Chromium (the scripts find an existing one; `PW_CORE` / `PW_EXE`
override), ImageMagick, Python 3, Codex CLI signed in (pictures), and `wrangler` (deploy). If Codex is
missing, say so and draw the art in SVG instead; if Playwright is missing, ask before installing it.

1. **Scaffold.** `$S/new_site.sh <project-dir> <scroll-v|scroll|poster> <worker-name>` makes the folders,
   copies the vendored GSAP and Lenis, and puts the finished example of that type in `_example/` to read
   from (`scroll-v` is the vertical scroll, `scroll` the horizontal one).
2. **Study** (always for poster with a reference; optional for scroll). Read `references/study.md`, run
   `$S/study.cjs`, and write `study/BREAKDOWN.md`. Measure motion; screenshots alone miss the biggest effects.
3. **Write the content before anything visual.** For scroll, fill in the storyboard worksheet at the end
   of `references/one-scroll-world.md`: places along one number line, the hour in each, who is on screen,
   every block of text. For poster, the five chapters and what each one's block is.
   If the story is real, follow a named account, keep invention to atmosphere, and put a short
   "note on the truth" on the page. Check names, dates and numbers on the web when you can search.
   When you cannot, sort every fact into three piles: sure (use it), fairly sure (use a softened wording
   and list it for checking), unsure (leave it out). Hand the "check before publishing" list to the user.
4. **Order the art.** Read `references/art.md`. Write the briefs, list them in `prompts/order.txt`, start
   `$S/render_all.sh` in the background, and look at the first picture as soon as it lands.
5. **Build** from the type's reference file while the renders run. Read `_example/` for mechanics and
   write the site new in `site/`; fonts via `$S/fetch_fonts.py`, pictures via `$S/process.sh`.
6. **Motion density pass.** Go through the checklist for the type and add what is missing. Something
   should idle, something should answer the scroll, and everything clickable should react.
7. **Look, test, fix.** Read `references/ship.md`. `$S/shots.cjs` + `$S/sheet.sh`, then read the sheets;
   `$S/smoke.cjs` must say "all clear". Desktop and phone, every time.
8. **Deploy and report**, also in `references/ship.md`: check the Worker name is free, deploy, re-test the
   live URL, send the link with a few screenshots, and say what was not tested.

## What went wrong before, so it does not again

- **"Kok gak sama sama referensinya, animasinya banyakan referensi."** The first poster build copied
  what screenshots showed and missed nine effects, including a pinned transformation. Run the study
  script and count effects by kind before designing.
- **Giant type on top of the story.** Huge bold place names collided with the text blocks. Keep words in
  the top zone and world in the bottom; make giant names either small and low, or huge and tone-on-tone.
- **Tall foreground objects parked on the text** the reader had stopped on. Place them between blocks.
- **Text that could not be read at dusk.** Ink colour must flip where the sky crosses mid-grey, checked
  on screenshots, not at chapter boundaries.
- **Travellers invisible at night.** Lift the bottom of the night light a little and outline the cut-outs.
- **Lamps glowing at noon.** A keyframe on `opacity` overrode the variable that hid them. Pulse `transform`.
- **Words that never appeared.** GSAP reads a CSS `translateY(110%)` as pixels; animate with
  `fromTo(el, {y:0, yPercent:112}, {y:0, yPercent:0})`.
- **Two Codex renders came back as the same picture.** Render one at a time (`render_all.sh` does).
- **A render arrived transparent instead of on green.** `process.sh` handles both; do not hand-roll the key.
- **The phone page was wider than the phone.** Elements waiting off-screen for their entrance need a
  clipping parent. `smoke.cjs` catches it.
- **A frame-rate number that meant nothing.** Headless has no GPU, and a hidden browser tab throttles.
  Report a measurement only if the tab was really on screen; otherwise say it was not measured.

## Files

- `references/one-scroll-world.md` — the scroll type in full: units, the authoring rule, layer stack, the light, the camera timeline, travellers and cast swaps, land and sea, text, phones, performance, storyboard worksheet.
- `references/vertical-world.md` — what changes when the camera goes down instead of sideways: the zigzag road, ridges that fade into mist, travellers that follow the road and flip at bends, text in alternating columns, the end-of-journey tilt.
- `references/poster-site.md` — the poster type in full: skeleton, the pinned transformation, idle life, entrances, click and hover, density checklist.
- `references/study.md` — measuring a reference site's motion and writing the breakdown.
- `references/art.md` — what to order, how to brief, render, cut out; fonts.
- `references/ship.md` — screenshots, tests, Cloudflare deploy, the final report.
- `scripts/` — `new_site.sh`, `study.cjs`, `scrub.cjs`, `render_all.sh` (+ `render.sh`), `process.sh`, `fetch_fonts.py`, `shots.cjs`, `sheet.sh`, `smoke.cjs`, and `pw.cjs` (finds Playwright and Chromium without installing anything).
- `assets/example-scroll-vertical/`, `assets/example-scroll/`, `assets/example-poster/` — the three finished sites' source, for reading. `assets/vendor/` — GSAP, ScrollTrigger, Lenis.
