#!/usr/bin/env bash
#
# shot-info.sh — look up one clip (or one edit row) of a music-video shot
# list and print what is needed to generate it.
#
# Usage: shot-info.sh [project-dir] <C03 | c3 | shot 3 | 3>
#   No project dir: ~/Movies/orion7_without_me
#
# The project dir holds shot-list.md plus the generated clips. A clip id
# (C03) selects a Clip Manifest entry. A shot number (shot 3, or a bare
# number) selects a numbered row of the Shot List tables and follows its
# Asset cell to the clip that row is cut from — the manifest clip is what
# gets generated, since one generation serves several rows.
#
# Output: KEY=VALUE lines, then the clip prompt verbatim between
# prompt_begin and prompt_end. Values worth knowing:
#   generate        yes | no (no: the row uses an existing file, or no clip)
#   screen_seconds  total cut time of the edit rows this clip serves
#   gps             clean | FOUND | none | unchecked (anchor before upload)
#   file_fast       next free name for a Fast-tier take; file_final for a final
#
# Takes are numbered, so a new clip never overwrites an earlier one.
#
# Runs under bash 3.2 (the macOS system bash) and later.
# Requires: awk. exiftool is optional (the GPS check reads "unchecked"
# without it).

set -euo pipefail

usage() {
    echo "usage: ${0##*/} [project-dir] <C03 | c3 | shot 3 | 3>" >&2
    exit 2
}

die() {
    echo "${0##*/}: $*" >&2
    exit 1
}

(( $# == 1 || $# == 2 )) || usage
if (( $# == 2 )); then
    dir=$1 target=$2
else
    dir="$HOME/Movies/orion7_without_me" target=$1
fi
list="$dir/shot-list.md"
[[ -f $list ]] || die "no shot list at $list"

# "clip 3", "c3" and "C03" name a manifest clip; "shot 3", "#3" and a bare
# number name an edit row, which is what the document calls a shot.
# tr rather than ${target,,}: macOS ships bash 3.2, which lacks that syntax.
key=$(LC_ALL=C tr '[:upper:]' '[:lower:]' <<<"$target")
case $key in
    'clip '* | c[0-9]*) mode=clip ;;
    *) mode=row ;;
esac
key=${key#clip }
key=${key#shot }
key=${key#row }
key=${key#\#}
key=${key#c}
[[ $key =~ ^[0-9]+$ ]] || usage

# The list separates fields with a middle dot and titles with an em dash.
# Both are multi-byte, so awk runs in the C locale and matches them as the
# exact byte sequences held in dot and dash.
out=$(LC_ALL=C awk -v mode="$mode" -v key="$key" '
    BEGIN { dot = " \302\267 "; dash = " \342\200\224 "; apos = "\047\342\200\231" }

    function trim(s) { sub(/^[ \t]+/, "", s); sub(/[ \t]+$/, "", s); return s }
    function slug(s) {
        s = tolower(s)
        gsub("[" apos "]", "", s)
        gsub(/[^a-z0-9]+/, "-", s)
        sub(/^-+/, "", s)
        sub(/-+$/, "", s)
        return s
    }
    # A failed parse must not fall through to END, which would still print.
    function fail(msg) { print "shot-info.sh: " msg > "/dev/stderr"; failed = 1; exit 1 }

    # Inside a prompt block every line is copied verbatim until the fence.
    in_prompt {
        if ($0 ~ /^```[ \t]*$/) { in_prompt = 0; got_prompt = 1 }
        else prompt[cur] = prompt[cur] (prompt[cur] == "" ? "" : "\n") $0
        next
    }

    # Edit rows: | # | in → out | dur | look | lyric | shot | asset | treatment |
    /^\| [0-9]+ \|/ {
        split($0, f, "|")
        r = trim(f[2])
        if (r ~ /^[0-9]+$/) {
            row_asset[r] = trim(f[8])
            row_time[r] = trim(f[3])
            row_dur[r] = trim(f[4])
            if (row_dur[r] !~ /^[0-9]+(\.[0-9]+)?s$/)
                fail("cannot read the duration of shot " r ": " row_dur[r])
            if (match(row_asset[r], /^C[0-9][0-9]/)) row_clip[r] = substr(row_asset[r], 1, 3)
        }
        next
    }

    # Any heading closes the open clip block; "### Cnn — Title" opens one.
    /^##/ {
        in_prompt = 0; pending = 0; got_prompt = 0; cur = ""
        if ($0 ~ /^### C[0-9][0-9] /) {
            rest = substr($0, 5)
            p = index(rest, dash)
            cur = substr(rest, 1, p - 1)
            title[cur] = trim(substr(rest, p + length(dash)))
            slugof[cur] = slug(title[cur])
        }
        next
    }

    # "P1 · anchor still.png · shots 3, 4, 90" or "P3 · no anchor · shot 1"
    cur != "" && /^P[123] / {
        split($0, m, dot)
        tier[cur] = trim(m[1])
        a = trim(m[2])
        sub(/^anchor /, "", a)
        anchor[cur] = (a == "no anchor" ? "none" : a)
        shots[cur] = trim(m[3])
        sub(/^shots? /, "", shots[cur])
        next
    }

    # The fallback sentence of a P3 clip may follow another sentence on its
    # line and may wrap over more than one line. fb starts fresh each time.
    cur != "" && (pending || index($0, "Falls back")) {
        if ($0 ~ /^```/) {
            # A fence ends the search for a fallback sentence. The line falls
            # through so the fence rule below can open the prompt.
            pending = 0
        } else {
            if (!pending) { fb = ""; $0 = substr($0, index($0, "Falls back")) }
            fb = fb (pending ? " " : "") $0
            # A sentence ends at a period followed by a space or the end, so a
            # number such as 2.0 inside it does not cut it short.
            if (match(fb, /\.( |$)/)) { fallback[cur] = substr(fb, 1, RSTART - 1); pending = 0 }
            else pending = 1
            next
        }
    }

    cur != "" && !got_prompt && /^```text[ \t]*$/ { in_prompt = 1; next }

    END {
        if (failed) exit 1
        id = ""; row = ""; asset = ""
        if (mode == "clip") {
            id = "C" sprintf("%02d", key + 0)
            if (!(id in title)) fail("no clip " id " in the manifest")
        } else {
            if (!(key in row_asset)) fail("no shot " key " in the shot list")
            row = key
            asset = row_asset[key]
            if (match(asset, /^C[0-9][0-9]/)) id = substr(asset, 1, 3)
        }
        if (id == "") {
            # Rows cut from the existing strut clip, or from no clip at all.
            print "generate=no"
            print "row=" row
            print "row_asset=" asset
            if (asset ~ /^V-STRUT/) print "existing=singer-strut-club-stage.mp4"
            exit 0
        }
        if (!(id in tier)) fail("no tier line for " id " in the manifest")
        if (prompt[id] == "") fail("no prompt block for " id)

        # Screen time comes from the rows that cut this clip as their asset.
        sum = 0; n_rows = 0
        for (r in row_clip)
            if (row_clip[r] == id) {
                sum += substr(row_dur[r], 1, length(row_dur[r]) - 1) + 0
                n_rows++
            }
        if (n_rows == 0) fail("no shot row is cut from " id)
        # The manifest line lists the shots a clip serves, which can include
        # a fallback use; say so when the two counts disagree.
        if (split(shots[id], meta_rows, ", ") != n_rows)
            print "shot-info.sh: note: the manifest lists shots " shots[id] \
                " for " id ", but the Shot List cuts it from " n_rows \
                " row(s); the rest may be fallbacks" > "/dev/stderr"

        print "base=" id "-" slugof[id]
        print "generate=yes"
        print "clip=" id
        print "title=" title[id]
        print "tier=" tier[id]
        print "anchor=" (anchor[id] == "" ? "none" : anchor[id])
        print "shots=" shots[id]
        printf "screen_seconds=%.1f\n", sum
        if (row != "") {
            print "row=" row
            print "row_asset=" asset
            print "row_time=" row_time[row]
        }
        if (fallback[id] != "") print "fallback=" fallback[id]
        print "prompt_begin"
        print prompt[id]
        print "prompt_end"
    }
' "$list") || die "lookup failed for $target"

# A row with nothing to generate has no base name; just pass it through.
first=${out%%$'\n'*}
if [[ $first == generate=no ]]; then
    printf '%s\n' "$out"
    exit 0
fi
[[ $first == base=* ]] || die "unexpected output: $first"
base=${first#base=}
rest=${out#*$'\n'}
facts=${rest%%$'\n'prompt_begin*}
prompt=${rest#*$'\n'prompt_begin}

# The anchor leaves the house when it is uploaded, so it must carry no
# location data (the shot list's own rule). The originals are never modified
# here.
anchor=${facts#*$'\n'anchor=}
anchor=${anchor%%$'\n'*}
gps=none
if [[ $anchor != none ]]; then
    [[ -f $dir/$anchor ]] || die "anchor $anchor is missing from $dir"
    gps=unchecked
    if command -v exiftool >/dev/null 2>&1; then
        gps=clean
        # The Location group covers GPS data in EXIF and XMP and place names
        # in IPTC; the GPS group alone would miss the last two.
        [[ -z $(exiftool -location:all "$dir/$anchor" 2>/dev/null) ]] || gps=FOUND
    fi
fi

next_take() {
    # One more than the highest take number already on disk for this pass.
    local prefix=$1 max=0 n
    for f in "$dir/$prefix"-*.mp4; do
        [[ -e $f ]] || continue
        n=${f##*-}
        n=${n%.mp4}
        # 10# reads the number as decimal, so a zero-padded 08 is not octal.
        [[ $n =~ ^[0-9]+$ ]] && (( 10#$n > max )) && max=$((10#$n))
    done
    echo $((max + 1))
}

fast=$(next_take "$base.fast")
final=$(next_take "$base.final")

printf '%s\n' "$facts"
printf 'gps=%s\nnext_fast=%s\nfile_fast=%s.fast-%s.mp4\nnext_final=%s\nfile_final=%s.final-%s.mp4\n' \
    "$gps" "$fast" "$base" "$fast" "$final" "$base" "$final"
printf 'prompt_begin%s\n' "$prompt"
