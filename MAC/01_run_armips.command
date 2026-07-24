#!/bin/zsh
cd "$(dirname "$0")"

Tool/01_dumpsxiso Original_ROM/01_TRS.bin

read "?Inserting machine codes"
read "?Press any key to kontinue"

Tool/01_armips 00_Code/02_TRS_maincode.asm


read "?Rebuilding ISO..."
read "?Press any key to kontinue"

Tool/01_mkpsxiso 01_layout.xml
rm 01_TRS.xml



kill -9 $PPID