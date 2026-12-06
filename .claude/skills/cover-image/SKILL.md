---
name: cover-image
description: Generate a cover image for a www.chicks.net blog post using Spiral image generation, save the raw original and the prompt under originals/, convert the image to WebP beside the post, and update the post's front matter so the cover renders. Use this whenever the user asks for a cover, cover image, cover art, or hero image for a post — even if they only say "give this post a cover".
---

# Cover Image

Generate a cover image for a Hugo post with Spiral, following this repo's
existing cover conventions. The whole flow costs about a dime at the
default settings.

## Ground rules

- Posts live in `content/posts/`. The published cover sits beside the post
  with the same basename: `content/posts/<basename>.webp`.
- Raw originals and the prompts that made them are preserved in
  `originals/` — never inside `content/`, which Hugo publishes to the live
  site. Store `originals/<basename>.png` and `originals/<basename>.txt`.
- Never overwrite an existing original or prompt without asking; a regen
  should be intentional.
- Front matter is TOML (`+++`). Use dotted `cover.*` keys like the
  neighboring lines.
- Spiral runs are paid. Show the prompt and the estimated cost before the
  paid run, unless the user already described exactly what they want.
- This skill depends on the Spiral MCP connection (`discover`, `inspect`,
  `run`). If Spiral isn't available, say so and stop — don't improvise
  a different image source.
- Don't run `just pr` unless asked. Running `just hugo` at the end to
  verify the cover renders is expected.

## 1. Identify the post

Find the post in `content/posts/`. The basename is the filename without
extension, e.g. `2026-11-29-death-of-software-as-a-craft.md` →
`2026-11-29-death-of-software-as-a-craft`. If no post is named, ask which
one. Before any paid run, check for an existing cover: a live
(uncommented) `cover.image` in the post, or `test -e
originals/<basename>.png`, means this is a regen — confirm the user wants
that before spending money.

## 2. Craft the prompt

Read the post's title, description, tags, and body. The cover is a visual
metaphor for the post's idea, not an illustration of its text.

The house visual metaphor is **felt**: everything in the image looks
hand-crafted out of felt. Think needle-felted wool dioramas — fuzzy wool
texture, visible stitching, fabric layers, buttons and thread for details,
cozy craft-store charm. Phrase it explicitly, e.g. "a needle-felted wool
diorama of ..., every object made of stitched felt with visible seams and
fuzzy wool texture".

Rules of thumb:

- Landscape 16:9, subject centered, readable at small sizes.
- No text in the image — generated lettering comes out garbled. If the
  user wants words in the cover, have them spell out the exact wording.
- If the user names a different style, use theirs instead of felt.

Show the prompt with the estimated cost and generate on approval.

## 3. Generate with Spiral

Default model: `fal/google/nano-banana-2.1`, about $0.08 per 2K image.
Image models turn over quickly, so before the paid run check the catalog:
call `discover` (category `image`) to confirm the default is still
listed, and `inspect` on it for its current input schema and price. If the
default is gone or deprecated, pick the closest active text-to-image
replacement and note the price.

Then call `run` with the model's own input fields, typically:

- `prompt` — the approved prompt
- `aspect_ratio` — `'16:9'`
- `resolution` — `'2k'`
- `num_images` — 1
- `output_format` — `'png'`

Send only fields the schema names; Spiral refuses unknown fields. If the
run doesn't reach a terminal state within the wait window, poll `get_run`
with its id. If a run fails or the result looks wrong, report it with
`send_feedback`.

## 4. Save the raw original and the prompt

Check `test -e originals/<basename>.png` first — if an original already
exists, stop and confirm the regen (see the ground rules) before
downloading.

Download the run's image URL. Spiral serves outputs from its own hosts
(commonly `g.spiral.ai` or an `r2.cloudflarestorage.com` bucket) over
https. Only download from the URL the run result returns — never a
hand-typed one — and if the environment doesn't recognize the host,
match it against the run's output URL before allowing it. (`curl -fL`
follows redirects, so pass it the run's URL exactly.)

```bash
curl -fL -o originals/<basename>.png "<image url>"
```

(`-f` fails fast on HTTP errors instead of saving an error page as a
"PNG".)

Verify it with `file` — a real PNG of the expected dimensions.

Write `originals/<basename>.txt` holding the metadata header and the
exact prompt text sent to Spiral, so the cover can be regenerated later:

```text
Model: <provider/model> (<resolution>, <aspect ratio>, num_images <N>, output_format <fmt>)
Run: <spiral run id>, est $<estimated>, cost $<actual>, <YYYY-MM-DD>
Convert: cwebp -q 80 -resize 1500 0 -> content/posts/<basename>.webp (<bytes> bytes)

<prompt text verbatim>
```

The `est` is the run's estimated cost and `cost` what it actually
charged, so regens can be compared. The `Convert:` line repeats the
exact `cwebp` command and settings used in step 5, so the two can't drift
apart.

## 5. Convert to WebP

```bash
cwebp -q 80 -resize 1500 0 originals/<basename>.png -o content/posts/<basename>.webp
```

The `-resize 1500 0` caps the width at 1500px (height keeps its ratio) —
the theme never displays a cover wider than about 1500 CSS pixels
(`sizes="(min-width: 768px) 720px, 100vw"`), so wider pixels only bloat
downloads. The full-resolution raw stays in `originals/`. If `cwebp` is
missing, fall back to
`magick originals/<basename>.png -resize 1500 -quality 80 content/posts/<basename>.webp`.

Covers run about 90–150 KB at these settings; if the result is over
300 KB, say so before moving on. AI-generated images have no GPS
metadata, so `just gps_rm` isn't needed.

## 6. Wire up the front matter

Edit the post's TOML front matter so the cover renders:

```toml
cover.image = '/posts/<basename>.webp'
cover.alt = '<one plain sentence describing what the image shows>'
cover.hidden = false
```

- Replace or uncomment the `cover.image` placeholder line; keep the
  leading slash, exactly `/posts/<basename>.webp`.
- `cover.alt` is accessibility text: describe what is actually visible in
  the image, not the post's topic.
- Flip `cover.hidden = true` to `cover.hidden = false`.

The file beside the post plus that exact path keeps the cover partial
and OpenGraph happy. A flat post file is not a page bundle, so
`layouts/partials/cover.html` takes its absURL fallback: the rendered page
gets a plain `<img src="https://www.chicks.net/posts/<basename>.webp">`
with no srcset — exactly how every existing cover on the site renders
(e.g. the Joker Economy cover). Keep the leading slash so that absURL is
correct.

## 7. Verify and report

Run `just hugo` to rebuild, then confirm the cover appears in
`public/posts/<basename>/index.html` exactly as expected for a flat post
file: an `<img>` inside `<figure class="entry-cover">` whose `src` is
`https://www.chicks.net/posts/<basename>.webp` with the alt text
present — a plain img with no srcset, the absURL fallback. Also check
that `<meta property="og:image">` names the same webp and that the webp
was copied to `public/posts/<basename>.webp`.

Report the four files touched — raw PNG, prompt TXT, WebP, and the post —
with their sizes and the actual Spiral cost from the run.
