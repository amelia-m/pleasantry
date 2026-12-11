# pleasantry project profile

Personal R package, public on GitHub under Amelia's own account.
No work data.

## AI attribution

Commits carry a `Co-Authored-By:` trailer and pull request descriptions a "Generated with" footer (Amelia, 2026-10-31, asked whether commits here should carry AI attribution: "yes").
The trailer names the model writing that commit, taken from the harness at the time, never copied from here or from an earlier commit.

## What agents have done here

The original package was written with Positron Assistant in a posit::conf(2026) workshop.
The rename, the move to the repository root, the defect fixes and the expanded word lists were done with Claude Code.
In November Claude Code also gave the functions their own error messages, each with a joke line, and drafted the slides and speaker notes for a meetup talk on how the package was built (`talk/`).
Keep this paragraph and the README's "How this was built" section in step.

## Tests

Run `devtools::test()` on the package root with R 4.6.1's `Rscript.exe`, from a script file, never `Rscript -e`.
On 2026-12-09 there were 44 `test_that` blocks in 4 files, with no known failures.

## Pushing and merging

Not delegated.
Pushing and merging wait for Amelia's yes.
