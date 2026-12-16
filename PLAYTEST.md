# Below the Bell acceptance

## First run
Swim beneath the brass platform. Ring the buoy to light up pearls for everyone. Gather three and return to the buoy to bank them. Watch the red hunter and surface for air. A death costs unbanked pearls.

1. Build from a clean checkout. Record commit, Studio version, device, client count and test duration. Start Play. Confirm a single HUD, visible goal and reachable first interaction. Verify exactly one score increment after the first complete deposit.
2. Start a local server with two clients. Trigger the same collectible simultaneously. Exactly one inventory gains it. Repeat with a player leaving mid-interaction. Check that the remaining player can still finish.
3. Reset while carrying resources. Confirm no extra score, duplicated inventory, stuck controls or orphaned HUD. Verify respawn and repeat the route. Check Studio output for new errors.
4. On a real touch device check text, prompt reach, camera occlusion and recovery. Record frame time p95 and peak memory over the same five-minute route. Target p95 under 33.3 ms. No more than 5% regression in either metric from the accepted build. Report unavailable measurements as unknown.
5. For onboarding changes use five new testers per build. Record unaided completions within ten minutes, first decision time and where each player got lost. Ask what they would do differently on run two. Small samples guide the next experiment. Do not claim retention from them.

## Release path
CI produces a place artifact only. Keep a separate private staging experience and isolated save keys. Record the approved universe, place, candidate SHA and last known good artifact with its checksum outside source control. Obtain authorization before uploading. Open the verified artifact in Studio and publish to the designated staging place. Repeat the route in a new server. Confirm save compatibility before any production change.

For an approved live release verify the exact destination and artifact again, publish that build to the designated place, join a fresh server and check spawn, interaction and deposit. On a failed smoke test halt rollout, restore the last known good build under the authorized rollback plan and retest. Never reverse a data migration by blindly reverting code. Keep a release log. Never publish every worker branch.
