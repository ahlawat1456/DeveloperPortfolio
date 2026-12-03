# System Profile

## Workstation Hardware & OS Specifications

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | Intel(R) Core(TM) Ultra 5 225U (14 CPU threads / cores) |
| Total RAM & Available RAM | 7.5Gi total, 7.0Gi available (517Mi used) |
| Primary Storage Size & Type | 1T (`sdd` virtual disk in WSL2; physical SSD on host) |
| OS Name & Kernel Version | Ubuntu 26.04.1 LTS — Linux `6.18.58.1-microsoft-standard-WSL2` (`x86_64`) |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

- 75 ÷ 2 = 37 remainder **1** (LSB)
- 37 ÷ 2 = 18 remainder **1**
- 18 ÷ 2 = 9 remainder **0**
- 9 ÷ 2 = 4 remainder **1**
- 4 ÷ 2 = 2 remainder **0**
- 2 ÷ 2 = 1 remainder **0**
- 1 ÷ 2 = 0 remainder **1** (MSB)

Reading the remainders from bottom to top:
**75₁₀ = 1001011₂**

---

### 2. Binary `110101` to Decimal (Positional Weight Method)

Each bit is multiplied by 2 raised to its positional index (from right to left, starting at 0):

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Power of 2** | 2⁵ | 2⁴ | 2³ | 2² | 2¹ | 2⁰ |
| **Weight** | 32 | 16 | 8 | 4 | 2 | 1 |
| **Value** | 1×32 = 32 | 1×16 = 16 | 0×8 = 0 | 1×4 = 4 | 0×2 = 0 | 1×1 = 1 |

Sum: `32 + 16 + 0 + 4 + 0 + 1 = 53`

**110101₂ = 53₁₀**

---

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware is built from millions of transistors that act as reliable two-state electronic switches—ON (`1`) and OFF (`0`)—making data storage and logic operations fast and resistant to electrical noise.
