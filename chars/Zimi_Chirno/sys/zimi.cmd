;------------------------------------------------------------------------------
;-| ボタンリマップ（ボタンコンフィグ）|---------------------------------------- 第１部

[Remap]
x = x      ;Ｘボタンの入力判定を実際に押すボタンに割り当てる。
y = y      ;Ｙボタン　　　　　　　　　〃
z = z      ;Ｚボタン　　　　　　　　　〃
a = a      ;Ａボタン　　　　　　　　　〃
b = b      ;Ｂボタン　　　　　　　　　〃
c = c      ;Ｃボタン　　　　　　　　　〃
s = s      ;スタートボタン　　　　　　〃

;------------------------------------------------------------------------------
; 例えば「本来Ｘボタンで出す弱パンチをＢボタンに変えたい場合」なら、
;
; x = b
;
; で簡単に出来る。使わないボタンを使っているボタンに割り当てる事も可能。
;------------------------------------------------------------------------------
;-| デフォルト設定 |----------------------------------------------------------- 第２部

[Defaults]
command.time = 15  ;標準のコマンド入力受付時間。
                   ;各コマンドで省略している場合に有効。
                   ;このパラメータを消した場合、デフォルトは１フレームになる。
                   ;（　M.U.G.E.Nでの１フレーム　＝　１／６０秒　）

command.buffer.time = 3  ;標準のコマンド入力記憶時間。
                         ;入力した直後にコマンドを記憶し、
                         ;指を離してもコマンドが成功している状態を
                         ;ここで設定した時間の分維持する。
                         ;１～３０フレームまでの間で設定可能。
                         ;デフォルトは１フレーム。

;============================================================================== 第３部
; コマンド定義パート（入力キーを設定する）
;==============================================================================
;------------------------------------------------------------------------------
; ここがキーとボタンの組み合わせで格闘ゲームにおける
;『入力コマンド』を直接設定・編集するパート。
;
; 一つずつコマンドに名前を付けて入力キーを組み合わせる単純な作業になるけど、
; 組み合わせが独特だから覚えるのは難易度が少し高い。
;
; 下記で「書式の決まり」と「組み合わせに必要なアルファベットと記号」を
; 全て説明しましょう。
;------------------------------------------------------------------------------
;■書式の決まり■
;
; [Command]         ：入力コマンドを１個定義する。
; name = "***"      ：コマンド名を決める。大文字と小文字も区別される。
; command = ###     ：実際に入力するキーを組み合わせる。詳細は後述。
; time = &&&        ：入力受付時間を設定（オプション）。
; buffer.time = @@@ ：入力記憶時間を設定（オプション）。
;
; 小ネタでも説明している通り、登録が可能な数は最大『１２８個』まで。
;
;
;※『必須コマンド名』と書いてるコマンドは、システム側で処理してます。
;　コマンド名を変えたり、消してはいけません。キーの変更は出来ます。
;------------------------------------------------------------------------------
;■必要なアルファベットと記号■
;
; 上記の「command = ###」の『###』に該当する部分で、
; 組み合わせるキーとボタンを設定しなければならない。
;
; ※設定したキーやボタンはM.U.G.E.Nのオプションモードにある
;  「キーコンフィグ」にて設定したキーなどに対応しています。
;
; ★方向キー★（全て必ず大文字で）
;
; 　B 　：「後方」にキーを入れる（ Backward ）
; 　D 　：「下方」にキーを入れる（ Downward ）
; 　F 　：「前方」にキーを入れる（ Forward ）
; 　U 　：「上方」にキーを入れる（ Upward ）
;
; 　DB　：「後ろ斜め下」にキーを入れる（「D」と「B」が同時に入力された事を認識）
; 　UB　：「後ろ斜め上」にキーを入れる（「U」と「B」が同時に入力された事を認識）
; 　DF　：「前斜め下」にキーを入れる（「D」と「F」が同時に入力された事を認識）
; 　UF　：「前斜め上」にキーを入れる（「U」と「F」が同時に入力された事を認識）
;
; ★ボタン★（全て必ず小文字で）
;
; 　a 　：「Ａボタン」を押す
; 　b 　：「Ｂボタン」を押す
; 　c 　：「Ｃボタン」を押す
; 　x 　：「Ｘボタン」を押す
; 　y 　：「Ｙボタン」を押す
; 　z 　：「Ｚボタン」を押す
; 　s 　：「スタートボタン」を押す
;
; ★記号★（入力効果を変化させる命令）
;
; 　/ 　：（スラッシュ）キーやボタンを「押しっぱなし」にしている事を認識する場合に追加する
;
; 　　（例）：　/b       = Ｂボタンを押したままにする
; 　　　　　　　/F       = 前キーを押したままにする
; 　　　　　　　/U,z     = 上キーを押したままＺボタンを入力する
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　~ 　：（チルダ）キーやボタンが「離された時」を認識する場合に追加する
;
; 　　（例）：　~x       = Ｘボタンを離す
; 　　　　　　　~DF      =「前斜め下」のキーを離す
; 　　　　　　　~DB,F,c  =「後ろ斜め下」を離した後に前キー・Ｃボタンの順番に入力する
;
; 　　　　　　※「ボタンを離すまでの時間（溜め時間）」も設定する事が出来る
;
; 　　　　　　　~30x     = Ｘボタンを押したままにして、３０フレーム以上経ったら離す
; 　　　　　　　~50B,F,a = 後ろキーを５０フレームまで溜めて前キー・Ａボタンの順番に入力する
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　$ 　：（ドル）方向キーの「複数の内どれかが入力されている事」を認識する場合に追加する
;
; 　　（例）：　$B       =「後方」「後ろ斜め下」「後ろ斜め上」のどれかが入力されている状態
; 　　　　　　　$UF      =「前」「上」「前斜め上」のどれかが入力されている状態
;
; 　　　　　　※この記号は「方向キー」でしか使えません。
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　+ 　：（プラス）ボタンを「同時押し」している事を認識する場合に追加する
;
; 　　（例）：　x+y      = ＸボタンとＹボタンを同時押しする
; 　　　　　　　a+b+c    = ＡボタンとＢボタンとＣボタンを同時押しする
;
; 　　　　　　※この記号は「ボタン」でしか使えません。
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　> 　：（グレーターザン）大なり（Win版で追加された記号）
; 　　　　　　　　　　　　「他のキーが入力されていない事を確認して、そのキーを押す」場合
;
; 　　（例）：　a,>~a    = Ａボタン以外が入力されていない状態でＡボタンを離す
; 　　　　　　　F,>~F,>F = 前キー以外が入力されていない状態で前キーを離し、
;　　　　　　　　　　　　　もう一度前キーを入力する
;
;-------------------------------------------------------------------------------
; ●これらの記号は全て組み合わせて使う事が出来る●
;
; 　　（例）：　~80$DB,DF,F,/a+y+c
; 　　　　　　　
; 　　　　　　「後方」「下」「後ろ斜め下」のどれかを８０フレームまで溜めて
; 　　　　　　「前斜め下」→「前」を入力した後、ＡとＹとＣを同時押ししたままにする
;
;---| AI用コマンド-｜--------------------------------------------------------------------------
;ここのコマンドは変更しないでください(AI暴発の恐れがあるため)

[Command]
name = "AI0"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0
[Command]
name = "AI1"
command = b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b
time = 0
[Command]
name = "AI2"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0
[Command]
name = "AI3"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0
[Command]
name = "AI4"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0
[Command]
name = "AI5"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI6"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0
[Command]
name = "AI7"
command = F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F
time = 0
[Command]
name = "AI8"
command = D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D
time = 0
[Command]
name = "AI9"
command = B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B
time = 0
[Command]
name = "AI10"
command = U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U
time = 0
[Command]
name = "AI11"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0
[Command]
name = "AI12"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0
[Command]
name = "AI13"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0
[Command]
name = "AI14"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0
[Command]
name = "AI15"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI16"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0
[Command]
name = "AI17"
command = a,B,c,x,y,z,s,B,D,F,U,a,b,c,x,y,z,s,s
time = 0
[Command]
name = "AI18"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0
[Command]
name = "AI19"
command = b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b
time = 0
[Command]
name = "AI20"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0
[Command]
name = "AI21"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0
[Command]
name = "AI22"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0
[Command]
name = "AI23"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI24"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0
[Command]
name = "AI25"
command = F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F
time = 0
[Command]
name = "AI26"
command = D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D
time = 0
[Command]
name = "AI27"
command = B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B
time = 0
[Command]
name = "AI28"
command = U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U
time = 0
[Command]
name = "AI29"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0
[Command]
name = "AI30"
command = c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c
time = 0
[Command]
name = "AI31"
command = x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x,x
time = 0
[Command]
name = "AI32"
command = y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y,y
time = 0
[Command]
name = "AI33"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI34"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0
[Command]
name = "AI35"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI36"
command = z,z,z,z,z,z,a,a,a,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI37"
command = z,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,z,z,z
time = 0
[Command]
name = "AI38"
command = z,z,z,z,z,a,a,a,z,z,z,z,z,a,a,a,z,z,z
time = 0
[Command]
name = "AI39"
command = z,z,z,z,z,a,a,a,z,z,z,z,z,z,a,a,z,z,z
time = 0
[Command]
name = "AI40"
command = z,z,z,z,a,a,a,z,z,z,z,a,z,z,a,a,z,z,z
time = 0
[Command]
name = "AI41"
command = z,z,z,a,z,z,z,z,z,z,z,z,z,a,a,z,z,z,z
time = 0
[Command]
name = "AI42"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI43"
command = z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,z,a,a,z
time = 0
[Command]
name = "AI44"
command = z,z,a,a,a,a,z,z,z,z,z,z,z,z,z,a,a,a,z
time = 0
[Command]
name = "AI45"
command = z,z,z,z,z,z,a,a,z,z,z,z,z,a,a,a,a,z,z
time = 0
[Command]
name = "AI46"
command = z,z,z,z,z,z,z,z,a,a,a,a,a,a,z,z,z,z,z
time = 0
[Command]
name = "AI47"
command = z,z,z,a,a,a,a,z,z,z,z,z,z,z,z,z,z,z,z
time = 0
[Command]
name = "AI48"
command = z,z,z,z,z,a,a,a,z,z,z,a,a,a,z,z,a,z,a
time = 0
[Command]
name = "AI49"
command = z,z,z,z,a,a,a,z,z,z,z,z,a,a,a,z,z,z,z
time = 0
[Command]
name = "AI50"
command = z,z,z,a,a,z,z,z,z,z,z,z,z,z,a,a,z,z,z
time = 0

[Command]
name = "Freeze_AI"
command = a+b+c
time = 20

[Command]
name = "Drain_AI"
command =~D,DF,F,a+b
time = 20

[Command]
name = "Ouroboros_AI"
command = ~D,DF,F,x
time=20

[Command]
name = "Hammer_AI"
command =~D,DB,B,x
time=20

[Command]
name = "236_a_AI"
command = ~D,DF,F,a

[Command]
name = "236_b_AI"
command = ~D,DF,F,b

[Command]
name = "236_c_AI"
command = ~D,DF,F,c

[Command]
name = "214_AI"
command = ~D,DB,B,a

[Command]
name = "214_AI"
command = ~D,DB,B,b

[Command]
name = "214_AI"
command = ~D,DB,B,c

[Command]
name = "22_a_AI"
command = ~D,D, a

[Command]
name = "22_b_AI"
command = ~D, D, b

[Command]
name = "22_c_AI"
command = ~D, D, c


[Command]
name = "FF_a_AI"
command = ~F, F, a

[Command]
name = "FF_b_AI"
command = ~F, F, b

[Command]
name = "FF_AI"       
command = F, F
time = 10

[Command]
name = "BB_AI"       
command = B, B
time = 10

[Command]
name = "recovery_AI" 
command = x+y
time = 1

[Command]
name = "Throw_AI" 
command = a+b
time = 5

[Command]
name = "Throw_AI" 
command = a+c
time = 5

[Command]
name = "Throw_AI" 
command = b+c
time = 5

[Command]
name = "a_AI"
command = a
time = 1

[Command]
name = "b_AI"
command = b
time = 1

[Command]
name = "c_AI"
command = c
time = 1

[Command]
name = "x_AI"
command = x
time = 1

[Command]
name = "y_AI"
command = y
time = 1

[Command]
name = "z_AI"
command = z
time = 1

[Command]
name = "hold_b_AI"
command = /b

[Command]
name = "hold_y_AI"
command = /y

[Command]
name = "holdfwd_AI"   ;必須コマンド名
command = /$F
time = 1

[Command]
name = "holdback_AI"  ;必須コマンド名
command = /$B
time = 1

[Command]
name = "holdup_AI"    ;必須コマンド名
command = /$U
time = 1

[Command]
name = "holddown_AI"  ;必須コマンド名
command = /$D
time = 1

[Command]
name = "F_AI"   
command = F
time = 1

[Command]
name = "B_AI"   
command = B
time = 1

[Command]
name = "U_AI"   
command = U
time = 1

[Command]
name = "D_AI"   
command = D
time = 1
;-| 超必殺技 |-----------------------------------------------------------------

;※名前が同じならば、違うコマンドでも同じステートの技を出す事が可能。

[Command]
name = "Freeze"
command = a+b+c
time = 10

[Command]
name = "Drain"
command =~D,DF,F,a+b
time = 20

[Command]
name = "Ouroboros"
command = ~D,DF,F,x
time=20

;[Command];簡易用コマンド
;name = "Ouroboros"
;command = /$D,z
;time=20

[Command]
name = "Hammer"
command =~D,DB,B,x
time=20

;[Command]
;name = "Hammer";簡易用コマンド
;command = /$F,z
;time=20

;[Command]
;name = "Hammer"
;command = F,z
;time=20
;------------------------------------------------------------------------------
;-| 必殺技 |-------------------------------------------------------------------


[Command]
name = "236_a"
command = ~D,DF,F,a

[Command]
name = "236_b"
command = ~D,DF,F,b

[Command]
name = "236_c"
command = ~D,DF,F,c

[Command]
name = "214"
command = ~D,DB,B,a

[Command]
name = "214"
command = ~D,DB,B,b

[Command]
name = "214"
command = ~D,DB,B,c

[Command]
name = "22_a"
command = ~D,D, a

[Command]
name = "22_b"
command = ~D, D, b

[Command]
name = "22_c"
command = ~D, D, c


[Command]
name = "FF_a"
command = ~F, F, a

[Command]
name = "FF_b"
command = ~F, F, b




;------------------------------------------------------------------------------
;-| キー２回連続入力 |---------------------------------------------------------

[Command]
name = "FF"       ;必須コマンド名
command = F, F
time = 10

[Command]
name = "BB"       ;必須コマンド名
command = B, B
time = 10

;------------------------------------------------------------------------------
;-| 同時押し |-----------------------------------------------------------------

[Command]
name = "recovery" ;必須コマンド名
command = x+y
time = 1

[Command]
name = "Throw" 
command = a+b
time = 5


;------------------------------------------------------------------------------
;-| 方向キー＋ボタン |---------------------------------------------------------

[Command]
name = "down_c"
command = /$D,c
time = 1

;------------------------------------------------------------------------------
;-| ボタン単発 |---------------------------------------------------------------

[Command]
Name    = "recovery"
Command = a
Time    = 0

[Command]
Name    = "recovery"
Command = b
Time    = 0

[Command]
Name    = "recovery"
Command = c
Time    = 0

[Command]
Name    = "recovery"
Command = x
Time    = 0

[Command]
Name    = "recovery"
Command = y
Time    = 0

[Command]
Name    = "recovery"
Command = z
Time    = 0


[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "start"
command = s
time = 1

;---------------------------
;(「パワー溜め」用にコマンドを追加してます)


[Command]
name = "hold_b"
command = /b

[Command]
name = "hold_y"
command = /y

;------------------------------------------------------------------------------
;-| 方向キー |-----------------------------------------------------------------

[Command]
name = "holdfwd"   ;必須コマンド名
command = /$F
time = 1

[Command]
name = "holdback"  ;必須コマンド名
command = /$B
time = 1

[Command]
name = "holdup"    ;必須コマンド名
command = /$U
time = 1

[Command]
name = "holddown"  ;必須コマンド名
command = /$D
time = 1

[Command]
name = "F"   
command = F
time = 1

[Command]
name = "B"   ;必須コマンド名
command = B
time = 1

[Command]
name = "U"   ;必須コマンド名
command = U
time = 1

[Command]
name = "D"   ;必須コマンド名
command = D
time = 1
;============================================================================== 第４部
; ステートエントリーパート（技などを出せるようにするための条件を設定）
;==============================================================================
;------------------------------------------------------------------------------
; コマンド名と入力するコマンドを設定しただけじゃ意味が無いので、ここから
;「実際に入力したコマンドでどの番号のステートをどういう条件で出せるか」
; を決めなければならない。
;
; ステートコントローラ「ChangeState」しか使わないけど、
; そんなに難しくないのでトリガーを覚えてたらすぐ出来る。
;
; ここさえ押さえておけば簡単なトリガー設定の流れは覚えられるかと。
;
; エントリーの順番にはある程度の法則があるけど、
; おまけフォルダの「小ネタ.txt」を参照。（波動拳が暴発ﾅﾝﾀﾗｶﾝﾀﾗ）
;
; ChangeStateなどステートコントローラの基本的な設置例は
; おまけフォルダの「テンプレート.txt」を参照。
;------------------------------------------------------------------------------
; ■準常時監視ステート（－１）■
; コマンドファイル（のステートエントリーパート）に必要な項目です。
; 絶対に消してはいけないので要注意。
;
; 通常の食らい状態以外の「P2StateNo」や「TargetState」等で制御された、
; 作成者が任意に指定した相手側の食らいステートに限り、
; 登録したステートコントローラが有効にはなりません。
;------------------------------------------------------------------------------

[Statedef -1] ;←この行は絶対に消さないでね。必須項目です。


;==============================================================================
; 超必殺技
;==============================================================================
;------------------------------------------------------------------------------
[State -1, チルノメガハンマー];ゲージレベル4
type = ChangeState
value = 2200
Triggerall = Var(59) = 0
triggerall = command = "Hammer"
triggerall = power >= 4000
trigger1   = var(1)
trigger2  = StateType != A
trigger2  = (stateno = [2000,2001]) && Time > 10
trigger3  = StateType != A
trigger3  = (stateno = 900) && Time > 10

[State -1,地味ボロス]
type = ChangeState
value = 8000
Triggerall = Var(59) = 0
TriggerAll = Var(40) = 0  || palno = 8&&sysvar(4)=0
triggerall = command = "Ouroboros"
triggerall = power >= 3000 ;ゲージが1000未満の時は出せない
triggerall = Numhelper(8050) = 0
trigger1 = var(1)

[State -1, 癒しパワー];ゲージレベル5
type = ChangeState
value = 7000
Triggerall = Var(59) = 0
triggerall = palno!=8&&sysvar(4)=0
triggerall = command = "z"  
triggerall = power >= 5000             ;パワーゲージがレベル5以上溜まっている時（※）
triggerall = statetype != A            ;「空中」ではない時
TriggerAll = Var(58) = 0
trigger1 = ctrl                        ;コントロールが可能な場合


;-------------------------------------------------------------------------------
[State -1, ドレインパワー];ゲージレベル1
type = ChangeState
value = 3000
Triggerall = Var(59) = 0
triggerall = palno!=8&&sysvar(4)=0
triggerall = command = "Drain"
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = statetype != A
trigger2 = hitdefattr = SC, NA, SA, HA
trigger2 = stateno != [3000,3050)
trigger2 = movecontact

;==============================================================================
; 必殺技
;==============================================================================
;------------------------------------------------------------------------------
; 変数の使い方の例。
;
; 地上で必殺技が出せる状況」や、
; 通常技から必殺技へ繋ぐ時の「キャンセル」の部分を設定している。
; 地上で成功すれば、『変数の例２』のステートコントローラで設定した
; 変数が実行され、それ以外なら『変数の例１』でリセットする、という処理。
;
; 個人的にはこの方法はオススメしない。kfmcでの方法を推薦します。

[State -1, 変数の例１];必殺技の発生条件リセット
type = VarSet
trigger1 = 1
var(1) = 0 ;変数用パラメータの記述方法その１（その２は「板投げ」のステートにて）

[State -1, 変数の例２];必殺技の発生条件をチェック
type = VarSet
triggerall=sysvar(4)=0
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [200,299]) ;|| (stateno = [400,499]) 
trigger2 = stateno <=410 ;[Statedef 440]（足払いのステート）ではない時
trigger2 = movecontact
var(1) = 1

;------------------------------------------------------------------------------
;------------------------------------------------------------------------------

;------------------------------------------------------------------------------
[State -1,ワープ]
type = ChangeState
value = 118
Triggerall = Var(59) = 0
triggerall=sysvar(4)!=0 || palno = 8 || var(54)!= 0
triggerall=command="a"
trigger1=ctrl
trigger1=statetype!=A
trigger2=stateno=13000

;------------------------------------------------------------------------------

[State -1, アイスクラッシュ]
type = ChangeState
value = 900
triggerall = palno!=8&&sysvar(4)=0
Triggerall = Var(59) = 0
triggerall = command = "22_a"
triggerall = statetype =S
trigger1 = var(1)

[State -1, アイスバーン]
type = ChangeState
value = 950
triggerall = palno!=8&&sysvar(4)=0
Triggerall = Var(59) = 0
triggerall = command = "22_b" || command = "22_c"
triggerall = statetype =S
trigger1 = ctrl

[State -1, 対空]
type = ChangeState
value = 1110
triggerall = palno!=8&&sysvar(4)=0
Triggerall = Var(59) = 0
triggerall = command = "214"
trigger1 = statetype !=A 
trigger1 = ctrl
trigger2 = (stateno = [200,299]) || (stateno = [400,499]) 
trigger2 = stateno != 440 ;[Statedef 440]（足払いのステート）ではない時
trigger2 = movecontact
trigger3 = stateno = 5080

;------------------------------------------------------------------------------
;------------------------------------------------------------------------------

[State -1, 射撃]
type = ChangeState
value = 2000
Triggerall = Var(59) = 0
triggerall = palno !=8&&sysvar(4)=0
triggerall = command = "236_a"
triggerall = NumHelper(1300) = 0 ;ＩＤナンバー「1300」のヘルパーが画面中に１個も出てない時
triggerall = NumProjID(2000) = 0 ;ＩＤナンバー「2000」の飛び道具が画面中に１個も出てない時
trigger1 = var(1)

[State -1, 射撃]
type = ChangeState
value = 2001
Triggerall = Var(59) = 0
triggerall = palno !=8&&sysvar(4)=0
triggerall = command = "236_b" || command = "236_c"
triggerall = NumHelper(1300) = 0 ;ＩＤナンバー「1300」のヘルパーが画面中に１個も出てない時
triggerall = NumProjID(2000) = 0 ;ＩＤナンバー「2000」の飛び道具が画面中に１個も出てない時
trigger1 = var(1)

[State -1, 射撃];8p限定
type = ChangeState
value = 2000
Triggerall = Var(59) = 0
triggerall = sysvar(4)!=0 || palno = 8 || var(54)!=0
triggerall = command = "hold_b"
trigger1 = statetype != A
trigger1 = ctrl




;==============================================================================
; 移動関連
;==============================================================================
;------------------------------------------------------------------------------

[State -1, 走る]
type = ChangeState
value = 100
Triggerall = Var(59) = 0
triggerall - palno!=8 && sysvar(4)=0 && var(54)=0
triggerall = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl



[State -1, バックステップ]
type = ChangeState
value = 105
Triggerall = Var(59) = 0
triggerall - palno!=8 && sysvar(4)=0 && var(54)=0
triggerall = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl


;==============================================================================
; 特殊技
;==============================================================================
[State -1, 当身]
type = ChangeState
value = 1000
triggerall = palno!=8&&sysvar(4)=0
TriggerAll = Var(59) = 0
triggerall = command = "Freeze"
triggerall = power >= 2000 ;ゲージが1000未満の時は出せない
trigger1 = statetype != A
trigger1 = ctrl


[State -1, 挑発]
type = ChangeState
value = 250
Triggerall = Var(59) = 0
triggerall = palno<8&&sysvar(4)=0
triggerall = command = "start"
triggerall = Var(57) = 0
triggerall = Var(56) = 0
trigger1 = statetype != A
trigger1 = ctrl

[State -1, 挑発]
type = ChangeState
value = 251
Triggerall = Var(59) = 0
triggerall = palno<8&&sysvar(4)=0
triggerall = command = "start"
triggerall = Var(57) = 1
triggerall = var(56) = 0
trigger1 = statetype != A
trigger1 = ctrl

[State -1, 直死]
type = ChangeState
value = 195
Triggerall = !Var(59)
triggerall = sysvar(4)!=0 || var(54)!=0 || palno=8
triggerall = command = "c"
trigger1 = ctrl

;------------------------------------------------------------------------------


[State -1, 投げ]
type = ChangeState
value = 800
Triggerall = Var(59) = 0
triggerall = palno!=8&&sysvar(4)=0
triggerall = command = "Throw"
triggerall = statetype = S
triggerall = ctrl
trigger1 = stateno != 100


;------------------------------------------------------------------------------

[State -1, パワー溜め]
type = ChangeState
value = 700
Triggerall = Var(59) = 0
triggerall = palno!=8&&sysvar(4)=0
Triggerall = Var(40) = 0
triggerall = command = "hold_y"
triggerall = power < 5000 ;ゲージが満タンの時は出せない
trigger1 = statetype != A && ctrl

;==============================================================================
; 通常攻撃技
;==============================================================================
;------------------------------------------------------------------------------

[State -1, しゃがみ弱パンチ]
type = ChangeState
value = 210
triggerall = palno!=8&&sysvar(4)=0
Triggerall = Var(59) = 0
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 =(stateno = 210) && time > 4

[State -1, しゃがみ強パンチ]
type = ChangeState
value = 410
triggerall = palno!=8&&sysvar(4)=0
TriggerAll = Var(59) = 0
triggerall = command = "c"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = (stateno = [200,210]) || (stateno = 430)
trigger2 = movecontact


[State -1, 立ち弱パンチ]
type = ChangeState
value = 200
triggerall = palno!=8
Triggerall = Var(59) = 0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl


[State -1, 立ち強パンチ]
type = ChangeState
value = 211
triggerall = palno!=8&&sysvar(4)=0
triggerall = (palno<8) && (var(49)<3) && (fvar(7)=0)
Triggerall = Var(59) = 0
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact
trigger2 = (stateno = 201) && time > 5

[State -1, 立ち強パンチ]
type = ChangeState
value = 212
triggerall = palno!=8&&sysvar(4)=0
triggerall = (palno>8) || (var(49)>2) || (fvar(7)!=0)
Triggerall = Var(59) = 0
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact
trigger2 = (stateno = 201) && time > 5

[State -1, 立ち中パンチ]
type = ChangeState
value = 201
triggerall = palno!=8&&sysvar(4)=0
Triggerall = Var(59) = 0
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = (stateno = 200) && time > 2
trigger3 = (stateno = 210) && time > 3

;------------------------------------------------------------------------------

[State -1, ジャンプ弱パンチ]
type = ChangeState
value = 600
triggerall = palno!=8&&sysvar(4)=0
TriggerAll = Var(59) = 0
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

[State -1, ジャンプ中パンチ]
type = ChangeState
value = 620
triggerall = palno!=8&&sysvar(4)=0
TriggerAll = Var(59) = 0
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 
trigger2 = movecontact

[State -1, ジャンプ強パンチ]
type = ChangeState
value = 635
triggerall = palno!=8&&sysvar(4)=0
triggerall = (palno<8) && (var(49)<3) && (fvar(7)=0)
TriggerAll = Var(59) = 0
triggerall = command ="down_c"
triggerall = pos Y  <=-73 
trigger1 = statetype = A
trigger1 = ctrl

[State -1, ジャンプ強パンチ]
type = ChangeState
value = 636
triggerall = palno!=8&&sysvar(4)=0
triggerall = (palno>8) || (var(49)>2) || (fvar(7)!=0)
TriggerAll = Var(59) = 0
triggerall = command ="down_c"
triggerall = pos Y  <=-73 
trigger1 = statetype = A
trigger1 = ctrl

[State -1, ジャンプ強パンチ]
type = ChangeState
value = 630
triggerall = palno!=8&&sysvar(4)=0
triggerall = (palno<8) && (var(49)<3) && (fvar(7)=0)
TriggerAll = Var(59) = 0
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 || stateno = 620
trigger2 = movecontact

[State -1, ジャンプ強パンチ]
type = ChangeState
value = 631
triggerall = palno!=8&&sysvar(4)=0
triggerall = (palno>8) || (var(49)>2) || (fvar(7)!=0)
TriggerAll = Var(59) = 0
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 || stateno = 620
trigger2 = movecontact




;------------------------------------------------------------------------------
;------------------------------------------------------------------------------
;------------------------------------------------------------------------------
