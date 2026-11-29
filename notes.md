# DevOps notes

## DevOps

DevOps is a set of practices and a culture that brings software development and IT operations together to deliver changes reliably and frequently. It emphasizes shared responsibility, automation, short feedback loops, and learning from outcomes.

## CALMS

- **Culture:** shared ownership, collaboration, and blameless learning.
- **Automation:** automate repeatable build, test, deployment, and operations tasks.
- **Lean:** reduce batch size and queues; deliver small increments and remove waste.
- **Measurement:** use outcomes and metrics to understand delivery and reliability.
- **Sharing:** make knowledge, feedback, and responsibility visible across teams.

## Three Ways

1. **Flow:** move work from development toward users smoothly; use small batches and remove handoff delays.
2. **Feedback:** make problems visible quickly through tests, monitoring, and fast communication.
3. **Continual learning and experimentation:** learn from success and failure, run safe experiments, and improve the system.

## DevOps lifecycle (common eight-stage model)

Plan → Code → Build → Test → Release → Deploy → Operate → Monitor. The stages form a loop; monitoring informs the next planning cycle. Tool choices depend on the tools taught in class, so use the course examples in the assignment answer.

## DORA metrics

- **Speed:** deployment frequency; lead time for changes.
- **Stability:** change failure rate; time to restore service (also called failed deployment recovery time in some material).

Metrics describe a delivery system and should guide improvement, not punish individuals.

## Linux permissions

Permission bits are read=4, write=2, execute=1. Add the bits for each class: owner, group, others. Thus `640` means owner `rw-`, group `r--`, others `---`; `754` means owner `rwx`, group `r-x`, others `r--`. Directories need execute permission to traverse/search them.

## Processes and services

A process is a running program with a PID. `ps` lists processes; `kill PID` requests termination with SIGTERM (15), which allows cleanup; `kill -9 PID` sends SIGKILL (9), which cannot be caught and should be a last resort. A systemd service is a managed unit. `systemctl start` affects the current boot; `systemctl enable` configures startup at future boots.

## Git model and common commands

Working directory → staging area/index (`git add`) → repository (`git commit`). `git status` shows where changes are. A branch is a movable name pointing to a commit. A fast-forward merge advances the target branch pointer when it has no divergent commits. A three-way merge combines divergent histories; overlapping edits can conflict.

Conflict markers: `<<<<<<<` begins the current side, `=======` separates sides, and `>>>>>>>` ends the incoming side. Resolve by editing the file into the intended final content, removing markers, then staging and committing.

Other merge-conflict types to recognize: content conflicts in the same lines; add/add; modify/delete; rename/rename or rename/delete; file/directory conflicts; and conflicts in binary files that Git cannot merge line by line. Exact labels and resolution options can vary by tool.

## Pull requests

A pull request proposes changes from a branch or fork for review before merging. A useful review checks correctness, clarity, tests, and scope; comments should be specific and constructive. Approval is a review decision, and merging integrates the proposed commits into the base branch.

## SSH and environment variables

SSH public-key authentication keeps the private key on its owner’s machine and installs the public key in the remote account’s `~/.ssh/authorized_keys`. Never share the private key: anyone holding it may impersonate its owner where the corresponding public key is trusted. `export NAME=value` sets an environment variable for the current shell and child processes; a new independent terminal does not inherit it. Shell startup files such as `~/.bashrc` or `~/.profile` can set persistent user variables, depending on shell/session type.

## Bash and cron

Scripts start with `#!/bin/bash`; command substitution uses `$(command)`. Quote variables, check required inputs, use meaningful exit codes, and make scripts executable with `chmod +x`. A cron schedule has five fields: minute hour day-of-month month day-of-week. Redirect `>> logfile 2>&1` to append both standard output and errors.
