# DevOps Assignment 1 — Classes 1–3

Coursework covering DevOps concepts, Linux command-line tools, Git and GitHub, services, SSH, Bash scripting, and cron.

## Repository contents

- [`answers.md`](answers.md) — written responses, commands, terminal output, explanations, and screenshot links for Parts 1–6.
- [`scripts/`](scripts/) — the system report, Linux backup, and local website check scripts.
- [`notes.md`](notes.md) — topic summaries for revision.
- [`screenshots/`](screenshots/) — terminal screenshots referenced from the answers.
- [`EXAM_PREP.md`](EXAM_PREP.md) — midterm review and practice questions.

## Run the scripts

Use Ubuntu with Bash. From the repository root:

```bash
chmod +x scripts/*.sh
./scripts/sys_report.sh
./scripts/backup_linux.sh
./scripts/site_check.sh
```

`backup_linux.sh` expects `~/assignment/linux` to exist. `site_check.sh` checks whether `http://localhost` returns HTTP 200.

## Submission

Follow the assignment instructions in `answers.md`. Include real terminal output and the requested screenshots, commit the work as you complete each part, and keep the GitHub repository public until marking is finished. Submit `answers.md` (or a PDF of that same file) through the Google Classroom assignment.
