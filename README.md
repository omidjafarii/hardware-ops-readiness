# Hardware Ops Readiness

## Overview

This is a small Linux health-check project I made to practice the kind of first-level checks used in hardware support and data center operations.

The script collects basic system information from a Linux environment and saves the output so it can be reviewed or attached to a troubleshooting note.

I tested this on Ubuntu 22.04 running in WSL2. It is not a real server environment, but the workflow is similar to the early checks I would do before escalating a hardware or system issue.

## What the script checks

The script checks:

- OS and kernel version
- CPU information
- Memory usage
- Storage devices and disk usage
- PCI devices
- Network interfaces
- Failed system services
- Recent error-level logs

## Why I made this

I wanted a small practical project related to junior hardware engineering and data center operations.

The goal was to practice:

- using Linux command line tools
- collecting useful system information
- reading basic hardware and network details
- checking logs and failed services
- documenting the result in a clear way
- removing private details before sharing output publicly

## Files in this project

| File | Purpose |
|---|---|
| `hardware_health_check.sh` | Bash script that runs the health checks |
| `sample_output_raw.txt` | Original output from my local machine, kept private |
| `sample_output_sanitized.txt` | Public version with private details removed |
| `README.md` | Short explanation of the project |

## Example troubleshooting use case

Example situation:

A machine is powered on, but it is not reachable through the network.

Basic checks I would start with:

1. Check power, cables, link lights, and switch connection.
2. Check if the network interface appears in Linux using `ip a`.
3. Check if the machine has an IP address.
4. Test basic connectivity with ping.
5. Check failed services with `systemctl --failed`.
6. Review recent error logs with `journalctl -p 3`.
7. Write down the commands used, the result, and the next step.

## Notes

This is a small learning project, not a full monitoring or diagnostic tool.

The point is to show a basic workflow: check the system, collect facts, protect private details, and document findings clearly.
