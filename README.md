# VLC Media Player Capstone Scripts

This repository contains the Bash shell scripts developed as part of a capstone project on **VLC Media Player**, a free and open‑source, cross‑platform media player under **GPL‑2.0‑or‑later** (UI) and **LGPL‑2.1‑or‑later** (core engine).

The scripts inspect the Linux system, analyze VLC‑related packages and directories, and demonstrate open‑source concepts through automation. They are written for **Linux** (Ubuntu/Zorin‑based) but can be adapted to other distributions.

---

## Scripts List

| Script | Purpose |
| --- | --- |
| `script1.sh` | Prints OS, kernel, user, uptime, and date. States that the software under audit is **VLC Media Player (GPL‑2.0 + LGPL‑2.1)**. |
| `script2.sh` | Detects if VLC is installed via `apt`/`rpm`, prints package info, and explains the GPL‑LGPL hybrid model. |
| `script3.sh` | Checks permissions, owner, and disk usage of key directories including `/usr/bin/vlc`, `/usr/lib/libvlc*`, `/usr/share/vlc`. |
| `script4.sh` | Reads a log file line‑by‑line, counts lines matching a keyword (default: `error`), and prints the last matching lines. Useful for VLC‑related logs. |
| `script5.sh` | Interactive script that generates a personal **open‑source manifesto** about VLC, freedom, and privacy‑respecting software. Saves to `manifesto_$USER.txt`. |

---

## How to Run

1. **Make scripts executable:**

   ```bash
   chmod +x *.sh
   ```

2. **Run each script:**

   ```bash
   ./script1.sh
   ./script2.sh
   ./script3.sh
   ./script4.sh path/to/logfile.txt [keyword]
   ./script5.sh
   ```

   For `script4.sh`, replace `path/to/logfile.txt` with an actual log file path and optionally give a keyword (default is `error`).

---

## Dependencies

- Bash
- Core Linux tools: `ls`, `du`, `grep`, `awk`, `sed`
- Package managers: `apt`/`dpkg` (Debian/Ubuntu/Zorin) or `rpm`/`dnf` (RHEL/Fedora)
- `systemctl` (for service checks; not directly used by VLC)

No external packages are required.

---

## Project Context

These scripts support a capstone report that explores:
- The origin and philosophy of VLC Media Player.
- Ethical aspects of open‑source media players.
- VLC’s footprint on Linux (installation, directories, processes, updates).
- A comparison between VLC (FOSS) and proprietary media players.

Each script is accompanied by a **screenshot** in the main project report, showing its output on the author’s system.

---

## License

The scripts themselves are:
- **Educational material**, not licensed as separate software.  
- Intended for learning and capstone‑project use only.  

The software they inspect — **VLC Media Player** — is licensed under:
- **GPL‑2.0‑or‑later** for the application UI.  
- **LGPL‑2.1‑or‑later** for the libVLC engine.  

More information:  
https://www.videolan.org/vlc/
