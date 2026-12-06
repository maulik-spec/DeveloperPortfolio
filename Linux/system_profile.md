# System Profile and Linux Evidence

## Environment

Captured 2026-12-06 10:21:59 +05:30 on the current Windows workstation. CIM and systeminfo access are restricted in this session, so hardware model and RAM figures are not available. No Linux-specific values have been inferred.

| Component | Specification |
|---|---|
| CPU model | Unavailable: system hardware query access is restricted |
| Logical processors visible to this process | 12 |
| Total / available RAM | Unavailable: system hardware query access is restricted |
| Primary volume | Windows C: volume, 226.1 GB total / 42.3 GB available; SSD/HDD type unavailable |
| Operating system | Windows, version 10.0.26300.0 (Environment.OSVersion) |
| Kernel | Windows NT family; Linux kernel version unavailable |

### Linux command availability

lscpu, free -h, lsblk, and uname -a are unavailable because this host is Windows and WSL is not installed. Linux/commands_output.txt records the limitation and available equivalents.

## Binary Number Representation

### Convert decimal 75 to binary

Repeated division by 2; read remainders from bottom to top:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Therefore, **75 decimal = 1001011 binary**.

### Convert binary 110101 to decimal

1x2^5 + 1x2^4 + 0x2^3 + 1x2^2 + 0x2^1 + 1x2^0 = 32 + 16 + 0 + 4 + 0 + 1 = 53.

Therefore, **110101 binary = 53 decimal**.

Computers use binary internally because digital circuits can reliably represent two stable states, commonly treated as 0 and 1.
