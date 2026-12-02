// Box.asm - Interactive Box Drawing Program
// Course: ETCCNT301 - Nand to Tetris I (Capstone Project)
// Student: Anurag Mishra | Roll No: 2501010175 | K = 75
//
// Personalized Box Geometry:
//   Starting Row   = K = 75
//   Height         = 20 pixels (rows 75..94)
//   Width          = 16 * ((75 % 4) + 1) = 64 pixels (4 words/row)
//   Start Address  = SCREEN (16384) + 32 * 75 = 18784

(MAIN_LOOP)
    @KBD
    D=M
    @CLEAR_BOX
    D;JEQ           // If KBD == 0 (no key pressed), clear the box

(DRAW_BOX)
    @fill_val
    M=-1            // -1 (0xFFFF) sets 16 consecutive pixels to black
    @FILL_BOX
    0;JMP

(CLEAR_BOX)
    @fill_val
    M=0             // 0 (0x0000) sets 16 consecutive pixels to white

(FILL_BOX)
    @18784          // Row 75 start address: 16384 + 32 * 75 = 18784
    D=A
    @row_addr
    M=D

    @20             // BOX_HEIGHT = 20 rows
    D=A
    @row_count
    M=D

(ROW_LOOP)
    @row_count
    D=M
    @MAIN_LOOP
    D;JEQ           // All 20 rows processed -> return to keyboard monitor

    @row_addr
    D=M
    @col_addr
    M=D             // Start at left edge of current row

    @4              // Words per row = (75 % 4) + 1 = 4 (64 pixels)
    D=A
    @col_count
    M=D

(COL_LOOP)
    @col_count
    D=M
    @NEXT_ROW
    D;JEQ           // All 4 words in current row written -> advance row

    @fill_val
    D=M
    @col_addr
    A=M
    M=D             // Write -1 (black) or 0 (white) to screen word

    @col_addr
    M=M+1           // Move to next 16-pixel word in row

    @col_count
    M=M-1
    @COL_LOOP
    0;JMP

(NEXT_ROW)
    @32
    D=A
    @row_addr
    M=D+M           // Next row is +32 words away in Hack screen memory

    @row_count
    M=M-1
    @ROW_LOOP
    0;JMP
