<div align="center">

# 🎯 Predator

**A Bash recon script: validates a target with regex and ping, then runs scans by module, all with a colored terminal UI.**

![Language](https://img.shields.io/badge/language-bash-2ea44f?style=for-the-badge) ![Modules](https://img.shields.io/badge/modules-5-0969da?style=for-the-badge) ![Status](https://img.shields.io/badge/status-in%20progress-8250df?style=for-the-badge)

</div>

---

## 🖥️ Preview

```
╭────────────────────╮
│     PREDATOR_I     │
╰────────────────────╯
┌──────────────┐
│  Help Panel  │
├──────────────┴─────────────────────────────────────────┐
│ [ -h or --help ] Helps you get the help panel          │
│ [ -t or --target ] Helps you select a target           │
│ [ -m or --module ] Helps you select a module           │
│ [ -v or --verbose ] Helps you change verbose to true   │
│ [ -lsm or --list-modules ] Helps you list all modules  │
└────────────────────────────────────────────────────────┘
```

## 🚀 Usage

```bash
chmod +x predator.sh
./predator.sh --target www.google.com --module all
```

Running it with no arguments shows the banner and the help panel.

## ⚙️ Options

| | Option | What it does |
|:-:|:--|:--|
| ❓ | `-h` · `--help` | Shows the banner and the help panel |
| 🎯 | `-t` · `--target` | Sets the target (default: `scanme.nmap.org`) |
| 🧩 | `-m` · `--module` | Selects the module to run |
| 📋 | `-lsm` · `--list-modules` | Lists every available module |
| 🔊 | `-v` · `--verbose` | Turns on verbose output |

## 🧩 Modules

| | Module | What it covers |
|:-:|:--|:--|
| 🔌 | `ports` | Port scan |
| 🌐 | `ip` | IP / DNS resolution |
| 📡 | `web_status` | Web status of the target |
| 🔎 | `fuzz` | Web fuzzing with a wordlist |
| 🧠 | `all` | Every module (default) |

## 🛡️ Target validation

Before anything runs, the target goes through two checks:

1. **Regex**: it must look like a domain, such as `www.google.com`.
2. **Ping**: `ping -c1` checks that the host responds.

If either check fails, Predator shows a red error box and exits.

## 📋 Requirements

- `bash`
- `ping`
- A terminal with true color support for the colors (`echo $COLORTERM` → `truecolor`)

> ⚠️ Only scan targets you own or have permission to test. `scanme.nmap.org` is made for practice.
