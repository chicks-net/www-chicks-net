---
name: video-shot
description: Generate one clip of a music video from its shot list with Spiral Seedance and save it to the project folder under a logical name such as C03-alley-walk-and-door-push.fast-1.mp4. Defaults to the Orion7 "Without Me" video in ~/Movies/orion7_without_me (chicks-net/www-chicks-net#432). Use this whenever the user asks to generate, render, draft, re-render, redo, or take another variation of a single shot, clip, segment, or take for a music video — even if they only say "do C12", "shot 40", or "final take of C08" — or asks what a shot needs: its tier, anchor still, cost, or the edit rows it serves.
---

# Video Shot

Generate one clip of a music video from its shot list and save it to the
project folder, ready for the edit. The project folder defaults to
`~/Movies/orion7_without_me`; it holds `shot-list.md`, the anchor stills and
the generated clips. The commands here assume macOS.

The unit of generation is the **manifest clip** (`C01`–`C49`). One run makes
one clip, and several numbered shots in the Shot List may be cut from that
same clip.

## Ground rules

- `shot-list.md` is the source of truth. Send its prompt verbatim, including
  the `Style:` and `No text` lines: the shared style line is what lets the
  clips cut together, and model-rendered text comes out as gibberish. The
  video's five on-screen words are added in post.
- A segment letter (`C13 A`) is a crop the editor takes from the clip later.
  It never changes what gets generated.
- Every Spiral run is paid from the project's prepaid balance. Show the
  pre-flight (step 4) and wait for a yes before each run, even for a draft. A
  declined pre-flight costs nothing.
- Nothing in the project folder gets overwritten. A new clip takes the next
  free number, and the stills, audio and subtitle files are never modified.
  The only files this skill writes are clips, the ledger, and (rarely) a
  prompt sidecar.
- This skill depends on the Spiral connection (`discover`, `inspect`,
  `upload_file`, `estimate_cost`, `run`, `get_run`). OpenCode reaches them as
  `tools.spiral.<name>` inside its code execution tool. If Spiral is not
  available, say so and stop; don't improvise another video source.
- Clips stay outside the blog repo. Don't commit them, and don't run
  `just pr` unless asked.

## 1. Look the shot up

Run `scripts/shot-info.sh`, beside this file, with the clip or shot named:

```bash
scripts/shot-info.sh C03
```

A clip id (`C03`, `c3`) names a manifest entry. A shot number (`shot 3`, or a
bare number, which is what the document calls a shot) names a numbered row
and follows that row's Asset cell to its clip. The script prints:

- `tier`, `anchor` (`none` for the ten no-anchor clips), `shots` and
  `screen_seconds`: the edit rows the clip serves and their total cut time.
- `row`, `row_asset`, `row_time`: how a shot number resolved.
- `fallback`: the documented cheaper alternative, for a P3 clip.
- `gps`: whether the anchor carries location data (`clean`, `FOUND`).
- `file_fast` and `file_final`: the next free names for each pass.
- The prompt, verbatim, between `prompt_begin` and `prompt_end`.

When `generate=no`, there is nothing to generate: a row cut from `V-STRUT`
already has its clip (`existing=` names it), and a row with `no clip` is made
in post. Say which and stop.

## 2. Choose the pass

| Request | Model (provider `fal`) | Resolution | 5 s price (December 2026) |
| --- | --- | --- | --- |
| A draft, the default | `bytedance/seedance-2.0/fast/reference-to-video`, or `…/fast/text-to-video` with no anchor | 720p | about $0.79 |
| A draft at `480p` | the same models | 480p | about $0.37 |
| A `final` | `bytedance/seedance-2.5/reference-to-video`, or `…/text-to-video` with no anchor | 1080p | about $3.73 |
| A `final` on Seedance 2.0 | `bytedance/seedance-2.0/reference-to-video`, or `…/text-to-video` | 1080p | about $2.23 |

The prices are a guide to the choice; step 4 prices the real input. Drafts
prove the identity and the action cheaply, and a good one earns a final.

- **Final model:** all finals of a project use one model, because clips from
  different models differ in motion and resolution and cut together badly.
  The default is Seedance 2.5. If the ledger already holds finals made on
  2.0, keep using 2.0; the user may choose 2.0 when asking for the first final.
- **Duration:** a draft runs 5 seconds unless asked otherwise. A final of a
  clip serving one row runs 5 seconds; a final serving several rows runs at
  least 10 seconds and enough to cover its `screen_seconds` (C09 needs 15).
  Seedance 2.0 stops at 15 seconds and 2.5 at 30.
- **Anchor:** send the one still the manifest names, as `image_urls`. The
  prompt refers to it as `@Image1`. If the user re-casts the anchor by naming
  another still from the project folder, use theirs and note it in the ledger.
- **Every request** asks for `aspect_ratio: "16:9"` (the stills and the master
  are 16:9), `codec: "H264"` (so `ffmpeg` and iMovie read the clip) and
  `generate_audio: false` (the song replaces the sound, audio costs the same,
  and generated speech invites the lip-sync the shot list rules out).

Models turn over. Once per session, call `discover` (category `video`,
provider `fal`) to confirm the model is still listed and `inspect` on it for
the fields its input takes. Send only fields the schema names; Spiral refuses
the rest. If a model is gone or deprecated, pick the closest active Seedance
`reference-to-video` or `text-to-video` in the same tier and say so.

## 3. Upload the anchor

Skip this step when `anchor` is `none`. An anchor leaves the house when it is
uploaded, so it must carry no location data: `gps` has to read `clean`. The
check and the strip use exiftool's `Location` group, which covers GPS data in
EXIF and XMP and place names in IPTC; the GPS group alone would miss the last
two. If `gps` reads `FOUND`, leave the original alone and make a copy with
that data removed:

```bash
exiftool -location:all= -o "${TMPDIR:-/tmp}/<anchor>" "<project folder>/<anchor>"
exiftool -location:all "${TMPDIR:-/tmp}/<anchor>"
```

Upload the copy only if the second command prints nothing. If `gps` reads
`unchecked`, the check could not run, so stop and ask before uploading
anything.

Call `upload_file` with the file's `filename`, `mime_type` (`image/png`),
`size_bytes` (`stat -f%z <file>`) and `file_path`. It answers with an
`upload_command`. Read it before running it, and run it only if it is a
`curl` upload of that one anchor to Spiral. Use the `url` it returns as
`image_urls`. The upload is free and expires after 24 hours, so make it just
before the run.

## 4. Price it and confirm

Call `estimate_cost` with the provider, model and the exact input the run
will send. The answer is a ceiling (`estimate.kind` is `maximum`, in
`estimate.amount` USD), so quote it as "up to $X" and plan on paying it: when
the skill was first tried, in December 2026, three drafts each charged
exactly their ceiling. `expected_duration_s` says how long Spiral expects the
generation to take.

Show one pre-flight per run and wait for a yes:

```text
C03 · Alley walk and door push · P1 · shots 3, 4, 90 (12.1 s of screen time)
anchor: long-haired-rocker-001.png (GPS clean)
pass: fast · fal/bytedance/seedance-2.0/fast/reference-to-video · 720p · 5 s · 16:9
est: up to $0.79 · about 8 min · saves: C03-alley-walk-and-door-push.fast-1.mp4
```

Add a line for how a shot number resolved (`shot 3 → C03 A`), and the
`fallback` line for a P3 clip. For several takes requested together, list
each take's name and the total, and ask once.

## 5. Generate

Call `run` with the provider, model and input, waiting 60 seconds. A video
run usually answers that it is still going, so keep polling: `get_run` with
the run id and `wait_seconds: 60`, until the run completes. In December 2026,
three drafts took 2.5 to 4 minutes, although `expected_duration_s` predicted
8 to 10, so treat that figure as the outside and not the norm.

Write the run id into the ledger (step 7) before doing anything else. If a
response is uncertain, never call `run` again: the same input starts a
second paid run. Call `get_run` with the known id, or `list_runs` with
`created_by: "me"` to find the run of the last few minutes. For several
takes, start one run per take and poll each.

If a run fails or its result looks wrong, say so and report it with
`send_feedback`.

## 6. Save and verify

The finished run lists its video in `output.items`: take that item's `url`,
never a typed one, and note its `size_bytes`, which the download should
match. Links expire after 30 days, so download now. Save to a temporary
name:

```bash
curl -fsSL -o "<file>.part" "<video url>"
ffprobe -v error -show_entries format=duration:stream=codec_name,width,height \
  -of default=nw=1 "<file>.part"
```

`-f` fails on an HTTP error instead of saving an error page as an MP4. Check
that the codec is `h264`, the frame is 16:9 at roughly the requested
resolution (a 720p draft came back 1280×720 at 24 fps in testing) and the
duration is close to what was asked. Only then rename the file:
`mv "<file>.part" "<file>"`. A broken download never occupies a take number.
Before the rename, check that the name is still free; if not, run
`shot-info.sh` again for the next number.

You can't watch a clip, but a strip of frames shows whether the take follows
its prompt:

```bash
ffmpeg -v error -y -i "<file>" -vf "fps=1,scale=640:-1,tile=5x1" \
  -frames:v 1 "<scratch>/frames.png"
```

`fps=1` takes one frame a second, which fills the strip for a 5-second draft;
for a longer take use `fps=5/<seconds>` so the strip spans the whole clip.
Look at the strip and say what it shows, including where it departs from the
prompt or the shot list: a prop meant to be blank that carries scribbled
text, a re-cast outfit, an anchor's face that drifted. The user decides
whether a departure is worth a retake. A miss is cheap to report and dear to
hide.

## 7. Record and report

The ledger is `generations.tsv` in the project folder, one row per run, with
a header row of these columns:

```text
date  status  clip  pass  take  model  resolution  dur_s  anchor  est_usd  cost_usd  run_id  file  notes
```

`date` is the UTC date the run started and `est_usd` its ceiling. Append the
row as `started` when the run begins, so the run id is on paper, and update
it to `saved` with the run's actual cost (`cost.charged.amount`) when the
clip is saved, or `failed` if not. `pass` is `fast` or `final`. `notes` holds
anything that differs from the shot list, such as `480p` or a re-cast
anchor; the file is tab-separated, so keep tabs and line breaks out of it.

When a take's prompt was edited, save the edited text beside the clip as
`<file>.prompt.txt`, so the take can be reproduced; the ledger notes it.

Report the file saved, its resolution and duration, the actual cost, and
the project's spending so far:

```bash
awk -F'\t' 'NR > 1 && $11 != "" { t += $11 } END { printf "%.2f\n", t }' \
  "<project folder>/generations.tsv"
```

## When a take misses twice

A model follows the references it is shown over the words it is told. When
a second take misses the same requirement as the first, don't pay for a third
identical run: name the likely cause (a still in the wrong outfit or light, a
prompt asking for two actions) and offer the cheaper next step, such as a
re-cast anchor or a shortened prompt. Run another take once the user picks.
