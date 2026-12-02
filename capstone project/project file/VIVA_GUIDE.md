# ETCCNT301: Capstone Viva Preparation Guide (5 Minutes)

**Student Name:** Anurag Mishra  
**Roll Number:** `2501010175`  
**Personal Number ($K$):** `75`  

---

## 1. Quick Summary of Your Parameters
- **Roll Number:** `2501010175` → Last 2 digits give **$K = 75$**.
- **Box Start Row:** Row $K = 75$.
- **Box Height:** $20$ rows (Row 75 to Row 94).
- **Box Width:** $16 \times ((K \bmod 4) + 1) = 16 \times ((75 \bmod 4) + 1) = 16 \times 4 = 64$ pixels ($4$ words per row).
- **Screen Start Address:** `SCREEN + 32 * 75` = `16384 + 2400 = 18784`.
- **Assembler Feature ($K \bmod 3$):** $75 \bmod 3 = 0$ (Handling error reporting with line numbers and duplicate label safeguards).

---

## 2. On-the-Spot Code Modifications (Expected Viva Tasks)

### Question: "Move the box down by 5 rows" (or change starting position)
In [Box.asm](file:///c:/Users/Acer/OneDrive/Desktop/CAPSTONE%20Anurag/Project%20Files/Box.asm#L28):
- Current code:
  ```asm
  @18784          // Row 75 start address: 16384 + 32 * 75
  D=A
  @row_addr
  M=D
  ```
- To move down by 5 rows (Row 80):
  New address = `16384 + 32 * 80 = 18944`.
  Change `@18784` to `@18944`.

### Question: "Make the box taller / shorter"
In [Box.asm](file:///c:/Users/Acer/OneDrive/Desktop/CAPSTONE%20Anurag/Project%20Files/Box.asm#L33):
- Current code:
  ```asm
  @20             // BOX_HEIGHT = 20 rows
  D=A
  @row_count
  M=D
  ```
- Change `@20` to the new height requested (e.g., `@30` for 30 rows).

### Question: "Make the box wider / narrower"
In [Box.asm](file:///c:/Users/Acer/OneDrive/Desktop/CAPSTONE%20Anurag/Project%20Files/Box.asm#L49):
- Current code:
  ```asm
  @4              // 4 words = 64 pixels
  D=A
  @col_count
  M=D
  ```
- Change `@4` to `@3` (for 48 pixels) or `@2` (for 32 pixels).

---

## 3. Likely Viva Questions & Instant Answers

1. **How does the CPU differentiate between an A-instruction and a C-instruction?**
   - *Answer:* Through bit 15 (`instruction[15]`). If bit 15 is `0`, it is an A-instruction and loaded into the A-Register. If bit 15 is `1`, it is a C-instruction decoded into ALU control bits, destination register enables, and jump conditions.

2. **How does Memory mapping work in Hack?**
   - *Answer:* 
     - `0x0000 - 0x3FFF` (0 to 16383): RAM16K (`address[14] == 0`)
     - `0x4000 - 0x5FFF` (16384 to 24575): Screen Memory map (`address[14..13] == 10`)
     - `0x6000` (24576): Keyboard register (`address[14..13] == 11`)

3. **How does the Assembler work (Two passes)?**
   - *Answer:*
     - **Pass 1:** Scans the code, strips comments/whitespace, and records label addresses `(LABEL)` into the symbol table without advancing ROM counters.
     - **Pass 2:** Generates 16-bit binary machine code. Encodes A-instructions (allocating RAM addresses 16+ for new variables) and C-instructions.

4. **What mistake did you fix during development?**
   - *Answer:* In `Box.asm`, in `NEXT_ROW`, `M=M+D` was originally used. Hack ALU only supports `M=D+M` (mnemonic order `D+M`). The custom assembler caught this syntax error with line number reporting, and changing it to `M=D+M` fixed the issue.
