# P7: mailbell cask

Goal: `brew install broots144/tap/mailbell` installs the signed and notarized Workshop 144 build of Mailbell from workshop144/mailbell-dist (D-007).

1. This PR: the template fixture, `scripts/check-cask-template.sh` checking every cask against its own token's templates and URL, tests, D-007. No cask yet.
2. Create workshop144/mailbell-dist and publish the first stable release with its `release.sh`. The script writes `mailbell.rb` next to the signed DMG.
3. Open a PR here that adds that file as `Casks/mailbell.rb` and updates STATE.md. `just check` must pass: the template check, and the URL check against the published DMG.
4. After the merge: `brew install broots144/tap/mailbell` on a Mac without Mailbell, open the app from Finder, and confirm there is no Gatekeeper warning. Paste the result into STATE.md.
5. Each later release repeats step 3 with the new version and sha256.

Not in this phase: a job that opens the cask PR by itself, and `brew style` in `just check` (P5).
