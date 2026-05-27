# Example Support Ticket

## Issue

Machine is powered on, but it is not reachable through the network.

## Environment

- Linux environment
- Basic system health check completed
- Network interface visible in the system

## Observed facts

- The machine is running.
- CPU, memory, and storage information can be checked.
- Network interface appears with `ip a`.
- No failed system services were found with `systemctl --failed`.
- Recent error logs were reviewed with `journalctl -p 3`.

## Checks completed

| Check | Command | Result |
|---|---|---|
| OS and kernel | `uname -a` | System information collected |
| CPU | `lscpu` | CPU information collected |
| Memory | `free -h` | Memory status checked |
| Storage | `lsblk`, `df -h` | Storage devices and usage checked |
| PCI devices | `lspci` | PCI devices reviewed |
| Network | `ip a` | Network interface visible |
| Failed services | `systemctl --failed` | No failed units found |
| Error logs | `journalctl -p 3` | Recent error logs reviewed |

## Initial assessment

The machine appears to be running and the network interface is visible.  
The issue may be related to IP configuration, switch port configuration, routing, firewall rules, or the physical network path.

## Recommended next step

1. Confirm cable and switch port status.
2. Confirm correct IP address, subnet, and gateway.
3. Test gateway reachability.
4. Check switch-side configuration if local checks do not show the cause.
5. Escalate to the network team with command outputs and timestamps.
