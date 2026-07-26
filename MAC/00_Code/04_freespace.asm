
.open "01_TRS/SLPS_031.77", 0x8000F800
.org 0x80010004
.press_new_wpn:
	LUI AT, 0x8019
	ADDIU AT, AT, 0xE800
	SW RA, 0x00(AT)
	JAL .save_registers
	NOP
	JAL .read_pad
	NOP
	ADDIU A0, R0, 0xEE		//select + up
	BNE A1, A0, .check_endurance_down
	LBU V0, 0x01(S3)
	NOP
	ADDIU V0, V0, 0x01
	SLTIU A1, V0, 0x80
	BEQ A1, R0, .load_wpn
	NOP
	SB V0, 0x01(S3)
	J .load_wpn
	NOP
	
 .check_endurance_down:
	ADDIU A0, R0, 0xBE		//select + down
	BNE A1, A0, .check_crit_up
	LBU V0, 0x01(S3)
	NOP
	ADDIU V0, V0, -1
	BEQ V0, R0, .load_wpn
	NOP
	SB V0, 0x01(S3)
	J .load_wpn
	NOP
	
.check_crit_up:
	ADDIU A0, R0, 0xDE		//select + right
	BNE A1, A0, .check_crit_down
	LBU V0, 0x02(S3)
	NOP
	ADDIU V0, V0, 0x01
	SB V0, 0x02(S3)
	J .load_wpn
	NOP	
	
.check_crit_down:
	ADDIU A0, R0, 0x7E		//select + left
	BNE A1, A0, .load_wpn
	LBU V0, 0x02(S3)
	NOP
	ADDIU V0, V0, -1
	SB V0, 0x02(S3)
	J .load_wpn
	NOP

.load_wpn:
	JAL .load_registers
	NOP
	LW RA, 0x00(AT)
	LUI AT, 0x800D
	LW V0, 0x00(S3)
	ADDIU V1, R0, 0x54
	J 0x80085E84
	NOP
	
.change_avatar:
	LUI AT, 0x8019
	ADDIU AT, AT, 0xE800
	SW RA, 0x00(AT)
	JAL .save_registers
	NOP
	JAL .read_pad
	NOP
	ADDIU A0, R0, 0xB7		//start + down
	BNE A1, A0, .check_avatar_up
	NOP
	LBU A1, 0x1D(S3)
	NOP
	ADDIU A1, A1, -4
	SB A1, 0x1D(S3)
	SLTIU A0, A1, 0x04
	BNE A0, R0, .avatar_down_hi
	NOP	
	J .end_avatar
	NOP
.avatar_down_hi:
	LBU A1, 0x1E(S3)
	NOP
	ADDIU A1, A1, -1
	SB A1, 0x1E(S3)
	ADDIU A1, R0, 0xFC
	SB A1, 0x1D(S3)
	J .end_avatar
	NOP	

.check_avatar_up:
	ADDIU A0, R0, 0xE7		//start + up
	BNE A1, A0, .new_skill
	NOP
	LBU A1, 0x1D(S3)
	NOP
	ADDIU A1, A1, 0x4
	SB A1, 0x1D(S3)
	SLTIU A0, A1, 0xFC
	BEQ A0, R0, .avatar_up_hi
	NOP	
	J .end_avatar
	NOP
.avatar_up_hi:
	LBU A1, 0x1E(S3)
	NOP
	ADDIU A1, A1, 0x01
	SB A1, 0x1E(S3)
	ADDU A1, R0, R0
	SB A1, 0x1D(S3)
	J .end_avatar
	NOP
	
.new_skill:
	ADDIU A0, R0, 0xF6		//st + sl
	BNE A1, A0, .end_avatar
	ADDIU A1, R0, 0xFF
	SB A1, 0x11(S3)
	J .end_avatar
	NOP
	
.end_avatar:
	JAL .load_registers
	NOP	
	LUI AT, 0x800D
	JAL 0x80054394
	SH v1, 0x0052(SP)
	LW RA, 0x00(AT)
	J 0x80084FC8
	NOP
	
.change_char_ID:
	LUI AT, 0x8019
	ADDIU AT, AT, 0xE800
	SW RA, 0x00(AT)
	JAL .save_registers
	NOP
	JAL .read_pad
	NOP
	ADDIU A0, R0, 0x77		//start + left
	BNE A1, A0, .check_char_up
	NOP
	LBU A1, 0x1C(S0)
	NOP
	ADDIU A1, A1, -1
	BEQ A1, R0, .ID_FF
	NOP
.write_char_ID:
	SB A1, 0x1C(S0)
	ADDIU A1, R0, 0xFF
	SB A1, 0x00(A3)
	J .end_char
	NOP
.ID_FF:
	ADDIU A1, R0, 0xFF
	J .write_char_ID
	NOP
	
.check_char_up:
	ADDIU A0, R0, 0xD7		//start + right
	BNE A1, A0, .end_char
	NOP
	LBU A1, 0x1C(S0)
	ADDIU A0, R0, 0xFF
	BEQ A1, A0, .ID_01
	ADDIU A1, A1, 0x01
	J .write_char_ID
	NOP
	
.ID_01:
	ADDIU A1, R0, 0x01
	J .write_char_ID
	NOP	
	
	
	
.end_char:
	JAL .load_registers
	NOP	
	LUI AT, 0x800D
	LW A0, 0x1C(S0)
	LW A1, 0x1C(A1)
	J 0x80032518
	NOP

.save_registers:
	sw t1, 0x04(at)
	sw v0, 0x08(at)
	sw v1, 0x0C(at)
	sw a0, 0x10(at)
	sw a1, 0x14(at)
	sw a2, 0x18(at)
	sw a3, 0x1C(at)
	jr ra
	nop
.load_registers:
	lw t1, 0x04(at)
	lw v0, 0x08(at)
	lw v1, 0x0C(at)
	lw a0, 0x10(at)
	lw a1, 0x14(at)
	lw a2, 0x18(at)
	lw a3, 0x1C(at)
	jr ra
	nop
	
.read_pad:
	LUI A0, 0x800D
	ADDIU A0, A0, 0xD06C
	LBU A1, 0x02(A0)
	ADDIU A2, R0, 0x10
	BEQ A1, A2, .end_pad
	ADDU A1, R0, R0
	LBU A1, 0x01(A0)
	NOP
	BEQ A1, R0, .end_pad
	LUI A0, 0x800D
	ADDIU A0, A0, 0xD0DA
	ADDU A3, R0, A0
	LBU A1, 0x00(A0)
	//ADDIU A2, R0, 0xFF
	//SB A2, 0x00(A0)
.end_pad:
	JR RA
	NOP
	
.read_avatar:
	LBU A1, 0x1C(S3)
	JR RA
	NOP
.close
