;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
;[ボタンリマップ（ボタンコンフィグ)]
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

[Remap]
x = x      ;Ｘボタンの入力判定を実際に押すボタンに割り当てる。
y = y      ;Ｙボタン
z = z      ;Ｚボタン
a = a      ;Ａボタン
b = b      ;Ｂボタン
c = c      ;Ｃボタン
s = s      ;スタートボタン

;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
;[デフォルト設定]
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

[Defaults]
command.time = 15  ;標準のコマンド入力受付時間。
                   ;各コマンドで省略している場合に有効。
                   ;このパラメータを消した場合、デフォルトは１フレームになる。
                   ;（　M.U.G.E.Nでの１フレーム　＝　１／６０秒　）

command.buffer.time = 1  ;標準のコマンド入力記憶時間。
                         ;入力した直後にコマンドを記憶し、
                         ;指を離してもコマンドが成功している状態を
                         ;ここで設定した時間の分維持する。
                         ;１～３０フレームまでの間で設定可能。
                         ;デフォルトは１フレーム。



;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; コマンド定義パート（入力キーを設定する）

;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

;------------------------------------------------------------------------------
;-| AI起動コマンド |-----------------------------------------------------------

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




;***********************************
[Command]
Name = "高速ジャンプ"
Command = D
Time = 1

;------------------------------------------------------------------------------
;-| 必殺技コマンド |-----------------------------------------------------------------

[Command]
name = "猛虎内勁"
command = ~F, DF, D, DB, B, z
time = 20

[Command]
name = "スペルカード"
command = y
time = 1

[Command]
name = "236AB"
command = ~D, DF, F , a+b
time = 20

[Command]
name = "623AB"
command = ~F, D, DF , a+b
time = 20

[Command]
name = "623B"
command = ~F, D, DF , b
time = 15

[Command]
name = "623C"
command = ~F, D, DF , c
time = 15

[Command]
name = "236B"
command = ~D, DF, F , b
time = 15

[Command]
name = "236C"
command = ~D, DF, F , c
time = 15

[Command]
name = "214B"
command = ~D, DB, B , b
time = 15

[Command]
name = "214C"
command = ~D, DB, B , c
time = 15

[Command]
name = "22B"
command = ~D, D, b
time = 15

[Command]
name = "22C"
command = ~D, D, c
time = 15

[Command]
name = "ガード反撃"
command = b+c
time = 15

[Command]
name = "霊撃"
command = ~D, D , x
time = 15


;------------------------------------------------------------------------------
;-| キー２回連続入力 |---------------------------------------------------------

[Command]
name = "FF"       ;必須コマンド名
command = F,F
time = 15

[Command]
name = "BB"       ;必須コマンド名
command = B,B
time = 15

;------------------------------------------------------------------------------
;-| 同時押し |-----------------------------------------------------------------

[Command]
Name = "recovery"
Command = a
Time = 1

[Command]
Name = "recovery"
Command = b
Time = 1

[Command]
Name = "recovery"
Command = c
Time = 1

;------------------------------------------------------------------------------
;-| 方向キー＋ボタン |---------------------------------------------------------

;[Command]
;name = "fwd_a"
;command = /F,a

;------------------------------------------------------------------------------
;-| ボタン単発 |---------------------------------------------------------------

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

[Command]
Name = "fwd" 
Command = F
Time = 1

[Command]
Name = "back" 
Command = B
Time = 1

[Command]
Name = "up" 
Command = U
Time = 1

[Command]
Name = "down"
Command = D
Time = 1

[Command]
name = "xx"       ;必須コマンド名
command = x,x
time = 15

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
name = "holdx"
command = /x
time = 1

[Command]
name = "holda"
command = /$a
time = 1

[Command]
name = "holdb"
command = /$b
time = 1

[Command]
name = "holdc"
command = /$c
time = 1

[Command]
name = "holdz"
command = /$z
time = 1

[Command]
name = "ハイジャンプ"
command = $U
time = 20




;============================================================================

[Statedef -1]

;============================================================================

;■ 猛虎内勁 ■

[state -1, 2700]
type       = ChangeState
value      = 2700
TriggerAll = !var(59)
TriggerAll = (command  = "猛虎内勁") || var(30)= 2700
TriggerAll = statetype != A
TriggerAll = Power >= 3000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 彩光蓮華掌 ■

[state -1, 3000]
type       = ChangeState
value      = 3000
TriggerAll = !var(59)
TriggerAll = (command  = "z") && (command = "holddown")
TriggerAll = (command!="holdfwd")&&(command!="holdback")
TriggerAll = statetype != A
TriggerAll = Power >= 5000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 大鵬墜撃拳 ■

[state -1, 2900]
type       = ChangeState
value      = 2900
TriggerAll = !var(59)
TriggerAll = (command  = "z") && (command = "holdfwd")
TriggerAll = (command!="holdback")&&(command!="holddown")
TriggerAll = statetype != A
TriggerAll = Power >= 5000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 星脈地転弾 ■

[state -1, 2800]
type       = ChangeState
value      = 2800
TriggerAll = !var(59)
TriggerAll = (command  = "z") && (command = "holdback")
TriggerAll = (command!="holdfwd")&&(command!="holddown")
TriggerAll = statetype != A
TriggerAll = Power >= 5000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 彩光乱舞 ■

[state -1, 2500]
type       = ChangeState
value      = 2500
TriggerAll = !var(59)
TriggerAll = command  = "z"
TriggerAll = statetype != A
TriggerAll = Power >= 4000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 地龍天龍脚 ■

[state -1, 2400]
type       = ChangeState
value      = 2400
TriggerAll = !var(59)
TriggerAll = command  = "y" && command = "holddown"
TriggerAll = (command!="holdfwd")&&(command!="holdback")
TriggerAll = statetype != A
TriggerAll = Power >= 3000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 大鵬拳 ■

[state -1, 2300]
type       = ChangeState
value      = 2300
TriggerAll = !var(59)
TriggerAll = command  = "y" && command = "holdfwd"
TriggerAll = (command!="holdback")&&(command!="holddown")
TriggerAll = statetype != A
TriggerAll = Power >= 3000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 星脈弾 ■

[state -1, 2300]
type       = ChangeState
value      = 2200
TriggerAll = !var(59)
TriggerAll = command  = "y" && command = "holdback"
TriggerAll = (command!="holdfwd")&&(command!="holddown")
TriggerAll = statetype != A
TriggerAll = power >= 3000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C



;■ 彩光風鈴 ■

[state -1, 2000]
type       = ChangeState
value      = 2000
TriggerAll = !var(59)
TriggerAll = command  = "スペルカード"
TriggerAll = statetype != A
TriggerAll = Power >= 2000
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = (StateNo = [200,205]) && MoveContact		;連環撃
Trigger3   = StateNo = 206 && MoveContact		;4A
Trigger4   = StateNo = 210 && MoveContact		;遠A
Trigger5   = StateNo = 220 && MoveContact		;6A
Trigger6   = StateNo = 225 && MoveContact		;H6A
Trigger7   = StateNo = 400 && MoveContact		;2A
Trigger8   = StateNo = 410 && MoveContact		;3A
Trigger9   = StateNo = 415 && MoveContact		;H3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 240 && MoveContact		;DB
Trigger12  = StateNo = 250 && MoveContact		;DC
Trigger13  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger14  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger15  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger18  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger19  = StateNo = 360 && (Time > 17)       ;地上 6C射撃
Trigger20  = StateNo = 365 && (Time > 26)       ;地上H6C射撃

Trigger21  = (STateNo = [1000,1500])&&(var(49) = 1)
Trigger22  = (StateNo = 1221) && (Time > 0)       ;烈虹拳B
Trigger23  = (StateNo = 1231) && (Time > 0)       ;烈虹拳C


;=======================| 214コマンド |==============================


;■ 降華蹴C (空中) ■

[state -1, 1255]
type       = ChangeState
value      = 1255
TriggerAll = !var(59)
TriggerAll = command  = "214C" || var(30)= 1250
triggerAll = (var(48)=0&&var(42)=3)||(var(48)=1&&var(46)=3)
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A
Trigger6   = (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger7   = (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger8   = (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger9   = (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger10  = (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger11  = (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger12  = (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger12  = (StateNo=765)&&(Time > 40)        ;HJ6C射撃
Trigger13  = (Var(16)>0)&&(var(49) = 1)
Trigger13  = (StateNo != [1240,1255])


;■ 降華蹴B (空中) ■

[state -1, 1245]
type       = ChangeState
value      = 1245
TriggerAll = !var(59)
TriggerAll = command  = "214B" || var(30)= 1200
triggerAll = (var(48)=0&&var(42)=3)||(var(48)=1&&var(46)=3)
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A
Trigger6   = (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger7   = (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger8   = (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger9   = (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger10  = (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger11  = (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger12  = (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger12  = (StateNo=765)&&(Time > 40)        ;HJ6C射撃
Trigger13  = (Var(16)>0)&&(var(49) = 1)
Trigger13  = (StateNo != [1240,1255])


;■ 降華蹴C ■

[state -1, 1250]
type       = ChangeState
value      = 1250
TriggerAll = !var(59)
TriggerAll = command  = "214C" || var(30)= 1250
triggerAll = (var(48)=0&&var(42)=3)||(var(48)=1&&var(46)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1240,1255])


;■ 降華蹴B ■

[state -1, 1240]
type       = ChangeState
value      = 1240
TriggerAll = !var(59)
TriggerAll = command  = "214B" || var(30)= 1200
triggerAll = (var(48)=0&&var(42)=3)||(var(48)=1&&var(46)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger21  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger22  = (Var(16)>0)&&(var(49) = 1)
Trigger22  = (StateNo != [1240,1255])


;■ 烈虹拳C ■

[state -1, 1230]
type       = ChangeState
value      = 1230
TriggerAll = !var(59)
TriggerAll = command  = "214C" || var(30)= 1250
triggerAll = (var(48)=0&&var(42)=2)||(var(48)=1&&var(46)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1220,1235])


;■ 烈虹拳B ■

[state -1, 1220]
type       = ChangeState
value      = 1220
TriggerAll = !var(59)
TriggerAll = command  = "214B" || var(30)= 1200
triggerAll = (var(48)=0&&var(42)=2)||(var(48)=1&&var(46)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1220,1235])


;■ 螺光歩C ■

[state -1, 1210]
type       = ChangeState
value      = 1210
TriggerAll = !var(59)
TriggerAll = command  = "214C" || var(30)= 1250
triggerAll = (var(48)=0&&var(42)=1)||(var(48)=1&&var(46)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1200,1215])


;■ 螺光歩B ■

[state -1, 1200]
type       = ChangeState
value      = 1200
TriggerAll = !var(59)
TriggerAll = command  = "214B" || var(30)= 1200
triggerAll = (var(48)=0&&var(42)=1)||(var(48)=1&&var(46)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1200,1215])


;=======================| 623コマンド |==============================


;■ 虎勁C ■

[state -1, 1150]
type       = ChangeState
value      = 1150
TriggerAll = !var(59)
TriggerAll = command  = "623B" || var(30)= 1150
triggerAll = (var(48)=0&&var(41)=3)||(var(48)=1&&var(45)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1140,1150])


;■ 虎勁B ■

[state -1, 1140]
type       = ChangeState
value      = 1140
TriggerAll = !var(59)
TriggerAll = command  = "623B" || var(30)= 1100
triggerAll = (var(48)=0&&var(41)=3)||(var(48)=1&&var(45)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1140,1150])



;■ 紅寸勁B ■

[state -1, 1120]
type       = ChangeState
value      = 1120
TriggerAll = !var(59)
TriggerAll = command  = "623B" || var(30)= 1100
triggerAll = (var(48)=0&&var(41)=2)||(var(48)=1&&var(45)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1120,1130])


;■ 紅寸勁C ■

[state -1, 1130]
type       = ChangeState
value      = 1130
TriggerAll = !var(59) || var(30)= 1150
TriggerAll = command  = "623C" || var(30)= 1150
triggerAll = (var(48)=0&&var(41)=2)||(var(48)=1&&var(45)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1120,1130])


;■ 紅砲C ■

[state -1, 1110]
type       = ChangeState
value      = 1110
TriggerAll = !var(59)
TriggerAll = command  = "623C" || var(30)= 1150
triggerAll = (var(48)=0&&var(41)=1)||(var(48)=1&&var(45)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1100,1110])


;■ 紅砲B ■

[state -1, 1100]
type       = ChangeState
value      = 1100
TriggerAll = !var(59)
TriggerAll = command  = "623B" || var(30)= 1100
triggerAll = (var(48)=0&&var(41)=1)||(var(48)=1&&var(45)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1100,1110])


;=======================| 236コマンド |==============================


;■ 彩雨C(空中) ■

[state -1, 1055]
type       = ChangeState
value      = 1055
TriggerAll = !var(59)
TriggerAll = command  = "236C" || var(30)= 1050
triggerAll = (var(48)=0&&var(40)=3)||(var(48)=1&&var(44)=3)
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A
Trigger6   = (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger7   = (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger8   = (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger9   = (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger10  = (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger11  = (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger12  = (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger12  = (StateNo=765)&&(Time > 40)        ;HJ6C射撃
Trigger13  = (Var(16)>0)&&(var(49) = 1)
Trigger13  = (StateNo != [1040,1055])


;■ 彩雨C(地上) ■

[state -1, 1050]
type       = ChangeState
value      = 1050
TriggerAll = !var(59)
TriggerAll = command  = "236C" || var(30)= 1050
triggerAll = (var(48)=0&&var(40)=3)||(var(48)=1&&var(44)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1040,1055])


;■ 彩雨B(空中) ■

[state -1, 1045]
type       = ChangeState
value      = 1045
TriggerAll = !var(59)
TriggerAll = command  = "236B" || var(30)= 1000
triggerAll = (var(48)=0&&var(40)=3)||(var(48)=1&&var(44)=3)
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A
Trigger6   = (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger7   = (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger8   = (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger9   = (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger10  = (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger11  = (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger12  = (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger12  = (StateNo=765)&&(Time > 40)        ;HJ6C射撃
Trigger13  = (Var(16)>0)&&(var(49) = 1)
Trigger13  = (StateNo != [1040,1055])


;■ 彩雨B(地上) ■

[state -1, 1040]
type       = ChangeState
value      = 1040
TriggerAll = !var(59)
TriggerAll = command  = "236B" || var(30)= 1000
triggerAll = (var(48)=0&&var(40)=3)||(var(48)=1&&var(44)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1040,1055])


;■ 水形太極拳C ■

[state -1, 1030]
type       = ChangeState
value      = 1030
TriggerAll = !var(59)
TriggerAll = command  = "236C" || var(30)= 1050
triggerAll = (var(48)=0&&var(40)=2)||(var(48)=1&&var(44)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1020,1039])


;■ 水形太極拳B ■

[state -1, 1020]
type       = ChangeState
value      = 1020
TriggerAll = !var(59)
TriggerAll = command  = "236B" || var(30)= 1000
triggerAll = (var(48)=0&&var(40)=2)||(var(48)=1&&var(44)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1020,1039])


;■ 芳波C ■

[state -1, 1010]
type       = ChangeState
value      = 1010
TriggerAll = !var(59)
TriggerAll = command  = "236C" || var(30)= 1050
triggerAll = (var(48)=0&&var(40)=1)||(var(48)=1&&var(44)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1000,1010])


;■ 芳波B ■

[state -1, 1000]
type       = ChangeState
value      = 1000
TriggerAll = !var(59)
TriggerAll = command  = "236B" || var(30)= 1000
triggerAll = (var(48)=0&&var(40)=1)||(var(48)=1&&var(44)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1000,1010])



;=======================| 22コマンド |==============================

;■ 天龍脚C ■

[state -1, 1350]
type       = ChangeState
value      = 1350
TriggerAll = !var(59)
TriggerAll = command  = "22C" || var(30)= 1350
triggerAll = (var(48)=0&&var(43)=3)||(var(48)=1&&var(47)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1340,1350])


;■ 天龍脚B ■

[state -1, 1340]
type       = ChangeState
value      = 1340
TriggerAll = !var(59)
TriggerAll = command  = "22B" || var(30)= 1300
triggerAll = (var(48)=0&&var(43)=3)||(var(48)=1&&var(47)=3)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1340,1350])



;■ 地龍波C(ホールド) ■

[state -1, 1335]
type       = ChangeState
value      = 1335
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 1330 && Time = 12
trigger1   = command = "holdc"


;■ 地龍波C ■

[state -1, 1330]
type       = ChangeState
value      = 1330
TriggerAll = !var(59)
TriggerAll = command  = "22C" || var(30)= 1350
triggerAll = (var(48)=0&&var(43)=2)||(var(48)=1&&var(47)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1320,1335])


;■ 地龍波B(ホールド) ■

[state -1, 1325]
type       = ChangeState
value      = 1325
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 1320 && Time = 12
trigger1   = command = "holdb"


;■ 地龍波B ■

[state -1, 1320]
type       = ChangeState
value      = 1320
TriggerAll = !var(59)
TriggerAll = command  = "22B" || var(30)= 1300
triggerAll = (var(48)=0&&var(43)=2)||(var(48)=1&&var(47)=2)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1320,1335])



;■ 黄震脚C(ホールド) ■

[state -1, 1315]
type       = ChangeState
value      = 1315
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 1310 && Time = 20
trigger1   = command = "holdc"


;■ 黄震脚C ■

[state -1, 1310]
type       = ChangeState
value      = 1310
TriggerAll = !var(59)
TriggerAll = command  = "22C" || var(30)= 1350
triggerAll = (var(48)=0&&var(43)=1)||(var(48)=1&&var(47)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1300,1315])


;■ 黄震脚B(ホールド) ■

[state -1, 1305]
type       = ChangeState
value      = 1305
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 1300 && Time = 13
trigger1   = command = "holdb"


;■ 黄震脚B ■

[state -1, 1300]
type       = ChangeState
value      = 1300
TriggerAll = !var(59)
TriggerAll = command  = "22B" || var(30)= 1300
triggerAll = (var(48)=0&&var(43)=1)||(var(48)=1&&var(47)=1)
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1300,1315])



;-------------------------------------------------------[EX技]

;■ 霊撃札(霊撃) ■

[state -1, 800]
type       = ChangeState
value      = 800
TriggerAll = !var(59)
TriggerAll = command  = "霊撃" || var(30)= 800
TriggerAll = statetype != A
TriggerAll = power >= 1000						;カードゲージ
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 203 && MoveContact		;A4
Trigger6   = StateNo = 206 && MoveContact		;4A
Trigger7   = StateNo = 210 && MoveContact		;遠A
Trigger8   = StateNo = 220 && MoveContact		;6A
Trigger9   = StateNo = 400 && MoveContact		;2A
Trigger10  = StateNo = 410 && MoveContact		;3A
Trigger11  = StateNo = 230 && MoveContact		;DA
Trigger12  = StateNo = 300 && (Time > 14)       ;地上  B射撃
Trigger13  = StateNo = 305 && (Time > 26)       ;地上 HB射撃
Trigger14  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger15  = StateNo = 325 && (Time > 26)       ;地上H6B射撃
Trigger16  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger17  = StateNo = 501                      ;地上 2B射撃
Trigger18  = StateNo = 550 && (Time > 18)       ;地上 2C射撃
Trigger19  = StateNo = 350 && (Time > 26)       ;地上  C射撃
Trigger20  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger21  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger22  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger23  = (Var(16)>0)&&(var(49) = 1)
Trigger23  = (StateNo != [1000,1010])


;■ 龍魚の羽衣 (ガード反撃) ■

[state -1, 810]
type       = ChangeState
value      = 810
TriggerAll = !var(59)
TriggerAll = command  = "ガード反撃" || var(30)= 810
TriggerAll = statetype != A
TriggerAll = Fvar(11)>= 220						;霊力ゲージ
TriggerAll = power >= 1000						;カードゲージ
trigger1   = stateno = [150,159]


;■ 投げ ■

[State -1, 260]
Type       = ChangeState
Value      = 260
TriggerAll = !var(59)
triggerAll = command = "a" && command = "b"
triggerAll = statetype != A
Trigger1   = Ctrl || (StateNo = 102)


;--------------------------------------------------------


;■ Hold J6C ■

[state -1, 765]
type  = ChangeState
value = 765
TriggerAll = !var(59)
TriggerAll = statetype = A
Trigger1   = StateNo  = 760 && Time = 8
trigger1   = command = "holdc"


;■ J6C ■

[state -1, 760]
type  = ChangeState
value = 760
TriggerAll = !var(59)
TriggerAll = command  = "c" || var(30)= 3
TriggerAll = command  = "holdfwd"
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A
Trigger6   = StateNo = 700 && (Time > 13)       ;JB 射撃
Trigger7   = StateNo = 705 && (Time > 18)       ;HJB射撃
Trigger8   = StateNo = 720 && (Time > 18)       ;J6B射撃
Trigger9   = StateNo = 730 && (Time > 18)       ;J2B射撃


;■ Hold JC ■

[state -1, 755]
type  = ChangeState
value = 755
TriggerAll = !var(59)
TriggerAll = statetype = A
Trigger1   = StateNo  = 750 && Time = 8
trigger1   = command = "holdc"


;■ JC ■

[state -1, 750]
type  = ChangeState
value = 750
TriggerAll = !var(59)
TriggerAll = command  = "c" || var(30)= 3
TriggerAll = command != "holdfwd"
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A
Trigger6   = StateNo = 700 && (Time > 13)       ;JB 射撃
Trigger7   = StateNo = 705 && (Time > 18)       ;HJB射撃
Trigger8   = StateNo = 720 && (Time > 18)       ;J6B射撃
Trigger9   = StateNo = 730 && (Time > 18)       ;J2B射撃



;■ J2B ■

[state -1, 730]
type  = ChangeState
value = 730
TriggerAll = !var(59)
TriggerAll = command  = "b" || var(30)= 2
TriggerAll = command  = "holddown"
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A


;■ J6B ■

[state -1, 720]
type  = ChangeState
value = 720
TriggerAll = !var(59)
TriggerAll = command  = "b" || var(30)= 2
TriggerAll = command  = "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A


;■ Hold JB ■

[state -1, 705]
type  = ChangeState
value = 705
TriggerAll = !var(59)
TriggerAll = statetype = A
Trigger1   = StateNo  = 700 && Time = 10
trigger1   = command = "holdb"


;■ JB ■

[state -1, 700]
type  = ChangeState
value = 700
TriggerAll = !var(59)
TriggerAll = command  = "b" || var(30)= 2
TriggerAll = command != "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact		;JA
Trigger3   = StateNo = 610 && MoveContact		;J6A
Trigger4   = StateNo = 620 && MoveContact		;J2A
Trigger5   = StateNo = 630 && MoveContact		;J8A


;--------------------------------------------------------


;■ 2C ■

[state -1, 550]
type  = ChangeState
value = 550
TriggerAll = !var(59)
TriggerAll = command  = "c" || var(30)= 3
TriggerAll = command  = "holddown"
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 206 && MoveContact		;4A
Trigger6   = StateNo = 210 && MoveContact		;遠A
Trigger7   = StateNo = 220 && MoveContact		;6A
Trigger8   = StateNo = 400 && MoveContact		;2A
Trigger9   = StateNo = 410 && MoveContact		;3A
Trigger10  = StateNo = 300 && (Time > 13)       ;地上 B射撃
Trigger11  = StateNo = 305 && (Time > 18)       ;地上HB射撃
Trigger12  = StateNo = 320 && (Time > 16)       ;地上6B射撃
Trigger13  = StateNo = 500 && (Time > 12)       ;地上2B射撃


;■ Hold 6C ■

[state -1, 365]
type  = ChangeState
value = 365
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 360 && Time = 8
trigger1   = command = "holdc"


;■ 6C ■

[state -1, 360]
type  = ChangeState
value = 360
TriggerAll = !var(59)
TriggerAll = command  = "c" || var(30)= 3
TriggerAll = command  = "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 206 && MoveContact		;4A
Trigger6   = StateNo = 210 && MoveContact		;遠A
Trigger7   = StateNo = 220 && MoveContact		;6A
Trigger8   = StateNo = 400 && MoveContact		;2A
Trigger9   = StateNo = 410 && MoveContact		;3A
Trigger10  = StateNo = 300 && (Time > 13)       ;地上 B射撃
Trigger11  = StateNo = 305 && (Time > 18)       ;地上HB射撃
Trigger12  = StateNo = 320 && (Time > 16)       ;地上6B射撃
Trigger13  = StateNo = 500 && (Time > 12)       ;地上2B射撃


;■ Hold C ■

[state -1, 355]
type  = ChangeState
value = 355
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 350 && Time = 8
trigger1   = command = "holdc"


;■ C ■

[state -1, 350]
type  = ChangeState
value = 350
TriggerAll = !var(59)
TriggerAll = command  = "c" || var(30)= 3
TriggerAll = command != "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 206 && MoveContact		;4A
Trigger6   = StateNo = 210 && MoveContact		;遠A
Trigger7   = StateNo = 220 && MoveContact		;6A
Trigger8   = StateNo = 400 && MoveContact		;2A
Trigger9   = StateNo = 410 && MoveContact		;3A
Trigger10  = StateNo = 300 && (Time > 13)       ;地上 B射撃
Trigger11  = StateNo = 305 && (Time > 18)       ;地上HB射撃
Trigger12  = StateNo = 320 && (Time > 16)       ;地上6B射撃
Trigger13  = StateNo = 500 && (Time > 12)       ;地上2B射撃


;■ 2B ■

[state -1, 500]
type  = ChangeState
value = 500
TriggerAll = !var(59)
TriggerAll = command  = "b" || var(30)= 2
TriggerAll = command  = "holddown"
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 206 && MoveContact		;4A
Trigger6   = StateNo = 210 && MoveContact		;遠A
Trigger7   = StateNo = 220 && MoveContact		;6A
Trigger8   = StateNo = 400 && MoveContact		;2A
Trigger9   = StateNo = 410 && MoveContact		;3A


;■ 6B ■

[state -1, 320]
type  = ChangeState
value = 320
TriggerAll = !var(59)
TriggerAll = command  = "b" || var(30)= 2
TriggerAll = command  = "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 206 && MoveContact		;4A
Trigger6   = StateNo = 210 && MoveContact		;遠A
Trigger7   = StateNo = 220 && MoveContact		;6A
Trigger8   = StateNo = 400 && MoveContact		;2A
Trigger9   = StateNo = 410 && MoveContact		;3A


;■ Hold B ■

[state -1, 305]
type  = ChangeState
value = 305
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 300 && Time = 10
trigger1   = command = "holdb"


;■ B ■

[state -1, 300]
type  = ChangeState
value = 300
TriggerAll = !var(59)
TriggerAll = command  = "b" || var(30)= 2
TriggerAll = command != "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 206 && MoveContact		;4A
Trigger6   = StateNo = 210 && MoveContact		;遠A
Trigger7   = StateNo = 220 && MoveContact		;6A
Trigger8   = StateNo = 400 && MoveContact		;2A
Trigger9   = StateNo = 410 && MoveContact		;3A


;===============================================================


;■ JA ■

[state -1, 600]
type  = ChangeState
value = 600
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command != "holddown"
TriggerAll = command != "holdfwd"
TriggerAll = command != "holdup"
TriggerAll = statetype = A
Trigger1   = Ctrl || (StateNo = 102)


;■ J8A ■

[state -1, 630]
type  = ChangeState
value = 630
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command  = "holdup"
TriggerAll = command != "holddown"
TriggerAll = statetype = A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact


;■ J6A ■

[state -1, 610]
type  = ChangeState
value = 610
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command  = "holdfwd"
TriggerAll = command != "holdup"
TriggerAll = command != "holddown"
TriggerAll = statetype = A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact


;■ J2A ■

[state -1, 620]
type  = ChangeState
value = 620
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command  = "holddown"
TriggerAll = statetype = A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 600 && MoveContact


;--------------------------------------------------


;■ Hold 3A ■

[state -1, 415]
type  = ChangeState
value = 415
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 410 && Time = 10
trigger1   = command = "holda"


;■ 3A ■

[state -1, 410]
type  = ChangeState
value = 410
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command  = "holdfwd"
triggerall = command  = "holddown"
TriggerAll = statetype != A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact
Trigger3   = StateNo = 201 && MoveContact
Trigger4   = StateNo = 210 && MoveContact
Trigger5   = StateNo = 400 && MoveContact


;■ 2A ■

[state -1, 400]
type  = ChangeState
value = 400
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command != "holdfwd"
triggerall = command  = "holddown"
TriggerAll = statetype != A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 400 && MoveContact
trigger3   = Stateno = [101,102]

;--------------------------------------------------


;■ H6A ■

[state -1, 225]
type  = ChangeState
value = 225
TriggerAll = !var(59)
TriggerAll = statetype != A
Trigger1   = StateNo  = 220 && Time = 15
trigger1   = command = "holda"


;■ 6A ■

[state -1, 220]
type  = ChangeState
value = 220
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command  = "holdfwd"
TriggerAll = statetype != A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact
Trigger3   = StateNo = 201 && MoveContact
Trigger4   = StateNo = 210 && MoveContact
Trigger5   = StateNo = 400 && MoveContact

trigger6   = (var(39)=1)&&(StateNo=240)&&Movecontact


;■ A3>6A ■

[state -1, 204]
type  = ChangeState
value = 204
TriggerAll = !var(59)
TriggerAll = command  = "a"||(var(30)=1)
TriggerAll = command  = "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
Trigger1   = StateNo = 202 && MoveContact


;■ A3>2A ■

[state -1, 205]
type  = ChangeState
value = 205
TriggerAll = !var(59)
TriggerAll = command  = "a"||(var(30)=1)
TriggerAll = command  = "holddown"
TriggerAll = statetype != A
Trigger1   = StateNo = 202 && MoveContact


;■ A4 ■

[state -1, 203]
type  = ChangeState
value = 203
TriggerAll = !var(59)
TriggerAll = command  = "a"||(var(30)=1)
TriggerAll = command != "holdfwd"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
Trigger1   = StateNo = 202 && MoveContact


;■ A3 ■

[state -1, 202]
type  = ChangeState
value = 202
TriggerAll = !var(59)
TriggerAll = command  = "a"||(var(30)=1)
TriggerAll = command != "holdfwd"
TriggerAll = statetype != A
Trigger1   = StateNo = 201 && MoveContact


;■ A2 ■

[state -1, 201]
type  = ChangeState
value = 201
TriggerAll = !var(59)
TriggerAll = command  = "a"||(var(30)=1)
TriggerAll = command != "holdfwd"
TriggerAll = statetype != A
Trigger1   = StateNo = 200 && MoveContact


;■ 4A ■

[state -1, 206]
type  = ChangeState
value = 206
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command  = "holdback"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 206 && MoveContact


;■ 近距離A ■

[state -1, 200]
type  = ChangeState
value = 200
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command != "holddown"
TriggerAll = command != "holdfwd"
TriggerAll = statetype != A
TriggerAll = p2bodydist x < 30
Trigger1   = Ctrl || (StateNo = 102)


;■ 遠距離A ■

[state -1, 210]
type  = ChangeState
value = 210
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command != "holddown"
TriggerAll = command != "holdfwd"
TriggerAll = statetype != A
Trigger1   = Ctrl || (StateNo = 102)


;--------------------------------------------------

;■ DA ■

[state -1, 230]
type  = ChangeState
value = 230
TriggerAll = !var(59)
TriggerAll = command  = "a"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
Trigger1   = StateNo = 101


;■ DB ■

[state -1, 240]
type  = ChangeState
value = 240
TriggerAll = !var(59)
TriggerAll = command  = "b"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
Trigger1   = StateNo = 101


;■ DC ■

[state -1, 250]
type  = ChangeState
value = 250
TriggerAll = !var(59)
TriggerAll = command  = "c"
TriggerAll = command != "holddown"
TriggerAll = statetype != A
Trigger1   = StateNo = 101



;=======================| 特殊コマンド |==============================


;■ 七星転生 ■

[state -1, 860]
type       = ChangeState
value      = 860
TriggerAll = !var(59)
TriggerAll = command  = "start"
TriggerAll = statetype != A
Trigger1   = Ctrl || (StateNo = 102)
Trigger2   = StateNo = 200 && MoveContact		;近A
Trigger3   = StateNo = 201 && MoveContact		;A2
Trigger4   = StateNo = 202 && MoveContact		;A3
Trigger5   = StateNo = 206 && MoveContact		;4A
Trigger6   = StateNo = 210 && MoveContact		;遠A
Trigger7   = StateNo = 220 && MoveContact		;6A
Trigger8   = StateNo = 400 && MoveContact		;2A
Trigger9   = StateNo = 410 && MoveContact		;3A
Trigger10  = StateNo = 230 && MoveContact		;DA
Trigger11  = StateNo = 300 && (Time > 13)       ;地上  B射撃
Trigger12  = StateNo = 305 && (Time > 18)       ;地上 HB射撃
Trigger13  = StateNo = 320 && (Time > 16)       ;地上 6B射撃
Trigger14  = StateNo = 500 && (Time > 13)       ;地上 2B射撃
Trigger15  = StateNo = 350 && (Time > 18)       ;地上  C射撃
Trigger16  = StateNo = 355 && (Time > 25)       ;地上 HC射撃
Trigger17  = StateNo = 360 && (Time > 30)       ;地上 6C射撃
Trigger18  = StateNo = 365 && (Time > 26)       ;地上H6C射撃
Trigger19  = (Var(16)>0)&&(var(49) = 1)
Trigger19  = (StateNo != [1140,1150])



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 右上
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 909]
Type       = ChangeState
Value      = 909
TriggerAll = !var(59)
TriggerAll = StateNo != 909
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holdup")
TriggerAll = (Command = "holdfwd")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 左上
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 907]
Type       = ChangeState
Value      = 907
TriggerAll = !var(59)
TriggerAll = StateNo != 907
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holdup")
TriggerAll = (Command = "holdback")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 上
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 908]
Type       = ChangeState
Value      = 908
TriggerAll = !var(59)
TriggerAll = StateNo != 908
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holdup")
TriggerAll = (Command != "holdfwd")&&(Command != "holdback")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 右
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 906]
Type       = ChangeState
Value      = 906
TriggerAll = !var(59)
TriggerAll = StateNo != 906
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holdfwd")
TriggerAll = (Command != "holdup")&&(Command != "holddown")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 左
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 904]
Type       = ChangeState
Value      = 904
TriggerAll = !var(59)
TriggerAll = StateNo != 904
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holdback")
TriggerAll = (Command != "holdup")&&(Command != "holddown")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 右下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 903]
Type       = ChangeState
Value      = 903
TriggerAll = !var(59)
TriggerAll = StateNo != 903
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holddown")
TriggerAll = (Command = "holdfwd")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 左下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 901]
Type       = ChangeState
Value      = 901
TriggerAll = !var(59)
TriggerAll = StateNo != 901
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holddown")
TriggerAll = (Command = "holdback")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[State -1, 902]
Type       = ChangeState
Value      = 902
TriggerAll = !var(59)
TriggerAll = StateNo != 902
TriggerAll = (Command = "holdx")  
TriggerAll = (Command = "holddown")
TriggerAll = (Command != "holdback")&&(Command != "holdfwd")
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 前方ダッシュ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -1, 110]
Type = ChangeState
Value = 110
TriggerAll 	= !var(59)                ;AI判定
TriggerAll  = var(5) > 0
TriggerAll	= Command    = "FF"||(var(30)=100)
TriggerAll	= StateType  = A
TriggerAll	= stateno   != [110,111]
Trigger1	= Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃
;Trigger10      = (StateNo=620)&&(Movecontact) ; J2A             @ダッシュキャンセル


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 後方ダッシュ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -1, 115]
Type = ChangeState
Value = 115
TriggerAll 	= !var(59)                ;AI判定
TriggerAll  = var(5) > 0
TriggerAll	= Command    = "BB"||(var(30)=105)
TriggerAll	= StateType  = A
TriggerAll	= stateno   != [115,116]
Trigger1	= Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃
;Trigger10      = (StateNo=620)&&(Movecontact) ; J2A            @ダッシュキャンセル


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 前方ダッシュ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -1, 100]
Type = ChangeState
Value = 100
;TriggerAll 	= !var(59)                ;AI判定
TriggerAll	= (Command   = "FF")||(var(30)=100)
TriggerAll	= StateType != A
TriggerAll	= stateno   != [100,101]
Trigger1	= Ctrl


[State -1, 100]
Type = ChangeState
Value = 100
;TriggerAll 	= !var(59)                ;AI判定
TriggerAll	= Command    = "fwd"
TriggerAll	= Command    = "holdx"
TriggerAll	= StateType != A
TriggerAll	= StateNo   != [100,101]
Trigger1	= Ctrl



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 後方ダッシュ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -1, 105]
Type = ChangeState
Value = 105
TriggerAll 	= !var(59)                ;AI判定
TriggerAll	= (Command   = "BB")||(var(30)=105)
TriggerAll	= StateType != A
TriggerAll	= stateno   != [105,106]
Trigger1	= Ctrl

[State -1, 105]
Type  = ChangeState
Value = 105
TriggerAll 	= !var(59)                ;AI判定
TriggerAll	= Command    = "back"
TriggerAll	= Command    = "holdx"
TriggerAll	= StateType != A
TriggerAll	= StateNo   != [105,106]
Trigger1	= Ctrl


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -1, 950] ;回避結界
type  = ChangeState
value = 950
TriggerAll = !var(59)
TriggerAll = Command = "xx"
triggerAll = fvar(11) >= 220
trigger1   = stateno = [150,159]



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ハイジャンプ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -1, 41]  ;キャンセルジャンプ
Type  = ChangeState
Value = 41
TriggerAll	= !Var(59);		AI不可
TriggerAll	= (Command  = "holdup")||(var(30)=40)
TriggerAll	= Command != "holddown"
TriggerAll	= StateType != A
Trigger1	= (StateNo=300)&&(Time > 22)        ; B射撃
Trigger2	= (StateNo=305)&&(Time > 30)        ;HB射撃
Trigger3	= (StateNo=320)&&(Time > 25)        ;6B射撃
Trigger4	= (StateNo=350)&&(Time > 27)        ; C射撃
Trigger5	= (StateNo=355)&&(Time > 34)        ;HC射撃
Trigger6	= (StateNo=500)&&(Time > 28)        ;2B射撃
Trigger7	= (StateNo=360)&&(Time > 32)        ;6C射撃
Trigger8	= (StateNo=365)&&(Time > 33)        ;H6C射撃
Trigger9	= (StateNo=1000)&&(AnimelemTime(15)>0) ;芳波B
Trigger10	= (StateNo=1010)&&(AnimelemTime(26)>0) ;芳波C
Trigger11	= (StateNo=1040)&&(var(0)>=20)      ;彩雨 B
Trigger12	= (StateNo=1050)&&(var(0)>=25)      ;彩雨 C
Trigger13	= (StateNo=1320)&&(time > 26)       ;地龍波B
Trigger14	= (StateNo=1330)&&(time > 26)       ;地龍波C
Trigger15	= (StateNo=1325)&&(time > 30)       ;地龍波HB
Trigger16	= (StateNo=1335)&&(time > 30)       ;地龍波HC


[State -1, 41]
Type  = ChangeState
Value = 41
TriggerAll	= !Var(59);		AI不可
TriggerAll	= Command  = "holdup"
TriggerAll	= Command != "holddown"
TriggerAll	= StateType != A
Trigger1	= Ctrl  || (StateNo = 102)
Trigger1	= Var(4) > 0
Trigger2	= (StateNo=101)&&(StateTime >= 7)		;前ダッシュ中

[State -1, 41]
Type = ChangeState
Value = 41
TriggerAll	= !Var(59);		AI不可
TriggerAll	= StateType != A
TriggerAll      = (Command = "holdx")
TriggerAll      = (Command = "up")
Trigger1	= Ctrl || (StateNo = 102)
Trigger2	= (StateNo=101)&&(StateTime >= 7)		;前ダッシュ中





;[State -2];最速キャンセルデバッグ
;type=changestate
;trigger1=stateno=1200 &&var(49)=1
;value=2300