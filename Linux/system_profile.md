# System Profile and Linux Documentation
**Name:** Nishant Ahlawat
**University:** K.R. Mangalam University

**Course:** B.Tech CSE - AI & ML

## 1. System Specifications
| Component | Specification |
|---|---|
| CPU Model | Intel Core Ultra 5 225U |
| Logical CPUs | 14 |
| Cores reported by WSL (lscpu) | 7 |
| Threads per Core | 2 |
| Total RAM | 7.5 GiB |
| Available RAM | 6.9 GiB |
| Physical Storage | 512 GB SSD |
| SSD Model | PC SN5000S SDEPN SJ-512G-1006 |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |
| Environment | Windows Subsystem for Linux 2 |
Note: Ubuntu runs inside WSL2. Its reported root filesystem capacity is approximately 1007 GB, which is different from the physical SSD capacity.
## 2. Binary Number Representation
### A. Convert Decimal 75 to Binary
Divide the decimal number by 2 and record each remainder.
| Division | Quotient | Remainder |
|---|---|---|

| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |
Reading the remainders from bottom to top:
**75 (Decimal) = 1001011 (Binary)**
### B. Convert Binary 110101 to Decimal
Using positional weights:
110101
= 32 + 16 + 0 + 4 + 0 + 1
= **53 (Decimal)**
### C. Why Computers Use Binary
Computers use binary internally because electronic circuits can reliably represent two states, ON (1) and OFF (0), making data processing and storage efficient.
