# Create mode

Write this repo's audit skill from nothing. Read [shape.md](shape.md) first; it says what you are building.

## 1. Learn the repo from the repo

Answer these from the code, the docs and the repo's own instruction files. Ask the user only what you cannot see for yourself.

**How it runs**

- What does a user touch: a web page, a command line, a desktop or mobile app, a service, a library? If there are several, name the main one and list the rest.
- How does it start on this machine? Use the repo's own documented way. Note ports, settings, data setup and sign-in.
- How can an agent act on it? Look first for what the repo already has: tests that drive it, scripts, endpoints. Add a general method only if there is none.
- What can be captured as evidence?
- Can two instances run side by side without sharing state?

**How it is built**

- What are the main folders or modules, and what does each own?
- Which areas depend on which, and in which direction?
- Where does each kind of new code go?
- What does the repo itself say about its structure, in its instruction files and docs?
- Where does the code today break that structure?

The code shows the structure as it is. The user knows the structure as it is meant to be. Where the two disagree, or the code is not consistent with itself, ask which is right. Do not pick one and write it down as the rule.

## 2. Make sure it runs

Start the app the way you plan to tell the auditor to start it. If the repo does not build or start, stop and report exactly what failed. An audit skill written against a repo that does not run teaches steps nobody has tried.

## 3. Write running.md

Write it while the app is running, from the commands you have just used. Run the health check and the clean-up yourself before you write them down.

## 4. Write the map

- **ownership.md** first. It tells you how to group the features.
- **Feature files** for the main features. Start with the handful that matter most: the ones users touch most, and the ones where a fault costs most, such as money, personal data or access. A few done properly beat many done thinly. Find them from routes, commands, menus and docs.
- For each feature, choose its attacks from the list in [shape.md](shape.md) and write the safe result expected for each. The safe result is what the code and the docs say should happen. If they do not say, ask; do not write down what you saw the app do.
- **map/README.md** last: the index, the commit you worked from as last confirmed, and an honest list of what is not covered yet.

Do not bend a proof step to fit data that happens to be missing. If a step needs something the starting state lacks, write that in the feature's traps.

## 5. Write SKILL.md

Follow the sections in [shape.md](shape.md), in order. Name the evidence folder. If keeping evidence out of version control needs an entry in the repo's ignore list, ask the user before adding it.

## 6. Put it where the agents read it

Follow "Where the audit skill lives" in [SKILL.md](SKILL.md).

## 7. Prove it

An audit skill nobody has run is a guess.

- **Run it cold.** Have a fresh agent, one that has seen none of your work, follow the audit skill on one feature from start to clean-up. Everything it has to ask or guess is a hole in the skill. Fix the skill and run it cold once more. Two cold runs are enough: after the second, fix what it found, run the changed steps yourself, and report any hole you left open. If you cannot start a fresh agent, follow the text yourself, step by step, doing only what it says, and tell the user it was not a cold read.
- **Show it can fail.** A gate that has never failed proves nothing. Give the audit a claim about one feature that you know is false, such as that it handles a case it does not, and confirm the verdict is fail for that reason. Where the repo's rules allow a throwaway copy of the code, also break one thing there that the audit should catch, such as removing a check, and confirm it is caught. Never plant a break in a working folder that other people or sessions share. If the repo allows no copy, say in your report that the gate has not been shown to catch a real break in the code.
- **Check the evidence survived.** After clean-up, the evidence is still where the skill says it is.

Clean up after every attempt, including the ones that failed.

## 8. Hand it over

Report as [SKILL.md](SKILL.md) says under "When you finish". Say plainly which features have files, which do not, and what you could not prove.
