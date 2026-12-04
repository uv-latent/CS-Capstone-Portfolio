# Linux workstation

Workstation snapshot from the capstone run. Available memory changes during use.

| Component | Specification |
| --- | --- |
| CPU | AMD Ryzen 7 260 with Radeon 780M Graphics, 8 physical cores |
| RAM | 14Gi total, 9.0Gi available |
| Primary storage | 953.9 GiB NVMe SSD (nvme0n1, non-rotational, contains the Linux boot partition) |
| Operating system | Bazzite 45 (Kinoite), kernel 7.3.5-ogc3.1.fc45.x86_64 |

## Binary Number Representation

| Division | Quotient | Remainder |
| --- | ---: | ---: |
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top gives **1001011₂**.

**110101₂** = 1 × 2⁵ + 1 × 2⁴ + 0 × 2³ + 1 × 2² + 0 × 2¹ + 1 × 2⁰ = 32 + 16 + 4 + 1 = **53₁₀**.

Digital circuits use binary because they can reliably distinguish two voltage ranges and use them to represent 0 and 1.

## Capture the live terminal output

Run this block from the repository root on the Linux workstation. Inspect the resulting file for private paths or process arguments before publishing.

```bash
{
  printf '$ ls -la ~\n'; ls -la ~
  printf '\n$ ps aux | head -10\n'; ps aux | head -10
  printf '\n$ df -h\n'; df -h
  printf '\n$ free -h\n'; free -h
} > Linux/commands_output.txt
```
