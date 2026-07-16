# Technical Competency Log: Linux CLI Foundations
**Date:** 2026-07-16
**Environment:** Ubuntu Server 22.04 LTS (VMware Workstation)
**Project:** Hybrid-Infra Deployment

## 1. Filesystem Navigation & Management
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `pwd` | Print Working Directory | Verifying current path before executing destructive scripts. |
| `ls -la` | List all files (including hidden) | Checking for hidden `.env` or `.ssh` configuration files. |
| `cd` | Change Directory | Navigating to `/etc/` for system-wide configuration changes. |
| `mkdir -p` | Create directory tree | Setting up structured project hierarchies (e.g., `docs/week1`). |

## 2. File Manipulation & Stream Editing
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `touch` | Create empty file | Initializing log files or placeholders for configuration. |
| `echo` | Print text / Redirect | Appending timestamps or status messages to a log file. |
| `cat` | Concatenate/View file | Quick inspection of short configuration files. |
| `tail -f` | Follow file end | Real-time monitoring of `/var/log/syslog` during a service crash. |
| `less` | Interactive pager | Auditing large log files without flooding the terminal buffer. |

## 3. Data Redirection & Search
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `>` | Overwrite Redirect | Replacing an old configuration file with a new version. |
| `>>` | Append Redirect | Adding a new entry to a history log without deleting previous data. |
| `find` | Name-based search | Locating all `.conf` files within the `/etc/` directory. |
| `grep -r` | Content-based search | Searching for "ERROR" or "CRITICAL" across all logs in a folder. |

## 4. File Operations
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `cp` | Copy | Creating a backup (`.bak`) before editing a critical system file. |
| `mv` | Move/Rename | Promoting a tested config file from `staging` to `production`. |
| `rm` | Remove | Cleaning up temporary files to save disk space. |

---
**Verification:** All commands validated in `~/hybrid-infra` environment.
