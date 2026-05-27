# Hardware Operations Readiness Note

**Omid Jafari**  
Linux-based single-node health check and basic troubleshooting workflow

## Purpose

I made this small project to practice a first-level hardware and system inspection workflow related to junior hardware engineering and data center operations.

The script collects basic system information from a Linux environment, saves the output, and uses the result as the basis for a short troubleshooting note.

This was tested on Ubuntu 22.04 running in WSL2, not on a physical server. The point of the project is to show the workflow: check the system, collect facts, review logs, remove private details, and document findings clearly.

## What was checked

| Area | Command used | Purpose |
|---|---|---|
| OS and kernel | `uname -a`, `lsb_release -a` | Confirm Linux version and system environment |
| CPU | `lscpu` | Check CPU model, cores, architecture, and virtualization |
| Memory | `free -h` | Check available memory and swap |
| Storage | `lsblk`, `df -h` | Check disks, mount points, and disk usage |
| PCI devices | `lspci` | Review visible hardware devices |
| Network | `ip a` | Check network interfaces and IP configuration |
| Services | `systemctl --failed` | Check failed system services |
| Logs | `journalctl -p 3` | Review recent error-level logs |

## What I learned from the output

The script confirmed that the Linux environment was running correctly and that CPU, memory, storage, PCI devices, and network interfaces were visible.

No failed system services were found.

The recent error logs included WSL-related messages. In a real hardware or data center environment, I would not ignore these logs. I would document the exact message, check whether it affects the reported issue, and escalate with command output and timestamp if needed.

## Example troubleshooting scenario

Scenario: A machine is powered on, but it is not reachable through the network.

Initial checks:

1. Confirm power, cable, link lights, and switch port.
2. Check if the network interface appears in Linux using `ip a`.
3. Confirm IP address, subnet, and gateway.
4. Test connectivity with `ping`.
5. Check failed services using `systemctl --failed`.
6. Review recent error logs using `journalctl -p 3`.
7. Document commands used, results, timestamps, and next escalation step.

## Why this matters for hardware operations

For junior hardware and data center work, the first step is not guessing. The first step is collecting facts.

This small project shows how I approach that:

- check the system with basic Linux tools
- separate observed facts from assumptions
- review logs before escalating
- write a clear ticket-style summary
- remove private system details before sharing output
