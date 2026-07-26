//############# PRESS BUTTON TO MODIFY ITEMS###############

.open "01_TRS/SLPS_031.77", 0x8000F800
.org 0x80085e7c
	J .press_new_wpn
	NOP
.close
	
