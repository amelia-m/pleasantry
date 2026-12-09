# Open items

For Amelia to decide.
The 57 findings behind most of these are in `_scratch/combo-review.md` (gitignored, 2026-10-31), with real generated sentences and per-1,000 rates.
Its replacement words are suggestions, not checked against the banks.

- Replace "barely legal" in the modern bizarre adjectives?
  It carries a sexual connotation at the clean default and also gives "barely legal and illegal in three states".
  Suggestions: "legally distinct", "legally ambiguous", "technically permitted".
- Mass nouns after "a": replace the words, or stop those templates putting "a" before a subject?
  Sincere: kindness, creativity, curiosity, judgment, energy (together about 130 of every 1,000 plain `compliment()` calls).
  Grumpy: attendance, small talk, work, meeting behavior.
  Quirky, by blending: playlist curation, group chat etiquette.
  Shakespearean cheerful: merriment, laughter, revelry.
  Shakespearean sincere: constancy.
- "remarkably" with adjectives that already carry an adverb ("a remarkably not entirely terrible attendance"): drop "remarkably" from the sincere and grumpy templates and use `{a}`, or keep it for one-word adjectives only?
- Blunt grumpy group: 2 of the 7 grumpy templates, so about 287 of every 1,000 grumpy calls (measured with `_scratch/build_check.R`), up from about 164 for `onerous` and `uninspired` alone.
  Add more templates, or give the group a lower share?
- Suffixes after "and yet" read badly: "Nobody asked for your joyless attendance, and yet, and I mean it, darn it."
  Reword the template, or keep the trailing clause off it?
- `dance move` reads oddly in the singular (about 85 of every 1,000 cheerful calls).
  Replace it?
- Shakespearean vocabulary: change `labor` to `labour`, and `cosmicall` and `shadowe` to real words ("celestial", "shade")?
- Profanity: ", as heck" usually lands after a noun (about 1 in 6 mild outputs); move it to the intensifier path or drop it?
  Should an intensifier go before the last word of a multi-word adjective rather than the first ("your damn borderline impressive excuse")?
  Give Shakespearean its own intensifiers and suffixes, so "thy" and "you" stop colliding?
- Combo review findings marked keep or low priority still need your yes: glory, energy, raccoons in Shakespearean, ether-signal, thunderous, sunny + "ray of sunshine", unconquerable, radiant, -ly adjectives after "officially".
- Templates use a double hyphen (`--`) in places.
  Noticed, not reviewed.
  Keep it?
- The expanded word lists were chosen by an agent and no person has read them.
  Do you want to review them before they ship?
- `dev-history.md` has em dashes, kept because it records history.
  Replace them too?
- `apply_profanity()` puts the intensifier before the first plain-text match of the adjective in the finished sentence.
  No current adjective appears inside a template or subject it can pair with (checked by the 2026-11-03 branch review), but a new word could, and the stem check does not catch it for adjectives under four letters (`fey`).
  Insert the intensifier at the `{adjective}` placeholder instead, before the adjective is substituted?
- `compliment()` treats a template as a group's when its group has no subjects (`is.null(group$subjects)`).
  If a group is ever given subjects, its templates would quietly draw the bank's adjectives instead of the group's.
  Have `pick_group()` say directly that it picked a group? (/code-review, 2026-11-03)
- The repeated-word check skips words under four letters, so `fey`, `jig`, `hat` or `wit` could repeat elsewhere in a sentence.
  Compare short words whole? (/code-review, 2026-11-03)
- `farewell()` and `farewell_of_the_day()` have no `weirdness` argument: farewells are whole fixed sentences (four or five per mood), not templates filled from word lists, so there is nothing to blend.
  Add one?
  It would need quirky and bizarre farewell lines and the same tier weighting `compliment()` uses.
- The four-letter check blocks some words that are not repeats: "doorknob charisma" can never fill "...has strong main-character energy." because "char" matches "character".
  Accept it, or compare longer stems for some words? (Third review, 2026-11-04.)
- `aura's aura` repeats a word within one entry, which the check never compares with itself.
  Keep it as a deliberate joke? (Third review, 2026-11-04.)
- The `profanity` docs say profanity is added as an intensifier or a trailing clause, but `apply_profanity()` now returns the sentence unchanged when every candidate repeats a word.
  Not shown to happen with a real bank sentence.
  Mention it in the docs? (Third review, 2026-11-04.)
- `indefinite_article()` gives "an" for "oneself" and "ewe", both wrong; neither is in the banks.
  Extend the y/w list if such words are added? (Third review, 2026-11-04.)
- Meetup deck (`talk/`, branch `talk/meetup-deck`): confirm the four items under "Needs Amelia" in `talk/claims.md` (the disclosure line's "for a fresh reviewer agent and Amelia to check", "what to build" on slide 7, the reuse slide's wording in your own voice, and the workshop date, which an agent wrote into the README and the transcript timestamps support). (2026-11-10)
- Meetup deck: commit `7ffa6fa` on `talk/meetup-deck` still carries a one-line "not told" note about a folder delete during the workshop; it was removed from `claims.md` in the next commit.
  The branch has since been pushed with it, so the "squash first?" question is moot unless you want another history rewrite.
  Drop this item? (2026-11-10; updated 2026-12-09)
- Meetup deck: did you approve the pushes made by the October cloud sessions and the 2 November one (`claude/toy-project`)?
  No transcript of them is on this machine, so the deck says only "every push from her machine". (2026-11-10)
- The 8-digit number in the Positron Assistant exports (Amelia's university ID) is gone from every branch on GitHub: on 2026-12-08, with her approval, `main`, `talk/meetup-deck` and `dev-transcripts` were rewritten to replace it with `XXXXXXXX` (same length, so JSON and line numbers are unchanged) and force-pushed, with `main`'s ruleset switched off for the push and back on after.
  Every commit ID changed; the IDs cited in `talk/` and here were updated on 2026-12-09.
  The local `main` and `talk/meetup-deck` were moved onto the new history on 2026-12-09.
  The exports still hold local paths, Amelia's email addresses and masked `gh auth status` output, which she accepted (2026-12-01: "not urgent").
  Still open, for Amelia:
  - GitHub keeps the old commits reachable through the six pull request refs (`refs/pull/1` to `6`) and its cached views.
    Only a GitHub Support request can purge them; Amelia files it from her account.
    A draft is in `_scratch/github-support-request.md`.
  - `talk/claims.md` cites `f473799` and `a95de40`, the head commits of PR 3, which exist only under `refs/pull/3`.
    They stop resolving once Support purges the old history; cite the merge commit instead then?
  - The scratch files from the rewrite still contain the ID: `_scratch/nuid-rewrite` (a bare repo holding the old history), `_scratch/nuid-rewrite.sh`, `_scratch/nuid-verify.sh` and `_scratch/nuid-blob-map.sed`.
    Delete them, now or after the Support purge?
  - The local reflogs still reach the old commits until they expire, or until `git reflog expire --expire=now --all` and `git gc --prune=now` are run.
    Run those once the scratch files are deleted?
- Branch `fix/args-and-speed` (unattended, 2026-11-12): `n` above the integer range now errors with "`n` must be at most 2147483647."
  Keep that wording, or reword it?
  The rest of the branch changes no output for valid input (200 seeds across every argument combination compared byte for byte).
- `R CMD check` run from a git worktree gives a second NOTE, a hidden `.git` file, because a worktree's `.git` is a file and ends up in the tarball; a normal checkout does not.
  Add `^\.git$` to `.Rbuildignore`, or leave it?
- `check_n()` lives in `R/compliment.R` though `farewell()` uses it too.
  Move it to its own utilities file? (Branch review, 2026-11-13.)
