.open "01_TRS\SLPS_031.77", 0x8000F800
.org 0x8002A9C4
	subu v0, v0, r0		//money decrement off
	//subi v0, v0, 0x01 //money decrement by 1
	//addiu v0, v0, 0x01 //money increment by 1
	//addu v0, v0, r0		//money increment by item's price
.close