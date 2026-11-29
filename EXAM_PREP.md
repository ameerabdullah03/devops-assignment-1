# Midterm preparation — Classes 1–3

The assignment document describes a 2-hour, 100-mark midterm: Section A has 10 MCQs with reasons, Section B has 10 short answers, and Section C has 10 detailed questions including commands/scripts. Suggested timing: A 20 minutes, B 30 minutes, C 60 minutes, leaving 10 minutes to review. Practice writing answers without notes and explain why, not only what.

## High-yield recall

- DevOps joins development and operations around shared delivery and reliability outcomes.
- CALMS = Culture, Automation, Lean, Measurement, Sharing.
- Three Ways = Flow, Feedback, Continual learning and experimentation.
- Common lifecycle order = Plan, Code, Build, Test, Release, Deploy, Operate, Monitor.
- DORA speed = deployment frequency + lead time for changes. Stability = change failure rate + time to restore service.
- Permissions: r=4, w=2, x=1; calculate owner/group/others separately.
- Git flow: working tree → staging/index (`git add`) → repository (`git commit`).
- SIGTERM is the normal graceful request; SIGKILL cannot be handled.
- `systemctl start` controls current state; `enable` configures startup at boot.
- Bash script first line: `#!/bin/bash`; cron fields: minute hour day-of-month month day-of-week.

## Section A practice: MCQs with reasons

Try answering before reading the key.

1. Which CALMS pillar focuses on repeatable machine-executed tasks? A Culture B Automation C Lean D Sharing
2. Which DORA metric measures delivery speed? A Change failure rate B Time to restore C Lead time for changes D Incident count
3. `chmod 640 file` gives which permissions? A rwxr----- B rw-r----- C rw-r--r-- D rwx------
4. What does `git add report.txt` do? A commits it B stages the current content C pushes it D creates a branch
5. A branch has two new commits and main has not moved since branch creation. Merging into main can be: A fast-forward B always conflict C rebase only D rejected
6. Which command sends SIGTERM by default? A `ps` B `kill PID` C `kill -9 PID` D `chmod`
7. Which systemd command enables startup at boot? A `systemctl run` B `systemctl enable` C `systemctl status` D `systemctl cat`
8. Which key belongs in `authorized_keys`? A private key B public key C both D neither
9. Which cron schedule runs weekdays at 06:00? A `0 6 * * 1-5` B `6 0 * * 1-5` C `0 6 1-5 * *` D `* 6 * * 1-5`
10. An automated test that rapidly reports a defect primarily illustrates: A Flow B Feedback C Continual learning D Measurement only

**Key with reasons:**

1. **B** — Automation means using tools/scripts for repeatable work.
2. **C** — Lead time measures elapsed time from a change being committed to its delivery; it is a speed metric.
3. **B** — 6 is rw- for owner, 4 is r-- for group, and 0 is --- for others.
4. **B** — `git add` places a snapshot in the staging area; a separate commit records it in repository history.
5. **A** — With no divergent main commits, Git can move the main pointer forward to the branch tip.
6. **B** — Plain `kill` sends SIGTERM unless another signal is specified.
7. **B** — `enable` configures a unit for automatic startup at boot.
8. **B** — The remote account stores the public key; the private key stays secret on its owner's machine.
9. **A** — Cron order is minute then hour; 1–5 selects Monday through Friday on typical cron implementations.
10. **B** — Fast test results create a short feedback loop.

## Section B practice: short answers

Write 2–4 sentences per answer, then check the key.

1. Explain CALMS.
2. Name the Three Ways and give one example of each.
3. Name the eight lifecycle stages in order.
4. Which DORA metrics measure speed and which measure stability?
5. Explain `chmod 754` by owner, group, and others.
6. Explain the three Git areas and how a change moves through them.
7. What do Git conflict markers indicate?
8. Compare SIGTERM and SIGKILL.
9. Compare `systemctl start` and `systemctl enable`.
10. Explain SSH public/private key roles and why private keys must remain private.

**Answer checks:**

1. Culture, Automation, Lean, Measurement, Sharing; be ready to give a concrete action for each.
2. Flow (small batches), Feedback (fast tests/monitoring), Continual learning (blameless review/experiments).
3. Plan → Code → Build → Test → Release → Deploy → Operate → Monitor.
4. Speed: deployment frequency, lead time. Stability: change failure rate, time to restore service.
5. Owner rwx, group r-x, others r--.
6. Working directory contains edits; `git add` stages a snapshot; `git commit` records it in history.
7. `<<<<<<<` begins one side, `=======` separates sides, `>>>>>>>` closes the other side; edit to desired content and remove markers.
8. SIGTERM asks a process to exit and permits cleanup; SIGKILL immediately stops it and cannot be caught.
9. Start runs now; enable configures automatic startup on boot.
10. Public key is installed on servers; private key proves identity and must not be disclosed.

## Section C practice: detailed tasks

Do these by hand in a terminal. Explain each command and rehearse exact syntax.

1. Create nested directories and show them recursively: `mkdir -p ~/lab/data/reports ~/lab/data/archive`; `find ~/lab -type d`.
2. Create files and set permissions: `touch report.txt run.sh`; `chmod 640 report.txt`; `chmod 754 run.sh`; `ls -l`.
3. Count ERROR lines: `grep -c 'ERROR' server.log`; count WARN similarly; filter both terms with `grep 'ERROR' server.log | grep 'disk'`.
4. Start background sleep and inspect it: `sleep 600 &`; `ps -ef | grep '[s]leep 600'`; then `kill PID`.
5. Git lifecycle: `git status`; `git add file`; `git status`; `git commit -m "message"`; explain where the content sits at each point.
6. Create and merge a branch: `git switch -c add-notes`; make commits; `git switch main`; `git merge add-notes`; explain a fast-forward.
7. Resolve a conflict: make different edits to the same line on two branches, merge, edit out markers, `git add greeting.txt`, `git commit`.
8. Explain GitHub pull request flow: fork/branch, commit, push, open PR, review comments, approval/request changes, merge.
9. Service commands: `sudo apt update`; `sudo apt install apache2`; `systemctl status apache2`; `sudo systemctl stop apache2`; `sudo systemctl start apache2`; `sudo systemctl enable apache2`; `systemctl is-enabled apache2`; `journalctl -u apache2 --since today`.
10. Write a Bash health-check script using `#!/bin/bash`, `curl --silent --output /dev/null --write-out '%{http_code}'`, `if`, and meaningful exit codes; schedule it with cron using absolute paths and `>> logfile 2>&1`.

## Bash and cron quick reference

```bash
#!/bin/bash
name=$(hostname)
today=$(date +%F)
printf '%s %s\n' "$name" "$today"

if [[ -d "$HOME/assignment/linux" ]]; then
    echo "source exists"
else
    echo "source missing" >&2
    exit 1
fi
```

Cron syntax is `minute hour day-of-month month day-of-week command`.

- Every two minutes: `*/2 * * * * command`
- Daily 14:30: `30 14 * * * command`
- Weekdays 06:00: `0 6 * * 1-5 command`
- Append stdout and stderr: `>> /absolute/path/cron.log 2>&1`

## Personal drill plan

1. Recite the acronyms, lifecycle, metrics, and signal differences from memory.
2. Run the Part 2 commands in Ubuntu and explain each output aloud.
3. Recreate the branch/merge/conflict lab from scratch until no notes are needed.
4. Type each script from a blank file, run success and failure cases, and predict exit codes first.
5. Do a timed mock: 10 MCQs with reasons (20 min), 10 concise answers (30 min), and 10 command/script problems (60 min), then review for 10 min.
