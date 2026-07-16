# Technical Competency Log: Linux Permissions, Processes & Streams
**Date:** 2026-07-16
**Environment:** Ubuntu Server 22.04 LTS (VMware Workstation)
**Project:** Hybrid-Infra Deployment

## 1. File Permissions (`chmod`)
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `chmod u+x file` | Owner gets execute | Making a script runnable |
| `chmod g-w file` | Group loses write | Protecting configs from team edits |
| `chmod o-r file` | Others lose read | Hiding sensitive files from outsiders |
| `chmod 755 script` | rwx r-x r-x | Standard permission for executables |
| `chmod 644 file` | rw- r-- r-- | Standard permission for regular files |
| `chmod 600 secret` | rw- --- --- | Locking down private keys/credentials |

## 2. Ownership (`chown`)
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `chown user:group file` | Transfer ownership | Handing over files when an employee leaves |
| `sudo` | Elevate privileges | Required for chown and system changes |

## 3. User Identity
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `whoami` | Show current user | Verifying identity before running commands |
| `id` | Show UID, GID, groups | Auditing user permissions |
| `groups` | Show group memberships | Checking team access levels |
| `sudo su - user` | Switch to another user | Testing permissions as a different account |

## 4. Process Management
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `ps aux` | Snapshot of all processes | Finding what's running on a server |
| `top` | Live process monitor | Real-time CPU/memory troubleshooting |
| `kill <PID>` | Graceful shutdown (SIGTERM) | Stopping a misbehaving process |
| `kill -9 <PID>` | Force kill (SIGKILL) | Killing frozen processes that ignore SIGTERM |
| `sleep 300 &` | Run process in background | Testing kill commands safely |

## 5. Pipes (`|`)
| Pattern | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `ps aux \| grep nginx` | Filter process list | Find if a service is running |
| `ls \| grep conf \| wc -l` | Chain filters + count | Count config files in a directory |
| `cat /etc/passwd \| grep bash` | Filter by login shell | Find real user accounts |

## 6. Data Streams (stdin, stdout, stderr)
| Stream | Number | Purpose |
| :--- | :--- | :--- |
| stdin | 0 | Data coming IN to a program |
| stdout | 1 | Normal output (buffered) |
| stderr | 2 | Error messages (unbuffered/immediate) |

| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `cmd > file` | stdout → file | Saving command output |
| `cmd 2> file` | stderr → file | Capturing only errors for troubleshooting |
| `cmd > file 2>&1` | Both → file | Complete log capture |
| `cmd > /dev/null 2>&1` | Silence everything | Quiet cron jobs |
| `cmd 2> /dev/null` | Hide errors only | Suppress expected warnings |

## 7. Utility Commands
| Command | Purpose | Production Use Case |
| :--- | :--- | :--- |
| `wc -l` | Count lines | Counting processes, files, users |
| `wc -c` | Count characters | Validating string lengths |
| `tail -n 20 -f file` | Last 20 lines + live follow | Monitoring logs in real time |
| `/dev/null` | Black hole (discard data) | Silencing unwanted output |

---
**Key Rules:**
- Always try `kill` before `kill -9`
- `grep` in a pipe matches itself — subtract 1 from count
- `find` searches disk; `grep` searches text (files or pipes)
- Don't use `cat file | grep` — just use `grep file`
- stderr prints before stdout because it's unbuffered
