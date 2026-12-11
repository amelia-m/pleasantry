# Open items

For Amelia to decide.
The 57 findings behind most of these are in `_scratch/combo-review.md` (gitignored, 2026-10-31), with real generated sentences and per-1,000 rates.
Its replacement words are suggestions, not checked against the banks.

- Handoff to agent-config drafted 2026-12-10, not yet pasted: review findings lost to a context summary, `_scratch/handoffs/2026-12-10-agent-config-review-findings.md`.
  Drop this line once Amelia says agent-config has it.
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
- Templates, farewell lines and the README use a double hyphen (`--`) in places.
  Noticed, not reviewed.
  Keep it?
- The expanded word lists were chosen by an agent and no person has read them.
  Do you want to review them before they ship?
- `dev-history.md` has em dashes, kept because it records history.
  Replace them too?
- `apply_profanity()` puts the intensifier before the first plain-text match of the adjective in the finished sentence.
  No current adjective appears inside a template or subject it can pair with (checked by the 2026-11-03 branch review), but a new word could, and the stem check does not catch it for adjectives under four letters (`fey`).
  Insert the intensifier at the `{adjective}` placeholder instead, before the adjective is substituted?
- [x] Settled (Amelia, 2026-12-10: "y" to confirming P7 of the 2026-12-09 sweep): each group in `R/banks.R` carries `group = TRUE` and `compliment()` tests `isTRUE(group$group)` (`6a8e248`); 24000 seeded calls gave identical output before and after, and the check failed when one marker was removed.
  Was: `compliment()` treats a template as a group's when its group has no subjects (`is.null(group$subjects)`).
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
- [x] Settled (Amelia, 2026-12-10: "y" to P3 of the 2026-12-09 sweep): the `profanity` docs of `compliment()` and `farewell()` now say it is "left out when every option would repeat a word already in the sentence" (`d745cea`).
  Was: the `profanity` docs say profanity is added as an intensifier or a trailing clause, but `apply_profanity()` now returns the sentence unchanged when every candidate repeats a word.
  Not shown to happen with a real bank sentence.
  Mention it in the docs? (Third review, 2026-11-04.)
- [x] Settled (Amelia, 2026-12-10: "y" to confirming P8 of the 2026-12-09 sweep, `9208b19`): extend the y/w list when such a word is added; the comment above the list in R/banks.R is the reminder.
  Was: `indefinite_article()` gives "an" for "oneself" and "ewe", both wrong; neither is in the banks.
  Extend the y/w list if such words are added? (Third review, 2026-11-04.)
- Meetup deck (`talk/`, branch `talk/meetup-deck`): confirm the four items under "Needs Amelia" in `talk/claims.md` (the disclosure line's "for a fresh reviewer agent and Amelia to check", "what to build" on slide 7, the reuse slide's wording in your own voice, and the workshop date, which an agent wrote into the README and the transcript timestamps support). (2026-11-10)
  The fresh-reviewer check named in the disclosure line was done on 2026-11-10 (`80bc9cc`); all four points still need you.
- Meetup deck: commit `7ffa6fa` on `talk/meetup-deck` still carries a one-line "not told" note about a folder delete during the workshop; it was removed from `claims.md` in the next commit.
  The branch has since been pushed with it, so the "squash first?" question is moot unless you want another history rewrite.
  Drop this item? (2026-11-10; updated 2026-12-09)
- Meetup deck: did you approve the pushes made by the October cloud sessions and the 2 November one (`claude/toy-project`)?
  No transcript of them is on this machine, so the deck says only "every push from her machine". (2026-11-10)
- The 8-digit number in the Positron Assistant exports (Amelia's university ID) is gone from every branch on GitHub: on 2026-12-08, with her approval, `main`, `talk/meetup-deck` and `dev-transcripts` were rewritten to replace it with `XXXXXXXX` (same length, so JSON and line numbers are unchanged) and force-pushed, with `main`'s ruleset switched off for the push and back on after.
  Every commit ID changed; the IDs cited in `talk/` and here were updated on 2026-12-09 (`95e172f`, not yet pushed).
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
- Branch `fix/args-and-speed` (unattended, 2026-11-12), merged in PR 5 (`e42c6b9`): `n` above the integer range now errors with "`n` must be at most 2147483647." followed by "That is more compliments than anyone has earned. Even you." (`05f242f`).
  Keep that wording, or reword it?
  The rest of the branch changes no output for valid input (200 seeds across every argument combination compared byte for byte).
- [x] Settled (Amelia, 2026-12-10: "y" to P1 of the 2026-12-09 sweep): `^\.git$` is in `.Rbuildignore` (`e09edf5`); a build of the tree before it, given a worktree-style `.git` file, put `.git` in the tarball.
  Was: `R CMD check` run from a git worktree gives a second NOTE, a hidden `.git` file, because a worktree's `.git` is a file and ends up in the tarball; a normal checkout does not.
  Add `^\.git$` to `.Rbuildignore`, or leave it?
- [x] Settled (Amelia, 2026-12-10: "y" to P2 of the 2026-12-09 sweep): `check_n()` moved, text unchanged, to `R/utils.R` (`ee53eea`).
  Was: `check_n()` lives in `R/compliment.R` though `farewell()` uses it too.
  Move it to its own utilities file? (Branch review, 2026-11-13.)
- [x] Settled (Amelia, 2026-12-10: "y" to P4, P5 and P6 of the 2026-12-09 sweep):
  - P4 (`6f84c45`): the `NEWS.md` bullet on `compliment()` gaining `mood` no longer lists three profanity levels, which contradicted the five in the bullet above it.
  - P5 (`5aa808a`): `dev-history.md`'s "Final state" heading is now "State at the end of October 2026".
  - P6 (`9c3aea5`): the README compares the transcripts with "a package of about 19 KB", measured from a 19488-byte source tarball, in place of "12 KB".

## Questions from the 2026-12-09 sweep (for Amelia)

- [x] Answered (Amelia, 2026-12-10): name the November work and the deck, "probably yes"; the history rewrite, "probably no". Drafted as P9 (`ea81e82`): one sentence in `README.Rmd`, `README.md` and the profile on the error messages and the deck; confirmed as it stands (Amelia, 2026-12-10: "y").
  Was: should README "How this was built" and the profile's "What agents have done here" also name the November work (package errors with joke lines, `0264cf1` and `05f242f`), the meetup deck, the unattended 2026-11-12 run and the 2026-12-08 history rewrite?
- [x] Settled (Amelia, 2026-12-10, asked whether the work email was right: "no"): `DESCRIPTION` now gives the personal address her commits use (`884d253`).
- [x] Done (Amelia, 2026-12-10: "then yes unless you have an arg against?"): r-lib's `check-release` workflow is in `.github/workflows/R-CMD-check.yaml` (added with `usethis::use_github_action()`, usethis 3.2.2), with its badge in `README.Rmd` and `README.md`; usethis's Codecov badge was dropped, since nothing uploads coverage.
  A local `rcmdcheck` with `--as-cran` on 2026-12-10 gave 0 errors, 0 warnings and 2 NOTEs: the CRAN-incoming note (new submission, and the badge URL answering 404 until the workflow is on GitHub) and the `*.local.md` files; with those added to `.Rbuildignore`, a rebuilt tarball no longer holds them, so 1 NOTE is expected (the check itself was not rerun).
  It runs on R release only, so base R's `match.arg()` wording pinned in snapshots can only break it after a new R release changes that wording.
  Was: add an `R CMD check` GitHub Actions workflow and its README badge?
  Today CI only builds the pkgdown site, so tests never run on GitHub.
- [x] Answered (Amelia, 2026-12-10): the deck is not frozen, "keep it updated"; the talk has "no specific date".
  Was: is the deck frozen as of 6 to 10 November, or should it tell the story up to the talk date, and what is the talk's date?
  Follows from it, not yet done: bring the deck up to date (PR 5 merged 2026-11-18, PR 6 on 2026-11-27; slide 6's "Four pull requests" and slide 8's "36 tests in 4 files" become current counts rather than dated qualifiers; 44 `test_that` blocks in 4 files on 2026-12-10).
  Slide 9's "15 MB of transcripts in a 12 KB package" is the figure from the time of the move (`0c190cc`, `b806745`); the README now says "about 19 KB" for today's package; keep the slide as history, or update it too?
- Slide 12 points the audience at the `dev-transcripts` branch.
  You accepted its remaining contents (local paths, email addresses, masked `gh auth status` output) on 2026-12-01 as "not urgent"; is advertising it in a public talk still fine?
- The items starting "`apply_profanity()` puts the intensifier before the first plain-text match", "The repeated-word check skips words under four letters" and "The four-letter check blocks some words that are not repeats" pull in different directions on the same check.
  Decide them together?
- [x] Answered (Amelia, 2026-12-10: "One PR now"): the sweep branch was fast-forwarded into `talk/meetup-deck`, and the deck and the sweep go to `main` in one pull request.
  Was: bring the sweep's code changes to `main` with the deck, or cherry-pick them into their own pull request?
- Recommended by the sweep's reviewers but left to you because they reword the deck or touch a thread you are handling:
  - `talk/claims.md` row "1 Title" cites `f473799`, which lives only under `refs/pull/3`; add the PR 3 merge `958e780` beside it now, rather than after the Support purge?
  - Slide 6 "Four pull requests" and slide 8 "36 tests in 4 files": since the deck is kept updated (answered above), replace them with current counts rather than qualifying them with "to 6 November" and "at the 6 November merge"?
  - Slide 8 "From 31 October, each bug fix came with a test": the cited time 2026-10-31T04:03Z is 30 October in US Central, and `dff86d9` (30 October) already pairs a fix with a test; say "From late October" and add a corrections row in `claims.md`?
  - The item starting "Meetup deck: commit `7ffa6fa`": the sweep recommends dropping it (the branch is pushed; a rewrite for a note already gone is out of proportion), but it is your call.
- [x] Done (Amelia, 2026-12-10: "y"): GitHub's "Automatically delete head branches" is on (`delete_branch_on_merge` true, set with `gh api` and read back).
- [x] Done (Amelia, 2026-12-10: "anything useful? if not, delete"): `_scratch/combo-review-body.md` (an earlier draft of `combo-review.md`) and `_scratch/combo_patch.py` (a one-off edit already applied to `combo_findings.R`) deleted.
- Minor points from the 2026-11-13 review of `a172d2c` (recovered from the session transcript on 2026-12-10; its point on a TODO item's sentences was fixed by the sweep's reflow):
  - `NEWS.md`: the bullets are each one long line holding several sentences; reflowing them to one sentence per line would be its own commit.
  - `tests/testthat/test-farewell.R`: the title "farewell(): n beyond the integer range gave R's own error and a warning" is 89 characters; cosmetic only.
  - The two assertions on `3e9` in the `compliment()` and `farewell()` tests each call the function twice; optional: capture the condition once with `expect_error()` and check both lines on it.

## Left open by the 2026-12-10 pre-PR review

The naive and requirements reviews of `main...talk/meetup-deck` and a `/code-review` (high); fixed findings are in commits `e30d601`, `ea026df` and `e7bdcc0`.

- The P9 sentence in `README.Rmd`, `README.md` and the profile says Claude Code "gave the functions their own error messages, each with a joke line", but only the `n` and `weirdness` errors got their own messages with a joke line (`0264cf1`, `05f242f`); the `shakespearean` and `date` errors are older and have none, and `mood` and `profanity` use base R's `match.arg()`.
  Reword all three to "gave the `n` and `weirdness` checks the package's own error messages, each with a joke line"? (Amelia confirmed the sentence as it stood; hers to change.)
- `talk/claims.md` "Needs Amelia" still says the fresh review is "true once the review happens"; the review was done on 2026-11-10 (`80bc9cc`), so only Amelia's own check is open.
  Reword it when the deck's disclosure line is settled (the item starting "Meetup deck (`talk/`").
- "Cite `958e780` beside `f473799`" appears twice, under "The 8-digit number" and under the sweep's recommendations; merge them when either is answered.
- The CI workflow is usethis's template as is: `branches: [main, master]` names a `master` branch the repository does not have, `--compact-vignettes=gs+qpdf` is for vignettes it does not have, there is no `workflow_dispatch` for manual runs, and it runs on Ubuntu with R release only (no Windows, macOS, devel or oldrel).
  Keep the template, or trim it and add jobs?
- `TODO.md` cites gitignored files (`_scratch/combo-review.md`, the Support draft, the handoff note) that a fresh clone lacks, and mixes settled `[x]` lines with open ones that have no `[ ]`; tidy the format, or keep it?
- Not checked by either review: the workflow's action pins (`actions/checkout@v6`, r-lib `@v2`) against upstream (no network), a render of the deck, and the deck's transcript-based claims.

## Deferred and assumed in the 2026-12-09 sweep

From the four stage-1 review reports of the sweep (code, docs, talk, TODO), each item as the reviewer wrote it; line numbers they cited in `TODO.md` are replaced by the item's opening words, since the file has been reflowed.

- Code review, deferred: `R/banks.R` was not read line by line for wording or grammar quality (mass nouns and the like are already in this file); it was checked by grep and by two probes only.
- Code review, deferred: `R CMD check` and `devtools::check()` were not run (they write a check folder); examples were not run separately.
- Code review, assumed: `DESCRIPTION`'s `Depends: R (>= 4.1.0)` is intended.
  It is the right floor for the `\()` lambda syntax.
  On R 4.1 and 4.2 a numeric `date` would be rejected with the package's "coercible" error, because `as.Date()` needs an `origin` there; the docs promise only a Date or a string, so this is not a defect.
  Not tested on R below 4.6.1.
- Code review, assumed: the `*_of_the_day()` defaults `mood = "sincere"` and `profanity = "none"` (single strings rather than the choice vectors) are deliberate.
  Errors then come from inside `compliment()` or `farewell()` with call `match.arg(mood)`; a probe showed this for `compliment_of_the_day(mood = "nope")`.
- Code review, observed, not a finding: `match.arg()` accepts partial values (`mood = "g"` gives grumpy); base R behavior and harmless.
- Docs review, assumed: the `dev-transcripts` link in the README resolves on GitHub; only the local remote-tracking ref was checked (no network).
  `git ls-remote origin refs/heads/dev-transcripts` would confirm.
- Docs review, assumed: the package was never submitted to CRAN (from the version number and repository text, not from CRAN).
- Docs review, inferred, not run: that `R CMD check` NOTEs a stray `.claude` directory in the tarball.
  (The sweep showed `pkgbuild::build()` put a `.claude` folder in the tarball before `^\.claude$` was added to `.Rbuildignore`; the NOTE itself was not run.)
- Docs review, not checked: why `.claude/` is ignored by git (no `.gitignore` or `info/exclude` line found by `git check-ignore -v`; probably a `.gitignore` inside `.claude/`, which was not opened).
- Docs review, not checked: what the README's "12 KB" originally measured, and the "49/49 tests" figure for October.
- Docs review, not checked: the `_pkgdown.yml` reference list against `NAMESPACE` beyond the four function names in the README.
- Docs review, not checked: whether the GitHub Pages site and the `gh-pages` branch are current (needs network).
- Docs review, deferred to the TODO review: every item in this file, including the one starting "`dev-history.md` has em dashes" and the one starting "`R CMD check` run from a git worktree", which it only cross-referenced.
- Docs review, left in place: the built tarball `_scratch/sweep-2026-12-09/pleasantry_0.0.0.9000.tar.gz` (regenerable; delete at will).
- Talk review, not checked: every claim in `talk/claims.md` marked "notes only" or "main session" that rests on the transcripts: the model counts (80 and 83 replies), the md line numbers, the quotes, "About a dozen prompts", and the Claude Code timestamps.
  The review was kept out of `convos/` and the transcripts; the check that would settle each is in the claims table's own "check:" text.
- Talk review, not checked: whether the Positron model switch happened on workshop day (slide 4's note); claims row 17 gives counts, not the date of the switch.
- Talk review, not checked: who merged PR 5 and PR 6.
  `gh pr view 5 --json mergedBy` (network) would settle it; the sweep's deck edits avoid depending on it.
- Talk review, assumed: the deck's test count means `test_that(` blocks, as claims row 41 says, not expectations; commit messages use other units ("96 expectations", "72 tests").
- Talk review, assumed: `pleasantry-dev.html` was hand-edited in `95e172f` rather than re-rendered; the diff shows only the two commit-ID strings changed.
- Talk review, not done: no render, so the slide layout, overflow and the `.smaller` slides were not checked visually.
  (The sweep's own edits to the HTML were also made by hand, without a render.)
- Talk review, not done: it ran no test suite; its "42" is a count of `test_that(` blocks.
- Talk review, minor, not raised as a fix: claims row 60 cites `DESCRIPTION` `URL` for the repository link, but `URL` holds only the site; the repository URL comes from `BugReports` minus `/issues`.
- Talk review, minor, not raised: slide 11's disclosure omits that PR 3 came from a separate Claude Code cloud session; slide 6's notes say so.
- TODO review, assumed, not checked: `_scratch/combo-review.md` and `_scratch/build_check.R` (cited at the top of this file and in the item starting "Blunt grumpy group"), and the rewrite scratch files and the Support draft (in the item starting "The 8-digit number"), exist; a listing of `_scratch/` would settle it.
- TODO review, assumed, not checked: the local reflogs still reach the old commits (sub-item starting "The local reflogs"); checking means reading `.git/` beyond log, show and grep.
- TODO review, not checked: "about 85 of every 1,000 cheerful calls" (item starting "`dance move`") and "about 1 in 6 mild outputs" (item starting "Profanity:"); a seeded run of 1,000 calls would settle each.
- TODO review, not checked: that `R CMD check` from a worktree gives the `.git` NOTE (item starting "`R CMD check` run from a git worktree"); taken from the item.
- TODO review, not checked: it ran no tests; it only loaded the package with `pkgload::load_all()`.
- TODO review, inference: the PR 3 head commits sit on the pre-rewrite history; their ancestry and identical trees were seen, not their content.
- TODO review, deferred to the talk review: two edits that touch `talk/`: citing the PR 3 merge `958e780` in `talk/claims.md` (now a question above), and rewording the deck's disclosure line "for a fresh reviewer agent and Amelia to check" to say a fresh reviewer agent checked the claims on 10 November and Amelia confirms them (not done; it is part of the "Meetup deck (`talk/`" item, which stays with you).
- TODO review, deferred: whether the remote still has a `fix/args-and-speed` branch to delete; its `git ls-remote` asked only for `main` and `talk/meetup-deck`.
