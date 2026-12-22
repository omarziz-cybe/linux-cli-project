# Linux System Administration, Automation, and Development Environment

**Operating Systems (`CSE233`) — Final Project Report**  
Defensive Bash Scripting, Multi-Language Terminal Execution, and Git/GitHub Collaboration

---

## Team & Submission Information

| Field | Details |
| :--- | :--- |
| **Course** | Operating Systems (`CSE233`) |
| **Team Members & IDs** | **Omar Elsayed** (`224101541` — [omarziz-cybe](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2Fomarziz-cybe))<br>**Sara Mohamed** (`224101527` — [123456789hbysjdictjz-lab](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2F123456789hbysjdictjz-lab)) |
| **Environment** | Ubuntu Linux (VMware Virtual Machine) |
| **Submission Date** | December 16, 2026 |
| **GitHub Repository** | [`https://github.com/omarziz-cybe/linux-cli-project.git`](https://github.com/omarziz-cybe/linux-cli-project.git) |

> **Scope & Safety Note:**  
> All six Subproject 1 Bash scripts follow the course curriculum **without `awk` or `sed`**. Destructive or permission-changing actions are isolated to `test_main/`, `perm_test/`, and `restore_test/`.

---

## Repository Structure

```text
linux-cli-project/
├── subproject1/
│   ├── files.sh          # Directory & file management
│   ├── search.sh         # Searching & pipeline processing (outputs out.txt)
│   ├── perms.sh          # Permissions & user/group inspection
│   ├── sysinfo.sh        # System information report (outputs sys_report.txt)
│   ├── backup.sh         # Timestamped archive & selective restore
│   └── menu.sh           # Interactive & CLI menu controller
├── subproject2/
│   ├── script.sh         # Bash: user, date, and file count
│   ├── app.py            # Python: list sum & average
│   ├── app.c             # C: even/odd check
│   ├── app.cpp           # C++: squares 1–5
│   └── Main.java         # Java: factorial of 5
├── notes.txt             # Branching & merge conflict resolution file
└── README.md             # Final project report
```

---

## 1. Project Overview & Requirements Matrix

The repository `~/linux-cli-project` is structured into two verified subprojects plus Git/GitHub version control and mandatory AI/student declarations. Every requirement from `Project_4_Operating_Systems.pdf` maps directly to scripts and terminal evidence below.

| Spec | Requirement | Artifact & Evidence | Status |
| :---: | :--- | :--- | :---: |
| `4.1` | Directory & file management | `subproject1/files.sh` (Figure 1) | Verified |
| `4.2` | Search & pipeline processing | `subproject1/search.sh` → `out.txt` (Figure 2) | Verified |
| `4.3` | Permissions & user inspection | `subproject1/perms.sh` (Figure 3) | Verified |
| `4.4` | System status report | `subproject1/sysinfo.sh` → `sys_report.txt` (Figure 4) | Verified |
| `4.5` | Timestamped backup & restore | `subproject1/backup.sh` → `restore_test/` (Figure 5) | Verified |
| `4.6` | Menu controller & exit codes | `subproject1/menu.sh` (Figure 6) | Verified |
| `5.1` | 5-language terminal execution | `script.sh`, `app.py`, `app.c`, `app.cpp`, `Main.java` (Figure 7) | Verified |
| `5.2–5.4` | Git & GitHub remote workflow | `init`, `status`, `diff`, `commit`, `push`, `pull`, `clone` (Figures 8–10) | Verified |
| `5.5` | Branching, merge & conflict fix | `feature-notes`, `conflict-branch`, `notes.txt` (Figures 11–13) | Verified |

---

## 2. Subproject 1 — Linux CLI Management & Automation

### 2.1 Directory and File Management (`files.sh`)
Demonstrates absolute paths (`$HOME/linux-cli-project/subproject1/test_main`) and relative paths (`docs/`, `logs/`, `temp/`) with defensive checks (`[ ! -d ... ]` and `[ ! -f ... ]`) to avoid overwriting existing files. Copies `note.txt` with `cp`, moves and renames `old.txt` with `mv`, prints `ls -R`, and prompts before deletion via `rm -i`.

```bash
cd subproject1
chmod +x files.sh && ./files.sh
```

### 2.2 Searching and Text Processing (`search.sh`)
Searches `subproject1` using pipelines and writes all results to `out.txt` before printing them with `cat out.txt`.

- **File discovery & count:** `find . -name "*.txt"` piped into `wc -l`.
- **Error filtering & tally:** `grep "ERROR" data.log`, `grep -c`, and `grep ... | sort | uniq -c`.
- **Slice checks:** `head -n 3`, `tail -n 2`, and `wc -l` on `data.log`.

```bash
chmod +x search.sh && ./search.sh
```

### 2.3 Permissions and User/Group Management (`perms.sh`)
Creates `perm_test/secret.txt` in isolation, inspects initial permissions with `ls -ld` and `ls -l`, applies `chmod 750` and `chmod 600`, verifies ownership with `chown $USER:$USER`, and reports identity details via `whoami`, `id`, `groups`, `who`, and `tail -n 5 /etc/passwd`.

- **Permission weights:** Read (`r=4`), write (`w=2`), and execute (`x=1`) across owner, group, and others.
- **Target modes:** `750` gives owner `rwx` and group `r-x`; `600` restricts `secret.txt` to owner `rw-`.

```bash
chmod +x perms.sh && ./perms.sh
```

### 2.4 System Information Report (`sysinfo.sh`)
Captures system telemetry into `sys_report.txt` using `>` to initialize and `>>` to append.

| Command | Reported Information |
| :--- | :--- |
| `whoami` / `hostname` / `pwd` | Active user (`omar`), host name, and working directory |
| `date` / `uptime` | Current timestamp, timezone, runtime, and load averages |
| `df -h` / `free -h` | Human-readable disk capacity, RAM usage, and swap |
| `ps aux \| head -n 10` | Top active processes, PIDs, CPU, and memory snapshot |

```bash
chmod +x sysinfo.sh && ./sysinfo.sh
```

### 2.5 Automated Backup (`backup.sh`)
Checks that `test_main` exists, writes a timestamped archive (`backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`) via `tar -czf`, checks `$?` for success/failure, and demonstrates selective restore of `note.txt` into `restore_test/` using `tar -xzf`.

```bash
chmod +x backup.sh && ./backup.sh
```

### 2.6 Menu-Driven Controller (`menu.sh`)
Combines the Subproject 1 tasks inside a `while true` + `read -p` + `case` menu with a `run_task()` helper checking `[ -x "$1" ]` and `$?`. Supports direct CLI arguments (e.g., `./menu.sh 4`) and safely rejects invalid choices via `*)`.

```bash
chmod +x menu.sh && ./menu.sh
```

---

## 3. Subproject 2 — Multi-Language Execution & Git/GitHub

### 3.1 Terminal Compilation and Execution
Interpreted languages (Bash, Python) run line by line at runtime; compiled languages (C, C++) produce native binaries ahead of time; Java compiles to bytecode (`.class`) and executes on the JVM.

| Language | File | Task | Build & Run Command |
| :--- | :--- | :--- | :--- |
| **Bash** | `script.sh` | User, date, file count | `chmod +x script.sh && ./script.sh` |
| **Python** | `app.py` | List sum & average | `python3 app.py` |
| **C** | `app.c` | Even/odd check | `gcc app.c -o app_c && ./app_c` |
| **C++** | `app.cpp` | Squares 1–5 | `g++ app.cpp -o app_cpp && ./app_cpp` |
| **Java** | `Main.java` | Factorial of 5 | `javac Main.java && java Main` |

### 3.2–3.3 Local Git Setup & Change Tracking
Initialized the `main` branch (`git init -b main`), configured `user.name` and `user.email`, committed the baseline (`b9fac50`), updated `script.sh`, inspected `git status` and `git diff`, and recorded commit `9cf6dbd`.

```bash
git init -b main
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git status
git diff
git add .
git commit -m "Commit message"
git log --oneline
```

### 3.4 GitHub Remote Operations (`push`, `pull`, `clone`)
Connected local `origin` to `https://github.com/omarziz-cybe/linux-cli-project.git` using token-based authentication without storing secrets or tokens in repository files.

- **Pull & Clone Verification (Figure 9):** Verified `git pull` synchronization and cloned the repository into `test_clone`.
- **Push to Origin (Figure 10):** Pushed local `main` branch to GitHub (`git push -u origin main`).

### 3.5 Branching, Merge Conflict Resolution & Collaboration
- **Feature branch merge:** Created `feature-notes`, committed `notes.txt` (`edaae21`), and fast-forward merged into `main`.
- **Conflict & fix:** Conflicting edits on line 1 of `notes.txt` (`conflict-branch` vs. `main`) were resolved in `nano` by removing conflict markers, staging, committing (`c4e83e7`), and pushing to `origin/main`.
- **Team collaboration:** Both **Omar** (`omarziz-cybe`) and **Sara** (`123456789hbysjdictjz-lab`) participated with commits on `notes.txt` and branch updates (`main` and `feature-update`).

---

## 4. Terminal Evidence Figures Index

All 13 terminal screenshots are included in the submitted Word report (`Operating_Systems_Project_Final_Report.docx`).

| Figure | Description |
| :---: | :--- |
| Figure 1 | Execution of `files.sh` showing hierarchy and interactive `rm -i` confirmation. |
| Figure 2 | Execution of `search.sh` and pipeline report saved in `out.txt`. |
| Figure 3 | Execution of `perms.sh` showing before/after modes and account checks. |
| Figure 4 | Execution of `sysinfo.sh` and saved `sys_report.txt` output. |
| Figure 5 | Timestamped archive creation and selective file restoration (`backup.sh`). |
| Figure 6 | Interactive `menu.sh` execution and invalid-input handling. |
| Figure 7 | Terminal build and runtime output across all five Subproject 2 programs. |
| Figure 8 | Local repository initialization, staging, commit, and log output. |
| Figure 9 | Verifying `git pull` and cloning the repository into `test_clone`. |
| Figure 10 | Pushing local `main` branch to GitHub `origin`. |
| Figure 11 | Creating `feature-notes` branch and merging into `main`. |
| Figure 12 | Simulated merge conflict on `notes.txt`. |
| Figure 13 | Conflict resolution, push to `origin/main`, and updated history. |

---

## 5. Mandatory AI-Use & Student Declarations

| Declaration Item | Team Response |
| :--- | :--- |
| Used any LLM or AI tool? | Yes |
| Tools used | Google Gemini |
| Generated code or report content? | Yes |
| Reviewed, understood, tested & modified? | Yes |

**Chat History Reference:** [Gemini Chat Transcript](https://gemini.google.com/app/89ee628597f1407b)

### Student Declaration
We confirm that this submission accurately discloses all AI assistance and that both team members understand and take responsibility for the project.

| Student Name | Student ID | Date |
| :--- | :--- | :--- |
| Omar Elsayed | `224101541` | `2026-12-15` |
| Sara Mohamed | `224101527` | `2026-12-15` |
