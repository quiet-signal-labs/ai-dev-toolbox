# Maintain mode

Bring an existing audit skill back in line with the repo. Code changes and the audit skill does not, so over time it describes an app that no longer exists. An audit run from a stale skill can pass work it never really tested.

Read [shape.md](shape.md) first; it is what the audit skill should look like when you are done.

## Outcomes

End with one of these, and say which:

- **Up to date.** Everything was checked against the code and the running app, and nothing needed changing.
- **Updated.** The audit skill was corrected, and each correction was proven.
- **Blocked.** The check could not be finished. Say exactly what stopped it.

## What you may change

Only the audit skill's folder. When the app does not do what the map says, there are two possibilities, and you must say which:

- **The map is stale.** The app changed on purpose. Fix the map.
- **The app is broken.** Report it to the user. Do not rewrite the map to match a fault.

## Steps

1. **Find it.** Read the whole audit skill at `.agents/skills/adversarial-audit/`. If it is missing, stop and switch to create mode.

2. **Compare it with the shape.** Note any part in [shape.md](shape.md) that this audit skill lacks or has let go thin, and anything in it that the shape rules out, such as a path that exists on only one machine or talk of plans and stages. An older audit skill may predate a rule.

3. **Read what changed.** From the commit recorded as last confirmed to now, read the changes to the repo. If no commit is recorded, use the last change to the audit skill itself and say that you did. Look for:
   - features that were added, removed or changed;
   - code that moved, was renamed or was split;
   - new folders, and folders whose job has shifted;
   - changes to how the app starts, is driven or is observed.

4. **Check the index.** Every feature file is in the index and every index entry has a file. Fix what is missing, extra or doubled.

5. **Check each feature against the code.** For every feature file, read the code behind it and ask whether the file still tells the truth: the behaviours, the ways in, the proof steps, the attacks. Where there are many features, give each to a separate helper agent that only reads and reports. Helpers do not drive the app and do not edit files.

6. **Look for what is missing.** A feature or a way in that exists in the code and not in the map. Point to the code before you call something missing.

7. **Check ownership.** Compare `ownership.md` with the repo as it stands.
   - A new area the map does not mention: add it, with what it owns.
   - Code that now sits outside the area that owns it: decide whether the structure changed on purpose or was broken.
   - The structure changes only when the user says so or the repo's own docs show it was meant. Otherwise the code is at fault: report it, and add it to known debt only if the user agrees to carry it.

   Never redraw the boundaries to match where the code has drifted. That turns every violation into the new rule.

8. **Run it live.** Even when the code reading found nothing. Start the app as `running.md` says and take every feature through its proof steps at least once. Run the health check before the first drive and again after anything surprising. If a feature cannot be reached, record what it needs and the route you tried; if the map left that need out, the map is stale.

9. **Fix and prove again.** Correct the audit skill. Run every corrected step live before you keep it. A corrected attack is run too, to see that it still bites.

10. **Record and report.** Set last confirmed to the commit you checked. Do not move it if the outcome is blocked. Then report as [SKILL.md](SKILL.md) says under "When you finish", and add:
    - what was stale in the map, and what you changed;
    - what is broken in the app, as a separate list, with evidence;
    - what the audit skill still does not cover.

Clean up everything you started. Leave the evidence.
