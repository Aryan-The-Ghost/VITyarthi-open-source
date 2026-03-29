# The Open Source Audit — OSS Capstone Project

**Student Name:** Aryan Mishra  
**Registration Number:** 24BCE10083  
**Course:** Open Source Software (OSS NGMC)  
**University:** VIT Bhopal University  
**Chosen Software:** Git  

---

## About This Project

This repository contains the five shell scripts submitted as part of the Open Source Audit capstone project for the OSS NGMC course. The project involves auditing the open-source software **Git** — covering its origin story, licence (GPL v2), Linux footprint, FOSS ecosystem, and a comparison against its proprietary alternative.

---

## Repository Structure

```
VITyarthi-open-source/
├── README.md
├── system_identity.sh
├── package_inspector.sh
├── disk_permission_auditor.sh
├── log_analyzer.sh
└── manifesto_generator.sh
```

---

## Scripts

### Script 1 — `system_identity.sh`
Displays a system identity report like a welcome screen. Shows the Linux distribution name, kernel version, logged-in user, home directory, system uptime, current date/time, and the open-source licence covering the OS.

**Concepts used:** Variables, command substitution `$()`, `echo`, `uname`, `whoami`, `uptime`, `date`, `/etc/os-release`

**Run:**
```bash
chmod +x system_identity.sh
./system_identity.sh
```

---

### Script 2 — `package_inspector.sh`
Checks whether Git is installed on the system, finds its version and licence details, and uses a `case` statement to print a philosophy note about it and several other well-known FOSS packages.

**Concepts used:** `if-then-else`, `case` statement, `rpm -qi` / `dpkg -l`, pipe with `grep`, functions

**Run:**
```bash
chmod +x package_inspector.sh
./package_inspector.sh
```

---

### Script 3 — `disk_permission_auditor.sh`
Loops through a list of important system directories and reports the permissions, owner, group, and disk usage of each. Also audits Git-specific configuration paths.

**Concepts used:** Arrays, `for` loop, `ls -ld`, `awk`, `du -sh`, `cut`, conditional directory checks

**Run:**
```bash
chmod +x disk_permission_auditor.sh
./disk_permission_auditor.sh
```

---

### Script 4 — `log_analyzer.sh`
Reads a log file line by line, counts how many lines contain a given keyword, prints a summary, and displays the last 5 matching lines. Accepts the log file path and keyword as command-line arguments.

**Concepts used:** Command-line arguments `$1` `$2`, `while IFS= read -r` loop, `if-then`, counter variables, `grep`, `tail`, parameter expansion for default values

**Run:**
```bash
chmod +x log_analyzer.sh
./log_analyzer.sh /var/log/syslog error
```
> Replace `/var/log/syslog` with any log file path on your system. The keyword argument is optional and defaults to `error`.

---

### Script 5 — `manifesto_generator.sh`
Interactively asks the user three questions and generates a personalised open-source philosophy statement, saving it to a `.txt` file named after the current user.

**Concepts used:** `read -p` for interactive input, string concatenation, writing to a file with `>` and `>>`, `date`, `whoami`, alias concept (demonstrated via comment)

**Run:**
```bash
chmod +x manifesto_generator.sh
./manifesto_generator.sh
```
> Answer the three prompts when asked. The manifesto is saved as `manifesto_<username>.txt` in the current directory.

---

## Dependencies

All scripts are written in standard Bash and require no external installations beyond a typical Ubuntu/Linux system. The following standard tools are used:

- `bash` (version 4+)
- `git` — must be installed for Script 2 to detect it (`sudo apt install git`)
- `uname`, `whoami`, `uptime`, `date` — included in all Linux distributions
- `dpkg` or `rpm` — Script 2 supports both Debian and RPM-based systems
- `grep`, `awk`, `cut`, `tail`, `du`, `ls` — standard GNU coreutils

---

## How to Run All Scripts (Quick Start)

```bash
# Clone the repository
git clone https://github.com/Aryan-The-Ghost/VITyarthi-open-source.git
cd VITyarthi-open-source

# Make all scripts executable at once
chmod +x *.sh

# Run each script
./system_identity.sh
./package_inspector.sh
./disk_permission_auditor.sh
./log_analyzer.sh /var/log/syslog error
./manifesto_generator.sh
```

---

## Tested On

- Ubuntu 24.04.4 LTS (running in VirtualBox VM)

---

*VIT Bhopal University | Open Source Software Course | 2026–27*
