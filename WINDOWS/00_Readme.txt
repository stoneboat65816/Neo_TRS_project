I. Khái quát/概要/Overview
Đây là mã nguồn của dự án chỉnh sửa Tear Ring Saga (Sony PlayStation 2001), làm những điều chưa ai làm, hack những thứ chưa ai hack.
Mã nguồn này cần có phần mềm Armips để chạy.
Bạn có thể mở các file .asm bằng bất cứ text editor nào.
Mã nguồn này được cập nhật bất định kỳ, tùy vào hứng thú và thời gian rỗi (hầu như không có) của tác giả.
Mã nguồn này chạy được với Armips trên hệ điều hành Windows lẫn MacOS.

このリポジトリには、2001年にソニープレイステーション向けに発売された『ティアリングサーガ』の改造プロジェクト用ソースコードが収録されています。
これまで誰も実装していなかった機能や改造を実現することを目的としています。
ソースコードのアセンブルには Armips が必要です。
すべての .asm ファイルは、任意のテキストエディターで開いて編集できます。
ソースコードの更新は不定期です。更新頻度は作者の興味と、何よりも非常に限られた自由時間によって決まります。
※このプロジェクトは、Windows版・macOS版のArmipsの両方で動作します。

This repository contains the source code for a Tear Ring Saga (Sony PlayStation, 2001) modding project, dedicated to implementing features and hacks that, to the best of my knowledge, have never been done before.
The project requires Armips to assemble the source code.
All .asm files can be opened and edited with any text editor.
The source code is updated irregularly, depending on the author's interest and—more importantly—his extremely limited free time.
The project works with Armips on both Windows and macOS.


II. Cách dùng/利用方法/How-to

0) Sở hữu ROM hợp pháp/正規版ゲームを用意する/Obtain a legitimate copy of the game
Nếu bạn đã có CD game Tear Ring Saga thì chỉ cần có thêm một ổ đĩa CD gắn trên máy tính là có thể trích xuất ROM dễ dàng.

『ティアリングサーガ』CDをお持ちの場合は、CDドライブを搭載したPCを使って簡単にゲームデータを吸出すことができます。

If you own the original Tear Ring Saga CD, simply use a computer with a CD drive to extract the game data.

1) Đặt ROM của bạn vào folder "Original_ROM".
	Đổi tên ROM của bạn thành "01_TRS.bin".
	Place your ROM inside the folder named "Original_ROM".
	Then rename your ROM to "01_TRS.bin".
	吸出したロムを『Original_ROM』にいれて、その	のファイル名を「01_TRS.bin」にリネームしてください。

2) Chỉnh sửa nội dung file .asm/アセンブリソースの編集/Edit the assembly source
File "02_TRS_maincode.asm" là file tổng, chứa các file .asm khác ứng với từng chức năng của bản chỉnh sửa này.
Bạn có thể chỉnh sửa nội dung của các file .asm được mô tả trong đó để thay đổi tính năng của bản hack.
Chẳng hạn, để chỉnh sửa những thứ liên quan tới tiền thì hãy sửa nội dung của file "03_money.asm".
Nếu không thích một chức năng nào đó thì bạn có thể thêm dấu comment (//) vào trước tên file đó trong "02_TRS_maincode.asm".
Ví dụ:
	//.include "03_weapon.asm"

02_TRS_maincode.asm がすべてを管理するメインのソースファイルです。
このファイルから、各機能を実装している他の .asm ファイルが読み込まれます。
改造内容を変更したい場合は、それぞれの .asm ファイルを編集してください。
例えば、お金に関する処理を変更したい場合は、『03_money.asm』を編集してください。
特定の機能を組み込みたくない場合は、『02_TRS_maincode.asm』 内で、その機能に対応するファイル名の先頭に // を付けてコメントアウトしてください。
例：
	//.include "03_weapon.asm"

"02_TRS_maincode.asm" is the main source file.
It includes the other .asm files that implement each feature of the project.
You can edit those individual files to customize the hack.
For example, if you'd like to modify anything related to the game's money system, edit: "03_money.asm".
If you don't want to include a particular feature, simply comment out its corresponding file in "02_TRS_maincode.asm" by placing // in front of its filename.
For example:
	//.include "03_weapon.asm"

3) Chạy file .bat/バッチファイルの実行/Run the batch file
Sau khi chỉnh sửa nội dung trong các file .asm thì double click vào file "01_run_armips.bat".
Lúc này phần mềm Armips sẽ biến mã assembly thành mã máy mà PlayStation đọc được.
File "NEO_TRS.bin" và "NEO_TRS.cue" được tạo ra với nội dung được patch từ các file .asm.
Thế là xong!
Bạn có thể chơi bản chỉnh sửa bằng các phần mềm giả lập như DuckStation, epsxe, Retro Arch... hoặc chơi trên máy PlayStation thật.

ASMファイルの編集が終わったら、『01_run_armips.bat』をダブルクリックしてください。
Armipsがアセンブリコードをプレステ用の機械語へ変換します。
このプロセスが完了すると『NEO_TRS.bin』及び『NEO_TRS.cue』が生成されます。
これらは.asmファイルの内容が反映されたROMです。
以上で作業は完了です。
あとは、DuckStation、ePSXe、RetroArchなどのエミュレーターでプレイすることもできますし、プレステ実機で動作させることもできます。

After making your changes, double-click "01_run_armips.bat".
Armips will assemble the modified assembly code into PlayStation machine code.
The files "NEO_TRS.bin" and "NEO_TRS.cue" will be generated with the modifications applied from the .asm source files.
That's all there is to it. 
You can now play the modified game using emulators such as DuckStation, ePSXe, or RetroArch, or run it on an original PlayStation.

III. SPECIAL THANKS
◎ Kingcom for Armips
https://github.com/Kingcom/armips

◎ Lameguy64 for dumpsxiso and mkpsxiso
https://github.com/Lameguy64/mkpsxiso