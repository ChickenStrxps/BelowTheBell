# Continuous development brief for Below the Bell

## Outcome
Build Below the Bell into a shippable multiplayer Roblox adventure. Start with one unforgettable ten-minute expedition. Make the signature scene in DESIGN.md playable through ordinary game systems. Keep improving after the first successful run.

## Context
Read README.md from line 1 for setup and current scope. DESIGN.md from line 1 defines the world, six milestones and the signature scene. src/Main.server.luau from line 1 creates the world, prompts and HUD. src/Rules.luau contains pure gameplay rules. tests/run.luau checks them. PLAYTEST.md defines acceptance and release. Check the current tree before relying on this map.

## Scope
You are the lead outside six concurrent worker slots. Own integration, priorities and the ledger. Give each worker one exclusive question and write boundary. Start by extracting interfaces on the integration branch before simultaneous edits to the same file. Use separate branches or isolated checkouts. Never let simultaneous workers write the same Studio session.

1. World owns src/World. Build traversal, landmarks, spatial simulation and reproducible seeds. Return a route and a blocked-route counterexample.
2. Systems owns src/Systems and Rules. Build resource choices, unlocks, failure and recovery. Return invariants and a replay.
3. Life owns src/Life. Make the environment respond visibly to player decisions. Demonstrate how two actions produce different outcomes from one state.
4. Experience owns src/Client and authored art. Handle input, camera, audio, accessibility and feedback. Return the same scene on touch and desktop. Ask the lead to map client code through Rojo before use.
5. Reliability owns src/Services. Build server validation, replication, persistence and profiling as needed. Test simultaneous claims and disconnects. Keep early progress session-only until persistence is tested.
6. Independent QA owns tests/acceptance and captures baseline evidence. Freeze acceptance before implementation. Seek a counterexample in an unseen scenario. Never repair or grade your own candidate. Use another independent reviewer for QA changes.

## Tools
Use git status --short --branch, git rev-parse HEAD and git rev-parse HEAD^{tree} to establish state. Run lune run tests/run.luau and rojo build default.project.json -o game.rbxlx. Use an isolated Roblox Studio test place for real play. Run gh run list --limit 3 to verify remote checks. No production credentials or public publishing in this loop.

## Hard parts
Keep six workers busy on independent useful work when possible. Refill a completed slot immediately with the next unblocked task. While a candidate awaits Studio, prepare fixtures, capture baseline routes or reproduce a different defect. Never manufacture busywork. Serialize integration. Keep the combined build playable. Rebase and retest each candidate against the latest accepted tree. Avoid simultaneous rewrites, decorative menus before gameplay, and generators that produce volume without new choices.

## Done when
For each round, read the untracked .hillclimb.md or initialize it from DESIGN.md. Rank the top five blockers by player impact, confidence and effort. Pick the first unmet milestone. Define one observable improvement, fixed baseline, regression limits, test duration and holdout before editing. Use the same seed, device and player count for comparisons. Log actual numbers and unknowns. Ship the smallest complete change that beats baseline on the chosen measure and passes all gates. Reject ties and regressions. Preserve failed evidence outside the production tree. Record SHA, tree, commands, result, clips, failures and next ranked work. Start the next round automatically within budget. Reconstruct from Git and CI if the ledger is lost.

## Stop and tell the user when
A required model is unavailable, authorization is missing, the evaluator is wrong, a destructive migration is needed, or all useful work depends on inaccessible tools. Give the blocker, evidence, options and recommendation. At budget expiry finish verification or leave an isolated candidate. Respect cancellation immediately.

## Run settings
Request six concurrent GPT-6.3 Ultra workers at the highest supported reasoning effort. Verify the actual model selection and concurrency before starting. Never substitute. Use the supplied runtime budget. If none is supplied, run ten rounds per invocation and emit a resumable checkpoint. A prompt cannot schedule its own next invocation.

## Rules
On a DARVIS host use Labs mode, read its local DARVIS.md, use Cortex find before research and have the lead save and read back reusable evidence. Children report to the lead. Use one owner per question. Give every worker a self-contained brief in this same nine-section order with current paths, exact checks and boundaries. Never weaken checks, expose private data, move the user's cursor, spend currency or send external messages. Use original assets. Only push when authorized. Preserve unrelated work. Never count a build or a scripted bot as proof of human enjoyment.
