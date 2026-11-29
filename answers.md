# DevOps Assignment 1 — Answers

> **Status:** this draft includes the setup/progress screenshots currently available in `screenshots/`. They do not replace the required Linux lab screenshots or copied command output. Replace remaining `[FILL IN]` and `[PASTE ...]` placeholders with your own details and real evidence before submitting.

**Full name:** Muhammad Ameer Abdullah
**Roll number:** [FILL IN]
**Section:** [FILL IN]
**GitHub repository:** https://github.com/ameerabdullah03/devops-assignment-1
**Partner name:** [FILL IN]
**Your PR to partner:** [FILL IN]
**Partner's PR to you:** [FILL IN]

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
[PASTE THE REAL TERMINAL OUTPUT]
```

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
[PASTE THE REAL TERMINAL OUTPUT]
```

Explanation: `report.txt` uses 640: owner can read/write, group can read, others have no access. `run.sh` uses 754: owner can read/write/execute, group can read/execute, others can read. Screenshot: `![Part 2 Task 2](screenshots/p2t2.png)`.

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
[PASTE THE REAL TERMINAL OUTPUT]
```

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
[PASTE THE REAL TERMINAL OUTPUT, INCLUDING THE PIDS]
```

Explanation: Plain `kill` sends SIGTERM by default, asking the process to stop so it can clean up. `kill -9` sends SIGKILL, which cannot be caught or handled, so use it only if a process will not stop normally. Screenshot: `![Part 2 Task 4](screenshots/p2t4.png)`.

### Task 5: Identity, groups, sudo

Commands:
```bash
whoami
groups
sudo apt update
```

Output:
```text
[PASTE REAL OUTPUT; include only the relevant successful command output]
```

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
[PASTE REAL OUTPUT]
```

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
[PASTE REAL OUTPUT FOR EACH STATUS/COMMIT COMMAND]
```

Explanation: `.gitignore` keeps matching untracked files out of normal status listings; ignored files are not staged by `git add .` unless forced. The README, answers, and ignore rules are staged and committed.

### Task 3: Working tree, staging, repository

Commands and output:
```text
[PASTE THE README EDIT, git status, git add README.md, second git status, git commit COMMANDS AND EACH REAL OUTPUT]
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
[PASTE REAL OUTPUT; log must show at least four actual commits before final submission]
```

Explanation: `-u` sets the upstream so later pushes can use the current branch's default remote tracking branch. Repository link: [FILL IN exact public repository URL].

## Part 4 — Branching, merge conflicts, pull requests

### Task 1: Fast-forward merge

Commands:
```text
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
[RUN THESE COMMANDS AND PASTE THE REAL OUTPUT]
```

Explanation: This is a **[FILL IN: fast-forward or non-fast-forward]** merge because **[EXPLAIN WHETHER main moved after the branch was created]**.

### Task 2: Resolve a content conflict

Commands (make the first branch commit before creating the second branch):
```text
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
[PASTE REAL MERGE OUTPUT AND THE CONFLICTED FILE]
```

Conflict file before resolving:
```text
[PASTE THE ACTUAL FILE WITH GIT CONFLICT MARKERS]
```

Resolved `greeting.txt` (keep both greetings):
```text
Hello from A
Hello from B
```

Explanation: `<<<<<<<` marks the current branch's side; `=======` separates the two versions; `>>>>>>>` marks the incoming side. Both branches changed the same line differently, and Git cannot infer which wording or combination is intended. Resolve the file, remove the markers, stage it, and commit.

### Task 3: Partner pull requests and review

After your conflict exercise, switch to main, create the required `tips/yourname.md`, commit and push a branch. Do the corresponding review and comments on your partner's PR.

Your branch/file/commit/push commands and output:
```text
[PASTE YOUR REAL COMMANDS AND OUTPUT]
```

Your PR to partner: [FILL IN real PR URL]
Partner's PR to you: [FILL IN real PR URL]
Review comments: [SUMMARIZE TWO REAL, SPECIFIC COMMENTS; identify the line comment]
Review decision and merge result: [FILL IN]

### Task 4: Issue and closing commit

Commands/output:
```text
Create the issue in GitHub as titled "Add Part 6 notes" and add the `documentation` label. Then run these with your actual issue number:
printf 'Notes about Part 6.\n' >> notes.md
git add notes.md
git commit -m "Part 4: add Part 6 notes" -m "Closes #<YOUR ISSUE NUMBER>"
git push origin main
```

Closed issue link: [FILL IN]

## Part 5 — Services, environment variables, SSH

Use Ubuntu with systemd. Include real outputs and screenshots as directed by your instructor. Do not put private keys in this repository.

### Task 1: Apache service

Commands and output:
```text
[PASTE EXACT COMMANDS AND REAL OUTPUT: install apache2; check status; stop and prove stopped; start; enable; show is-enabled; journalctl today's entries]
```

Explanation: `systemctl start apache2` starts the service for the current session/boot. `systemctl enable apache2` configures it to start automatically on future boots; enabling does not itself mean it is currently running.

Screenshot: [LINK REAL SCREENSHOT IF REQUIRED]

### Task 2: Environment variable scope

Commands and output:
```bash
export APP_ENV=staging
echo "$APP_ENV"
printenv APP_ENV
[OPEN A NEW TERMINAL AND RUN printenv APP_ENV]
```

```text
[PASTE REAL OUTPUT FOR BOTH TERMINALS]
```

Explanation: An exported variable is available to the current shell and processes it launches. An independently opened terminal usually starts a new shell and will not inherit that temporary value; a user shell startup file such as `~/.bashrc` or `~/.profile` can set it for later sessions, depending on how the shell starts.

### Task 3: Passwordless SSH and scp with partner

Commands and output:
```text
[PASTE REAL COMMANDS/OUTPUT: partner hostname -I; ssh-keygen; ssh-copy-id; passwordless ssh; create hello-from-yourname.txt; scp; authorized_keys evidence with public key redacted as appropriate]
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
[PASTE OUTPUT FROM YOUR SUCCESSFUL RUN]
```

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

Successful run output and archive listing:
```text
[PASTE REAL OUTPUT FROM NORMAL RUN AND tar -tzf]
```

Missing-source proof (rename the source, run script, then print exit status):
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

Actual `crontab -l` and last log lines after at least two runs:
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
