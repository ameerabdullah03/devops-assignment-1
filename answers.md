# DevOps Assignment 1 — Answers

> **Status:** real output and screenshots have been transcribed where captures are available. Part 2 Task 4 shows failed `kill` attempts; Part 4 Task 2 shows an unresolved conflict; the Part 6 captures do not show the saved scripts being run by filename. Parts 3 Task 3, 4 Tasks 3–4, Part 5, and Part 6 Tasks 3–4 still need evidence. This is not ready to submit; replace remaining placeholders and complete the labs first.

**Full name:** Muhammad Ameer Abdullah
**Roll number:** 65553
**GitHub repository:** https://github.com/ameerabdullah03/devops-assignment-1

## Part 1 — DevOps concepts

### Task 1: Development and operations handoff

**Two problems and fixes (write in your own words):**

1. **Long release batches / slow feedback:** features wait while operations deploys infrequently. DevOps encourages small, frequent, automated changes with CI/CD and early testing, shortening feedback and reducing batch risk.
2. **Siloed blame / no shared ownership:** development and operations optimize separately and blame one another after failures. DevOps gives teams shared responsibility for delivery and reliability, with blameless reviews that identify system improvements.

### Task 2: Eight lifecycle stages

| Stage | Example free tool |
|---|---|
| Plan | GitHub Issues |
| Code | Git |
| Build | GNU Make |
| Test | ShellCheck |
| Release | GitHub Releases |
| Deploy | Ansible |
| Operate | systemd |
| Monitor | Prometheus |

Check these against the tools actually introduced in your class slides/labs and replace any that were not covered. The lifecycle order is Plan → Code → Build → Test → Release → Deploy → Operate → Monitor.

### Task 3: CALMS actions

- **Culture:** hold a short shared review after a lab failure and agree on one improvement.
- **Automation:** use a script to repeat setup or checks consistently.
- **Lean:** break an assignment feature into small changes and integrate them early.
- **Measurement:** track whether checks pass and how long a change takes to reach the shared branch.
- **Sharing:** document commands and findings in the shared repository and review one another's changes.

### Task 4: DORA and Three Ways

**(a)** Speed: deployment frequency and lead time for changes. Stability: change failure rate and time to restore service.

**(b)** Automated test fails a push within minutes — **Feedback**. Blameless review after an outage — **Continual learning**. Releasing small changes daily — **Flow**.

## Part 2 — Linux command line

Run these in Ubuntu from your home directory. For tasks 2 and 4, capture the requested terminal screenshots in `screenshots/`; include your username, command, and output in the visible terminal.

### Task 1: Create directories

Commands:
```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
```text
/home/ameer_abdullah/assignment/linux:
data

/home/ameer_abdullah/assignment/linux/data:
archive  reports

/home/ameer_abdullah/assignment/linux/data/archive:

/home/ameer_abdullah/assignment/linux/data/reports:
```

Screenshot: ![Part 2 Task 1](screenshots/Screenshot%202026-11-29%20204407.png)

Explanation: The `-p` option creates missing parent directories and does not fail if the directories already exist.

### Task 2: Files and permissions

Commands:
```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh
```

Output:
```text
-rw-r----- 1 ameer_abdullah ameer_abdullah 0 Nov 29 20:44 report.txt
-rwxr-xr-- 1 ameer_abdullah ameer_abdullah 0 Nov 29 20:44 run.sh
```

Explanation: `report.txt` uses 640: owner can read/write, group can read, others have no access. `run.sh` uses 754: owner can read/write/execute, group can read/execute, others can read. Screenshot: ![Part 2 Task 2](screenshots/9.png).

### Task 3: Search a sample log

Commands:
```bash
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep -c 'ERROR' server.log
grep -c 'WARN' server.log
grep 'ERROR' server.log | grep 'disk'
```

Output:
```text
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```

Screenshot: ![Part 2 Task 3](screenshots/10.png)

Explanation / answers: ERROR lines = **5**; WARN lines = **2**; lines containing both ERROR and disk are the matching `ERROR disk full` lines (three occurrences). The pipeline sends lines matching ERROR to the second grep, which retains lines containing disk.

### Task 4: Background processes and signals

Commands:
```bash
sleep 600 &
ps -ef | grep '[s]leep 600'
kill [FIRST_PID]
sleep 600 &
ps -ef | grep '[s]leep 600'
kill -9 [SECOND_PID]
```

Output:
```text
ameer_a+ 1310 448 0 20:46 pts/0 00:00:00 sleep 600
-bash: kill: [FIRST_PID]: arguments must be process or job IDs
[2] 1313
ameer_a+ 1310 448 0 20:46 pts/0 00:00:00 sleep 600
ameer_a+ 1313 448 0 20:46 pts/0 00:00:00 sleep 600
-bash: kill: [SECOND_PID]: arguments must be process or job IDs
```

This attempt did not stop either process: bracketed placeholders were typed instead of numeric PIDs. Rerun the stop commands with the PIDs shown by `ps` and replace this output with the successful result. Explanation: plain `kill` sends SIGTERM by default, asking the process to stop so it can clean up. `kill -9` sends SIGKILL, which cannot be caught or handled, so use it only if a process will not stop normally. Screenshot: ![Part 2 Task 4](screenshots/11.png).

### Task 5: Identity, groups, sudo

Commands:
```bash
whoami
groups
sudo apt update
```

Output:
```text
ameer_abdullah
ameer_abdullah adm cdrom sudo dip plugdev users
[sudo] password for ameer_abdullah:
Sorry, try again.
[sudo] password for ameer_abdullah:
Hit:1 http://archive.ubuntu.com/ubuntu noble InRelease
Hit:2 http://security.ubuntu.com/ubuntu noble-security InRelease
Hit:3 http://archive.ubuntu.com/ubuntu noble-updates InRelease
Hit:4 http://archive.ubuntu.com/ubuntu noble-backports InRelease
Hit:5 https://apt.postgresql.org/pub/repos/apt noble-pgdg InRelease
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
78 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

Screenshot: ![Part 2 Task 5](screenshots/12.png)

Explanation: `sudo` grants elevated privileges for a specific command and then returns to the normal account, reducing the time and scope of accidental or malicious root-level changes.

## Part 3 — Git and GitHub

> Perform these commands in your own repository. Include real command output for every command task. Each assignment part needs at least one separate commit.

### Task 1: Initialize repository and identity

Commands:
```bash
mkdir -p ~/devops-assignment-1
cd ~/devops-assignment-1
git init -b main
git config user.name "[YOUR NAME]"
git config user.email "[YOUR GITHUB EMAIL]"
git config user.name
git config user.email
```

Output:
```text
warning: re-init: ignored --initial-branch=main
Reinitialized existing Git repository in /home/ameer_abdullah/devops-assignment-1/.git/
ameerabdullah03
ameer.abdullah03@gmail.com
```

Screenshot: ![Part 3 Task 1](screenshots/13.png)

Explanation: Repository-local identity settings apply to commits made in this repository.

### Task 2: Ignore files and commit baseline

Commands:
```bash
printf '# DevOps Assignment 1\n' > README.md
printf '# Answers\n' > answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
mkdir -p tmp
touch server.log tmp/ignored.txt .env
git status --short
git add README.md answers.md .gitignore
git status
git commit -m "Part 3: create repository and ignore generated files"
```

Output:
```text
 M README.md
 M answers.md
On branch main
Your branch is up to date with 'origin/main'.

Changes to be committed:
  modified: README.md
  modified: answers.md

[main 296f592] Part 3: create repository and ignore generated files
2 files changed, 2 insertions(+), 507 deletions(-)
```

Explanation: `.gitignore` keeps matching untracked files out of normal status listings; ignored files are not staged by `git add .` unless forced. The README, answers, and ignore rules are staged and committed.

Screenshot: ![Part 3 Task 2](screenshots/14.png)

### Task 3: Working tree, staging, repository

Commands:
```text
[PASTE THE README EDIT, git status, git add README.md, second git status, AND git commit COMMANDS]
```

Output:
```text
[PASTE THE REAL OUTPUT AFTER EACH STATUS AND COMMIT COMMAND]
```

Explanation: Before `git add`, the edit is in the **working directory**. After `git add`, the staged snapshot is in the **staging area**. After `git commit`, that snapshot is recorded in the **repository**.

### Task 4: Push to GitHub

Commands:
```bash
git remote add origin git@github.com:[YOUR-USERNAME]/devops-assignment-1.git
git remote -v
git push -u origin main
git log --oneline
```

Output:
```text
error: remote origin already exists.
origin  git@github.com:ameerabdullah03/devops-assignment-1.git (fetch)
origin  git@github.com:ameerabdullah03/devops-assignment-1.git (push)
To github.com:ameerabdullah03/devops-assignment-1.git
   14b7fe7..296f592  main -> main
branch 'main' set up to track 'origin/main'.

296f592 Part 3: create repository and ignore generated files
14b7fe7 Update student details
780a8f3 Remove extra exam prep file
e4ceb39 Update README
7201593 Update README
8bb8418 Add answer draft and progress screenshots
e049951 Complete DevOps assignment
7703630 Part 1: add DevOps concept answers
```

Explanation: `-u` sets the upstream so later pushes can use the current branch's default remote tracking branch. Repository link: https://github.com/ameerabdullah03/devops-assignment-1

Screenshot: ![Part 3 Task 4](screenshots/15.png)

## Part 4 — Branching, merge conflicts, pull requests

### Task 1: Fast-forward merge

Commands:
```bash
git switch main
git switch -c add-notes
printf 'First note.\n' > notes.md
git add notes.md
git commit -m "Part 4: add initial notes"
printf 'Second note.\n' >> notes.md
git add notes.md
git commit -m "Part 4: extend notes"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output:
```text
Already on 'main'
Your branch is up to date with 'origin/main'.
Switched to a new branch 'add-notes'
[add-notes b7bb9f0] Part 4: add initial notes
 1 file changed, 1 insertion(+), 58 deletions(-)
[add-notes cf1ebf2] Part 4: extend notes
 1 file changed, 1 insertion(+)
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
Updating 296f592..cf1ebf2
Fast-forward
 notes.md | 60 +++---------------------------------------------------------
 1 file changed, 2 insertions(+), 58 deletions(-)
Deleted branch add-notes (was cf1ebf2).
* cf1ebf2 (HEAD -> main) Part 4: extend notes
* b7bb9f0 Part 4: add initial notes
* 296f592 (origin/main) Part 3: create repository and ignore generated files
* 14b7fe7 Update student details
* 780a8f3 Remove extra exam prep file
* e4ceb39 Update README
* 7201593 Update README
* 8bb8418 Add answer draft and progress screenshots
* e049951 Complete DevOps assignment
* 7703630 Part 1: add DevOps concept answers
```

Screenshot: ![Part 4 Task 1](screenshots/16.png)

Explanation: This was a **fast-forward** merge because `main` had not advanced independently after `add-notes` was created, so Git moved the `main` pointer to the branch tip.

### Task 2: Resolve a content conflict

Commands (make the first branch commit before creating the second branch):
```bash
git switch main
printf 'Hello from main\n' > greeting.txt
git add greeting.txt
git commit -m "Part 4: add main greeting"
git switch -c branch-a
printf 'Hello from A\n' > greeting.txt
git add greeting.txt
git commit -m "Part 4: change greeting on A"
git switch main
git switch -c branch-b
printf 'Hello from B\n' > greeting.txt
git add greeting.txt
git commit -m "Part 4: change greeting on B"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt
```

Output:
```text
Your branch is ahead of 'origin/main' by 2 commits.
nothing to commit, working tree clean
Switched to a new branch 'branch-a'
[branch-a e4731d5] Part 4: change greeting on A
 1 file changed, 1 insertion(+), 1 deletion(-)
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 2 commits.
Switched to a new branch 'branch-b'
[branch-b 6b88c2f] Part 4: change greeting on B
 1 file changed, 1 insertion(+), 1 deletion(-)
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 2 commits.
Updating cf1ebf2..e4731d5
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
```

Screenshot: ![Part 4 Task 2 conflict](screenshots/17.png)

Conflicted file output before resolving:
```text
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

Required resolved `greeting.txt` content (still needs to be saved, staged, and committed):
```text
Hello from A
Hello from B
```

Explanation: `<<<<<<<` marks the current branch's side; `=======` separates the two versions; `>>>>>>>` marks the incoming side. Both branches changed the same line differently, and Git cannot infer which wording or combination is intended. Resolve the file, remove the markers, stage it, and commit.

### Task 3: Partner pull requests and review

After your conflict exercise, switch to main, create the required `tips/yourname.md`, commit and push a branch. Do the corresponding review and comments on your partner's PR.

Commands:
```text
[PASTE YOUR REAL BRANCH, FILE, COMMIT, AND PUSH COMMANDS]
```

Output:
```text
[PASTE THE REAL TERMINAL OUTPUT]
```

Your PR to partner: [FILL IN real PR URL]
Partner's PR to you: [FILL IN real PR URL]
Review comments: [SUMMARIZE TWO REAL, SPECIFIC COMMENTS; identify the line comment]
Review decision and merge result: [FILL IN]

### Task 4: Issue and closing commit

GitHub action: Create an issue titled "Add Part 6 notes" and add the `documentation` label.

Commands:
```text
printf 'Notes about Part 6.\n' >> notes.md
git add notes.md
git commit -m "Part 4: add Part 6 notes" -m "Closes #<YOUR ISSUE NUMBER>"
git push origin main
```

Output:
```text
[PASTE THE REAL COMMIT AND PUSH OUTPUT]
```

Closed issue link: [FILL IN]

## Part 5 — Services, environment variables, SSH

Use Ubuntu with systemd. Include real outputs and screenshots as directed by your instructor. Do not put private keys in this repository.

### Task 1: Apache service

Commands:
```bash
sudo apt update
sudo apt install apache2
systemctl status apache2 --no-pager
sudo systemctl stop apache2
systemctl is-active apache2
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
journalctl -u apache2 --since today --no-pager
```

Output:
```text
[PASTE THE REAL OUTPUT FOR EACH REQUIRED COMMAND]
```

Explanation: `systemctl start apache2` starts the service for the current session/boot. `systemctl enable apache2` configures it to start automatically on future boots; enabling does not itself mean it is currently running.

Screenshot: [LINK REAL SCREENSHOT IF REQUIRED]

### Task 2: Environment variable scope

Commands:
```bash
export APP_ENV=staging
echo "$APP_ENV"
printenv APP_ENV
# In a new terminal, run:
printenv APP_ENV
```

Output:
```text
[PASTE REAL OUTPUT FOR BOTH TERMINALS]
```

Explanation: An exported variable is available to the current shell and processes it launches. An independently opened terminal usually starts a new shell and will not inherit that temporary value; a user shell startup file such as `~/.bashrc` or `~/.profile` can set it for later sessions, depending on how the shell starts.

### Task 3: Passwordless SSH and scp with partner

Commands:
```text
[PASTE THE REAL COMMANDS: partner hostname -I; ssh-keygen; ssh-copy-id; passwordless ssh; create hello-from-yourname.txt; scp; show authorized_keys without exposing your private key]
```

Output:
```text
[PASTE THE REAL TERMINAL OUTPUT; never include a private key]
```

Explanation: Keep the **private key** on your own machine. Share/install only the public key; if a private key is shared, someone else can impersonate its owner on systems that trust the matching public key. If partner networking is unavailable, document use of a second VM or `ssh localhost` as instructed.

Partner/machine setup used: [FILL IN]

### Task 4: systemd screenshots

Screenshot links: [FILL IN the required Part 5 screenshots under `screenshots/`]

## Part 6 — Bash scripting and cron

All three executable scripts are in `scripts/`; each starts with `#!/bin/bash`. Paste the script and the output from a successful real run for each task below.

### Task 1: `sys_report.sh`

Script:
```bash
#!/bin/bash

host_name=$(hostname)
today=$(date +%F)

printf 'Hostname: %s\n' "$host_name"
printf 'Date: %s\n' "$today"
printf 'Current user: %s\n' "$(whoami)"
printf 'Disk usage for /:\n'
df -h /
```

Successful run output:
```text
Hostname: DESKTOP-A4APO3E
Date: 2026-11-29
Current user: ameer_abdullah
Disk usage for /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  2.9G  953G   1% /
```

Screenshot: ![Part 6 Task 1 output](screenshots/18.png). The capture shows the commands entered and their output; also run the saved script as `./scripts/sys_report.sh` and capture that invocation to confirm the committed file runs.

### Task 2: `backup_linux.sh`

Script:
```bash
#!/bin/bash

source_dir="$HOME/assignment/linux"
backup_dir="$HOME/assignment/backups"

if [[ ! -d "$source_dir" ]]; then
    printf 'Error: source directory does not exist: %s\n' "$source_dir" >&2
    exit 1
fi

mkdir -p "$backup_dir" || exit 1
timestamp=$(date +%F-%H%M)
archive="$backup_dir/linux-$timestamp.tar.gz"

if tar -czf "$archive" -C "$HOME/assignment" linux; then
    printf 'Created backup: %s\n' "$archive"
else
    printf 'Error: failed to create backup: %s\n' "$archive" >&2
    exit 1
fi
```

Successful run output:
```text
Created backup: /home/ameer_abdullah/assignment/backups/linux-2026-11-29-2055.tar.gz
```

Screenshot: ![Part 6 Task 2 output](screenshots/19.png). The capture shows the script body entered and backup creation; also run the saved file as `./scripts/backup_linux.sh`, then paste that invocation's output.

Archive contents, captured with `tar -tzf`:
```text
[PASTE THE REAL ARCHIVE LISTING]
```

Missing-source commands:
```bash
mv "$HOME/assignment/linux" "$HOME/assignment/linux.saved"
./scripts/backup_linux.sh
echo $?
mv "$HOME/assignment/linux.saved" "$HOME/assignment/linux"
```

Missing-source output:
```text
[PASTE REAL ERROR OUTPUT AND echo $? RESULT; restore the source directory afterwards]
```

### Task 3: `site_check.sh`

Script:
```bash
#!/bin/bash

status_code=$(curl --silent --output /dev/null --write-out '%{http_code}' --max-time 10 http://localhost)
curl_status=$?

if [[ $curl_status -eq 0 && "$status_code" == "200" ]]; then
    printf 'OK\n'
    exit 0
fi

if [[ $curl_status -ne 0 || -z "$status_code" ]]; then
    status_code=${status_code:-000}
fi
printf 'FAIL (HTTP %s)\n' "$status_code"
exit 1
```

Apache running output and exit code:
```text
[PASTE REAL OUTPUT AND echo $?]
```

Apache stopped output and exit code:
```text
[PASTE REAL OUTPUT AND echo $?]
```

### Task 4: cron

Crontab entry (replace with your actual absolute home path):
```cron
*/2 * * * * /ABSOLUTE/PATH/TO/devops-assignment-1/scripts/site_check.sh >> /ABSOLUTE/PATH/TO/assignment/cron.log 2>&1
```

Commands:
```bash
crontab -l
tail -n 10 "$HOME/assignment/cron.log"
```

Output (after at least two scheduled runs):
```text
[PASTE REAL OUTPUT]
```

Time fields:

- Every day at 14:30: `30 14 * * *`
- Monday to Friday at 06:00: `0 6 * * 1-5`

## Submission checklist

- [ ] Replace all placeholders and add real command output/screenshots.
- [ ] Ensure `README.md`, `answers.md`, `.gitignore`, `notes.md`, `greeting.txt`, `tips/`, `scripts/`, and `screenshots/` exist.
- [ ] Commit each of the six parts as you complete them; verify `git log --oneline` has at least four commits as the task specifically requests, and preferably a clear commit per part.
- [ ] Push the repository and keep it public until marking is complete.
- [ ] Put the repository URL, both PR URLs, partner name, full name, roll number, and section at the top or in the Classroom private comment.
- [ ] Submit only `answers.md` (or its PDF) through the Google Classroom assignment's “Your work” section and click “Turn in” before the stated deadline.

## Supplementary setup and Git progress screenshots

These screenshots document setup and the initial repository push. The assignment-specific Part 2 and Part 5 screenshots still need to be captured from those lab tasks and linked in their sections above.

- WSL home directory and username: ![WSL setup](screenshots/1.png)
- Git identity and repository initialization: ![Git initialization](screenshots/2.png)
- Initial Git status: ![Initial git status](screenshots/3.png)
- First recorded commit: ![First commit](screenshots/4.png)
- Initial commit history: ![Initial git log](screenshots/5.png)
- Remote configuration and successful push: ![Successful GitHub push](screenshots/8.png)
