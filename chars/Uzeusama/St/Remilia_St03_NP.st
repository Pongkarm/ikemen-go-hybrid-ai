
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット１　開始
;--------------------------------------------------
[StateDef 300]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 300
SprPriority = 1

;--------------------諸数値初期化
[State 300, VarSet];ショット回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 8

;--------------------次へ
[State 300, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 301

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット１　射出
;--------------------------------------------------
[StateDef 301]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 301
SprPriority = 1

;--------------------諸数値変化
[State 301, VarAdd];ショット回数
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------霊力制御
[State 301, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -(IfElse((PrevStateNo=StateNo), 10, 100))

[State 301, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 301, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-54
ID = 6000
StateNo = 6000
Name = "P-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 0

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -70

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 301, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------次へ
[State 301, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger1 = Var(20) > 0
Trigger1 = Command = "holda"
Value = 301

[State 301, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 302

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット１　終了
;--------------------------------------------------
[StateDef 302]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 302
SprPriority = 1

;--------------------終了
[State 302, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット２　開始
;--------------------------------------------------
[StateDef 305]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 305
SprPriority = 1

;--------------------諸数値初期化
[State 305, VarSet];ショット回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 8

;--------------------次へ
[State 305, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 306

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット２　射出
;--------------------------------------------------
[StateDef 306]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 306
SprPriority = 1

;--------------------諸数値変化
[State 306, VarAdd];ショット回数
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------霊力制御
[State 306, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -(IfElse((PrevStateNo=StateNo), 10, 100))

[State 306, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 306, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 34,-73
ID = 6000
StateNo = 6001
Name = "P-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 306, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------次へ
[State 306, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger1 = Var(20) > 0
Trigger1 = Command = "holda"
Value = 306

[State 306, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 307

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット２　終了
;--------------------------------------------------
[StateDef 307]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 307
SprPriority = 1

;--------------------終了
[State 307, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち蹴ショット
;--------------------------------------------------
[StateDef 320]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 320
SprPriority = 1

;--------------------霊力制御
[State 320, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 40
Value = -200

[State 320, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 42
Value = 60

;--------------------弾出現
[State 320, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6020
StateNo = 6020
Name = "K-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 30

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 320, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S206, 3
Channel = 1

;--------------------終了
[State 320, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 6, >0
MoveType = I

[State 320, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち射撃１
;--------------------------------------------------
[StateDef 340]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 340
SprPriority = 1

[State 340, ChangeState];アレンジモードの場合
Type = Null;ChangeState
Trigger1 = Var(58) = 1
Trigger1 = Time = 0
Value = StateNo + 50

;--------------------霊力制御
[State 340, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 40
Value = -200

[State 340, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 42
Value = 60

;--------------------弾出現
[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 340, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 41,-50
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 1000

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 340, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S206, 2
Channel = 1

;--------------------終了
[State 340, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 6, >0
MoveType = I

[State 340, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち射撃２
;--------------------------------------------------
[StateDef 345]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 345
SprPriority = 1

[State 345, ChangeState];アレンジモードの場合
Type = Null;ChangeState
Trigger1 = Var(58) = 1
Trigger1 = Time = 0
Value = StateNo + 50

;--------------------霊力制御
[State 345, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 40
Value = -200

[State 345, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 42
Value = 60

;--------------------弾出現
[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 345, Helper]
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

;--------------------効果音
[State 345, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S206, 2
Channel = 1

;--------------------終了
[State 345, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 6, >0
MoveType = I

[State 345, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]EX立ち射撃１　開始
;--------------------------------------------------
[StateDef 390]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 300
SprPriority = 1

;--------------------諸数値初期化
[State 390, VarSet];ショット回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------次へ
[State 390, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 391

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]EX立ち射撃１　射出
;--------------------------------------------------
[StateDef 391]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 301
SprPriority = 1

;--------------------諸数値変化
[State 391, VarAdd];ショット回数
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = 1

;--------------------霊力制御
[State 391, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -(IfElse((PrevStateNo=StateNo), 10, 100))

[State 391, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 391, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 40,-54
ID = 6060
StateNo = 6060
Name = "S-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -60

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 391, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------次へ
[State 391, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger1 = Var(20) < 6
Value = 391

[State 391, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 392

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]EX立ち射撃１　終了
;--------------------------------------------------
[StateDef 392]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 302
SprPriority = 1

;--------------------終了
[State 392, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]EX立ち射撃２　開始
;--------------------------------------------------
[StateDef 395]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 305
SprPriority = 1

;--------------------諸数値初期化
[State 395, VarSet];ショット回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------次へ
[State 395, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 396

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]EX立ち射撃２　射出
;--------------------------------------------------
[StateDef 396]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 306
SprPriority = 1

;--------------------諸数値変化
[State 396, VarAdd];ショット回数
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = 1

;--------------------霊力制御
[State 396, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -(IfElse((PrevStateNo=StateNo), 10, 100))

[State 396, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 396, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 38,-75
ID = 6060
StateNo = 6061
Name = "S-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 396, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------次へ
[State 396, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger1 = Var(20) < 6
Value = 396

[State 396, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 397

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]EX立ち射撃２　終了
;--------------------------------------------------
[StateDef 397]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 307
SprPriority = 1

;--------------------終了
[State 397, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]屈拳ショット
;--------------------------------------------------
[StateDef 500]
Type = C
MoveType = A
Physics = C
Ctrl = 0
Anim = 500
SprPriority = 1

;--------------------霊力制御
[State 500, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 5
V = 40
Value = -250

[State 500, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 5
V = 42
Value = 60

;--------------------弾出現
[State 500, Helper]
Type = Helper
Trigger1 = AnimElem = 5
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 6030
StateNo = 6030
Name = "P-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 500, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 5
Value = S206, 1
Channel = 1

;--------------------終了
[State 500, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 5, >0
MoveType = I

[State 500, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]屈蹴ショット　開始
;--------------------------------------------------
[StateDef 520]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 520
SprPriority = 1

;--------------------次へ
[State 520, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 521

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]屈蹴ショット　終了
;--------------------------------------------------
[StateDef 521]
Type = A
MoveType = A
Physics = A
Ctrl = 0
VelSet = -3.5, -8.5
Anim = 521
SprPriority = 1

;--------------------霊力制御
[State 521, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 5
V = 40
Value = -200

[State 521, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 5
V = 42
Value = 60

;--------------------弾出現
[State 521, Helper]
Type = Helper
Trigger1 = AnimElem = 5
SprPriority = 10
OwnPal = 1
PosType = P1
Pos = 20,-30
ID = 6020
StateNo = 6021
Name = "K-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 99

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -88

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 521, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 5
Value = S206, 3
Channel = 1

[State 521, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 5, >0
MoveType = I

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]屈射撃
;--------------------------------------------------
[StateDef 540]
Type = C
MoveType = A
Physics = C
Ctrl = 0
Anim = 540
SprPriority = 1

;--------------------霊力制御
[State 540, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -200

[State 540, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------弾出現
[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 540, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 30,-52
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

;--------------------効果音
[State 540, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S206, 2
Channel = 1

;--------------------終了
[State 540, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 4, >0
MoveType = I

[State 540, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット１　開始
;--------------------------------------------------
[Statedef 700]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 700
SprPriority = 1

;--------------------速度設定
[State 700, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.2
Y = 0.2

[State 700, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 700, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------諸数値初期化
[State 700, VarSet];ショット回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 8

;--------------------次へ
[State 700, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 701

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット１　射出
;--------------------------------------------------
[StateDef 701]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 701
SprPriority = 1

;--------------------速度設定
[State 701, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
Y = 0

[State 701, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------諸数値変化
[State 701, VarAdd];ショット回数
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------霊力制御
[State 701, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -(IfElse((PrevStateNo=StateNo), 10, 100))

[State 701, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 701, Helper]
Type = Helper
Trigger1 = Time = 0
SprPriority = 10
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6000
StateNo = 6002
Name = "P-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 701, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------次へ
[State 701, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger1 = Var(20) > 0
Trigger1 = Command = "holda"
Value = 701

[State 701, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 702

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット１　終了
;--------------------------------------------------
[StateDef 702]
Type = A
MoveType = I
Physics = A
Ctrl = 0
Anim = 702
SprPriority = 1

;--------------------終了
[State 702, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 14
Value = 41
Elem = 11

[State 702, ChangeState]
Type = ChangeState
Trigger1 = Time = 14
Trigger1 = Floor(Pos Y) < 0
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット２　開始
;--------------------------------------------------
[Statedef 705]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 705
SprPriority = 1

;--------------------速度設定
[State 705, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.2
Y = 0.2

[State 705, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 705, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------諸数値初期化
[State 705, VarSet];ショット回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 8

;--------------------次へ
[State 705, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 706

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット２　射出
;--------------------------------------------------
[StateDef 706]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 706
SprPriority = 1

;--------------------速度設定
[State 706, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
Y = 0

[State 706, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------諸数値変化
[State 706, VarAdd];ショット回数
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------霊力制御
[State 706, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -(IfElse((PrevStateNo=StateNo), 10, 100))

[State 706, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 706, Helper]
Type = Helper
Trigger1 = Time = 0
SprPriority = 10
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6000
StateNo = 6003
Name = "P-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -77

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 706, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------次へ
[State 706, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger1 = Var(20) > 0
Trigger1 = Command = "holda"
Value = 706

[State 706, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 707

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット２　終了
;--------------------------------------------------
[StateDef 707]
Type = A
MoveType = I
Physics = A
Ctrl = 0
Anim = 707
SprPriority = 1

;--------------------終了
[State 707, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 14
Value = 41
Elem = 11

[State 707, ChangeState]
Type = ChangeState
Trigger1 = Time = 14
Trigger1 = Floor(Pos Y) < 0
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴ショット１　開始
;--------------------------------------------------
[Statedef 720]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 720
SprPriority = 1

;--------------------速度設定
[State 720, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 720, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 720, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------次へ
[State 720, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 721

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴ショット１　終了
;--------------------------------------------------
[StateDef 721]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 721
SprPriority = 1

;--------------------速度設定
[State 721, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = -4
Y = -5

[State 721, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 721, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Y = 0

;--------------------霊力制御
[State 721, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -200

[State 721, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 721, Helper]
Type = Helper
Trigger1 = Time = 0
SprPriority = 10
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6020
StateNo = 6020
Name = "K-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -80

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 100

;--------------------効果音
[State 721, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 3
Channel = 1

;--------------------終了
[State 721, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time > 0
MoveType = I

[State 721, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 0

[State 721, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 32
Value = 41
Elem = 11

[State 721, ChangeState]
Type = ChangeState
Trigger1 = Time = 32
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴ショット２　開始
;--------------------------------------------------
[Statedef 725]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 725
SprPriority = 1

;--------------------速度設定
[State 725, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 725, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 725, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------次へ
[State 725, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 726

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴ショット２　終了
;--------------------------------------------------
[StateDef 726]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 726
SprPriority = 1

;--------------------速度設定
[State 726, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = -4
Y = -5

[State 726, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 726, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Y = 0

;--------------------霊力制御
[State 726, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -200

[State 726, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 726, Helper]
Type = Helper
Trigger1 = Time = 0
SprPriority = 10
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6020
StateNo = 6021
Name = "K-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 726, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 3
Channel = 1

;--------------------終了
[State 726, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time > 0
MoveType = I

[State 726, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 0

[State 726, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 32
Value = 41
Elem = 11

[State 726, ChangeState]
Type = ChangeState
Trigger1 = Time = 32
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃１　開始
;--------------------------------------------------
[Statedef 740]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 740
SprPriority = 1

;--------------------速度設定
[State 740, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 740, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 740, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------次へ
[State 740, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 741

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃１　終了
;--------------------------------------------------
[StateDef 741]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 741
SprPriority = 1

;--------------------速度設定
[State 741, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = -4/1.5
Y = -5

[State 741, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)/1.5

[State 741, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Y = 0

;--------------------霊力制御
[State 741, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -200

[State 741, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 741, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 15,-49
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 741, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------終了
[State 741, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time > 0
MoveType = I

[State 741, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 0

[State 741, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 32
Value = 41
Elem = 11

[State 741, ChangeState]
Type = ChangeState
Trigger1 = Time = 32
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃２　開始
;--------------------------------------------------
[Statedef 745]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 745
SprPriority = 1

;--------------------速度設定
[State 745, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 745, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 745, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0

;--------------------次へ
[State 745, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 746

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃２　終了
;--------------------------------------------------
[StateDef 746]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 746
SprPriority = 1

;--------------------速度設定
[State 746, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = -4/1.5
Y = -5

[State 746, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)/1.5

[State 746, PosAdd]
Type = PosSet
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Y = 0

;--------------------霊力制御
[State 746, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -200

[State 746, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------弾出現
[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6010
Name = "S-Shot"

[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6011
Name = "S-Shot"

[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6012
Name = "S-Shot"

[State 746, Helper]
Type = Helper
Trigger1 = Time = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 12,-36
ID = 6010
StateNo = 6013
Name = "S-Shot"

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -70

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 88

;--------------------効果音
[State 746, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 2
Channel = 1

;--------------------終了
[State 746, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time > 0
MoveType = I

[State 746, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 0

[State 746, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 32
Value = 41
Elem = 11

[State 746, ChangeState]
Type = ChangeState
Trigger1 = Time = 32
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]拳ショット　弾１　初期設定
;--------------------------------------------------
;各Varについて（St6000～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;
;------------------------------
[StateDef 6000]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6000, VarRandom];角度
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -150, 150

;--------------------速度設定
[State 6000, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  10*Cos(0.1*Var(1)*(Pi/180))
Y = -10*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6000, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6000, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6000, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6000, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]拳ショット　弾２　初期設定
;--------------------------------------------------
;各Varについて（St6000～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;
;------------------------------
[StateDef 6001]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6001, VarRandom];角度
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 50, 350

;--------------------速度設定
[State 6001, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  10*Cos(0.1*Var(1)*(Pi/180))
Y = -10*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6001, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6001, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6001, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6001, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]拳ショット　弾３　初期設定
;--------------------------------------------------
;各Varについて（St6000～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;
;------------------------------
[StateDef 6002]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6002, VarRandom];角度
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -100, 100

;--------------------速度設定
[State 6002, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  10*Cos(0.1*Var(1)*(Pi/180))
Y = -10*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6002, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6002, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6002, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6002, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]拳ショット　弾４　初期設定
;--------------------------------------------------
;各Varについて（St6000～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;
;------------------------------
[StateDef 6003]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6003, VarRandom];角度
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -100, -350

;--------------------速度設定
[State 6003, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  10*Cos(0.1*Var(1)*(Pi/180))
Y = -10*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6003, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6003, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6003, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6003, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]拳ショット　弾　攻撃
;--------------------------------------------------
;各Varについて（St6000～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6005]
Type = A
MoveType = A
Physics = N

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 6005, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 6005, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 6005, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 6005, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6005, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6009
IgnoreHitPause = 1


;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 6005, ParentVarSet];グレイズ音
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 6005, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Persistent = 0
Anim = 31600
ID = 31000
Pos = 10, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6005, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 6006

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 6005, HitDef]
Type = HitDef
Trigger1 = MoveType = A
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, NP
GuardFlag = MA
AnimType  = Midium
Air.AnimType = Back
;Priority = 1, Hit
Damage = Ceil(10*Parent,FVar(10)*Parent,FVar(11)), 1
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime  = 18
Guard.Dist = 45
Ground.Velocity = -7.5
Air.Velocity = -5,-4
P1SprPriority = 9
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(16*Parent,FVar(10))
HitOnce = 1
Guard.Kill = 0
GetPower = 10, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6005, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.98

[State 6005, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31010
ID = 31000
Pos = 10, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6005, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 10, 0
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6005, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 2

[State 6005, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------攻撃完了条件
[State 6005, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 6009

;========== 共通の処理 ==========

;--------------------消滅条件
[State 6005, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------毎フレーム処理
[State 6005, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6005, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6005, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 9

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]拳ショット　弾　無力状態
;--------------------------------------------------
;各Varについて（St6000～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;
;------------------------------
[StateDef 6006]
Type = A
MoveType = I
Physics = N

;--------------------復帰
[State 6006, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 6005

;--------------------消滅条件
[State 6006, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------相殺処理
[State 6006, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6006, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6009
IgnoreHitPause = 1

;--------------------毎フレーム処理
[State 6006, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6006, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6006, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 9

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]拳ショット　弾　消滅
;--------------------------------------------------
;各Varについて（St6000～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;
;------------------------------
[StateDef 6009]
Type = A
MoveType = I
Physics = N

;--------------------消滅条件
[State 6009, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(2) <= 0

;--------------------明度設定
[State 6009, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 6009, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = -26

[State 6009, VarSet]
Type = VarSet
Trigger1 = Var(2) < 0
V = 2
Value = 0

[State 6009, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------毎フレーム処理
[State 6009, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6009, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6009, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6009, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 9

[State 6009, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]射撃　弾１　初期設定
;--------------------------------------------------
;各Varについて（St6010～6013、6005～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	速度
;
;------------------------------
[StateDef 6010]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6010, VarRandom];角度１
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 340
V = 1
Range = -150, -75

[State 6010, VarRandom];角度２
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 345
V = 1
Range = 50, 125

[State 6010, VarRandom];角度３
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 540
V = 1
Range = 300, 375

[State 6010, VarRandom];角度４
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 741
V = 1
Range = -100, -50

[State 6010, VarRandom];角度５
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 746
V = 1
Range = -350, -300

[State 6010, VarRandom];速度
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 80, 120

;--------------------速度設定
[State 6010, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  0.1*Var(3)*Cos(0.1*Var(1)*(Pi/180))
Y = -0.1*Var(3)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6010, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6010, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6010, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6010, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]射撃　弾２　初期設定
;--------------------------------------------------
;各Varについて（St6010～6013、6005～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	速度
;
;------------------------------
[StateDef 6011]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6011, VarRandom];角度１
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 340
V = 1
Range = -75, 0

[State 6011, VarRandom];角度２
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 345
V = 1
Range = 125, 200

[State 6011, VarRandom];角度３
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 540
V = 1
Range = 375, 450

[State 6011, VarRandom];角度４
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 741
V = 1
Range = -50, 0

[State 6011, VarRandom];角度５
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 746
V = 1
Range = -300, -250

[State 6011, VarRandom];速度
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 80, 120

;--------------------速度設定
[State 6011, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  0.1*Var(3)*Cos(0.1*Var(1)*(Pi/180))
Y = -0.1*Var(3)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6011, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6011, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6011, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6011, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]射撃　弾３　初期設定
;--------------------------------------------------
;各Varについて（St6010～6013、6005～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	速度
;
;------------------------------
[StateDef 6012]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6012, VarRandom];角度１
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 340
V = 1
Range = 0, 75

[State 6012, VarRandom];角度２
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 345
V = 1
Range = 200, 275

[State 6012, VarRandom];角度３
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 540
V = 1
Range = 450, 525

[State 6012, VarRandom];角度４
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 741
V = 1
Range = 0, 50

[State 6012, VarRandom];角度５
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 746
V = 1
Range = -250, -200

[State 6012, VarRandom];速度
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 80, 120

;--------------------速度設定
[State 6012, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  0.1*Var(3)*Cos(0.1*Var(1)*(Pi/180))
Y = -0.1*Var(3)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6012, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6012, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6012, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6012, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]射撃　弾４　初期設定
;--------------------------------------------------
;各Varについて（St6010～6013、6005～6009共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	速度
;
;------------------------------
[StateDef 6013]
Type = A
MoveType = A
Physics = N
Anim = 6000
SprPriority = 9

;--------------------諸数値設定
[State 6013, VarRandom];角度１
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 340
V = 1
Range = 75, 150

[State 6013, VarRandom];角度２
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 345
V = 1
Range = 275, 350

[State 6013, VarRandom];角度３
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 540
V = 1
Range = 525, 600

[State 6013, VarRandom];角度４
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 741
V = 1
Range = 50, 100

[State 6013, VarRandom];角度５
Type = VarRandom
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 746
V = 1
Range = -200, -150

[State 6013, VarRandom];速度
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 80, 120

;--------------------速度設定
[State 6013, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  0.1*Var(3)*Cos(0.1*Var(1)*(Pi/180))
Y = -0.1*Var(3)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6013, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6005

;--------------------毎フレーム処理
[State 6013, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.5, 0.5

[State 6013, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6013, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]蹴ショット　弾１　初期設定
;--------------------------------------------------
;各Varについて（St6020～6021、6025～6029共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	輪発生タイミング
;
;------------------------------
[StateDef 6020]
Type = A
MoveType = A
Physics = N
Anim = 6020
SprPriority = 10

;--------------------諸数値設定
[State 6020, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6020, VarSet];輪発生タイミング
Type = VarSet
Trigger1 = Time >= 0
V = 3
Value = Time

;--------------------速度設定
[State 6020, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 12.5*cos(-0.1*Var(1)*(PI/180))
Y = 12.5*sin(-0.1*Var(1)*(PI/180))

;--------------------次へ
[State 6020, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6025

;--------------------毎フレーム処理
[State 6020, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 1.5, 1.5

[State 6020, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6020, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6020, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]蹴ショット　弾２　初期設定
;--------------------------------------------------
;各Varについて（St6020～6021、6025～6029共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	輪発生タイミング
;
;------------------------------
[StateDef 6021]
Type = A
MoveType = A
Physics = N
Anim = 6021
SprPriority = 10

;--------------------諸数値設定
[State 6021, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = -200

[State 6021, VarSet];輪発生タイミング
Type = VarSet
Trigger1 = Time >= 0
V = 3
Value = Time

;--------------------速度設定
[State 6021, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 12.5*cos(-0.1*Var(1)*(PI/180))
Y = 12.5*sin(-0.1*Var(1)*(PI/180))

;--------------------次へ
[State 6021, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6025

;--------------------毎フレーム処理
[State 6021, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 1.5, 1.5

[State 6021, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6021, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6021, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]蹴ショット　輪
;--------------------------------------------------
;各Varについて（St6024独自）
;  Var( 1)	弾の角度
;  Var( 3)	明度
; FVar( 1)	拡大率 X
; FVar( 2)	拡大率 Y
;
;------------------------------
[StateDef 6024]
Type = A
MoveType = I
Physics = N
Anim = 6025
SprPriority = 10

;--------------------諸数値設定
[State 6024, VarSet];弾の角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = Parent,Var(1)

;--------------------拡大率設定
[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.26

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 1
FV = 1
Value = 0.38

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 2
FV = 1
Value = 0.48

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 3
FV = 1
Value = 0.57

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 4
FV = 1
Value = 0.66

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 5
FV = 1
Value = 0.73

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 6
FV = 1
Value = 0.79

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 7
FV = 1
Value = 0.84

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 8
FV = 1
Value = 0.87

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 9
FV = 1
Value = 0.89

[State 6024, VarAdd] 
Type = VarAdd
Trigger1 = Time >= 10
FV = 1
Value = 0.01

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.5

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 1
FV = 2
Value = 0.75

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 2
FV = 2
Value = 0.94

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 3
FV = 2
Value = 1.13

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 4
FV = 2
Value = 1.29

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 5
FV = 2
Value = 1.42

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 6
FV = 2
Value = 1.55

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 7
FV = 2
Value = 1.64

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 8
FV = 2
Value = 1.72

[State 6024, VarSet] 
Type = VarSet
Trigger1 = Time = 9
FV = 2
Value = 1.76

[State 6024, VarAdd] 
Type = VarAdd
Trigger1 = Time >= 10
FV = 2
Value = 0.02

;--------------------毎フレーム処理
[State 6024, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.5*FVar(1), 0.5*FVar(2)

[State 6024, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6024, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;--------------------明度設定
[State 6024, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 6024, VarAdd]
Type = VarAdd
Trigger1 = Time >= 9
V = 3
Value = -30

[State 6024, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

[State 6024, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

;--------------------消滅条件
[State 6024, DestroySelf]
Type = DestroySelf
Trigger1 = Var(3) <= 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]蹴ショット　弾　攻撃
;--------------------------------------------------
;各Varについて（St6020～6021、6025～6029共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	輪発生タイミング
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6025]
Type = A
MoveType = A
Physics = N

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 6025, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 6025, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 6025, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 6025, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6025, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6026
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 6025, ParentVarSet];グレイズ音
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 35+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 6025, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 35+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Persistent = 0
Anim = 31600
ID = 31000
Pos = 30, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6025, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 35+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 6026

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 6025, HitDef]
Type = HitDef
Trigger1 = MoveType = A
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, NP
GuardFlag = MA
AnimType  = Midium
Air.AnimType = Back
;Priority = 2, Hit
Damage = Ceil(60*Parent,FVar(10)*Parent,FVar(11)), 6
PauseTime = 0, 10
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 24
Guard.Dist = 70
Ground.Velocity = -6, -3.5
Guard.Velocity = -6
Air.Velocity = -6,-3.5
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*Parent,FVar(10))
HitOnce = 1
Guard.Kill = 0
GetPower = 80, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6025, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.85

[State 6025, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 30, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6025, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 30, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6025, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 30, 0
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6025, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 30, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6025, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 6025, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------攻撃状態完了
[State 6025, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 6029

;========== 共通の処理 ==========

;--------------------消滅条件
[State 6025, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------毎フレーム処理
[State 6025, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 1.5, 1.5

[State 6025, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
IgnoreHitPause = 1

[State 6025, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6025, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

[State 6025, Helper];輪
Type = Helper
Trigger1 = Var(3)%5 = 3
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6024
StateNo = 6024
Name = "Circle"

[State 6025, VarAdd] 
Type = VarAdd
Trigger1 = 1
V = 3
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]蹴ショット　弾　無力状態
;--------------------------------------------------
;各Varについて（St6020～6021、6025～6029共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	輪発生タイミング
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6026]
Type = A
MoveType = I
Physics = N

;--------------------復帰
[State 6026, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 6025

;--------------------消滅条件
[State 6026, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------相殺処理
[State 6026, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6026, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6026
IgnoreHitPause = 1

;--------------------毎フレーム処理
[State 6026, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 1.5, 1.5

[State 6026, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6026, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6026, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

[State 6026, Helper];輪ヘルパー
Type = Helper
Trigger1 = Var(3)%5 = 3
OwnPal = 1
PosType = P1
Pos = 0,0
ID = 6024
StateNo = 6024
Name = "Circle"

[State 6026, VarAdd] 
Type = VarAdd
Trigger1 = 1
V = 3
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]蹴ショット　弾　消滅
;--------------------------------------------------
;各Varについて（St6020～6021、6025～6029共通）
;  Var( 1)	角度
;  Var( 2)	明度
;  Var( 3)	輪発生タイミング
;
;------------------------------
[StateDef 6029]
Type = A
MoveType = I
Physics = N

;--------------------消滅条件
[State 6029, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 0
Trigger1 = Var(2) <= 0
Trigger1 = Var(3)%5 != 3

;--------------------明度設定
[State 6029, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 6029, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = -26

[State 6029, VarSet]
Type = VarSet
Trigger1 = Var(2) < 0
V = 2
Value = 0

[State 6029, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------毎フレーム処理
[State 6029, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 1.5, 1.5

[State 6029, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6029, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6029, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

[State 6029, Helper];輪ヘルパー
Type = Helper
Trigger1 = Var(3)%5 = 3
OwnPal = 1
PosType = P1
Pos = 0,0
ID = 6024
StateNo = 6024
Name = "Circle"

[State 6029, VarAdd] 
Type = VarAdd
Trigger1 = 1
V = 3
Value = 1

[State 6029, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]屈拳ショット　弾　初期設定
;--------------------------------------------------
;各Varについて（St6030～6039共通）
;  Var( 1)	Time
;
;------------------------------
[StateDef 6030]
Type = A
MoveType = A
Physics = N
Anim = 6030
SprPriority = 1

;--------------------諸数値設定
[State 6030, VarSet]
Type = VarSet
Trigger1 = 1
V = 1
Value = Time

;--------------------速度設定
[State 6030, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 9

;--------------------次へ
[State 6030, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6035

;--------------------毎フレーム処理
[State 6030, Explod]
Type = Explod
Trigger1 = Var(1)%5 = 0
IgnoreHitPause = 0
Anim = 6031
ID = 6030
Pos = 40, 0
PosType = P1
SuperMove = 0
SprPriority = 10
OwnPal = 1

[State 6030, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]屈拳ショット　弾　攻撃
;--------------------------------------------------
;各Varについて（St6030～6039共通）
;  Var( 1)	Time
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6035]
Type = A
MoveType = A
Physics = N

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 6035, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 6035, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 6035, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 6035, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6035, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6038
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 6035, ParentVarSet];グレイズ音
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-22-(EnemyNear,Const(Size.Ground.Front)), 22+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-22, 22-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 6035, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-22-(EnemyNear,Const(Size.Ground.Front)), 22+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-22, 22-(EnemyNear,Const(Size.Head.Pos.Y))]
Persistent = 0
Anim = 31600
ID = 31000
Pos = 20, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6035, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-22-(EnemyNear,Const(Size.Ground.Front)), 22+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-22, 22-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 6036

;========== 攻撃時の処理 ==========

;------------------------------攻撃設定
[State 6035, HitDef]
Type = HitDef
Trigger1 = MoveType = A
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, NP
GuardFlag = MA
AnimType  = Midium
Air.AnimType = Back
;Priority = 1, Hit
Damage = Ceil(20*Parent,FVar(10)*Parent,FVar(11)), 2
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 24
Guard.Dist = 55
Ground.Velocity = -6, -3.5
Guard.Velocity = -8
Air.Velocity = -6, -3.5
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*Parent,FVar(10))
HitOnce = 1
Guard.Kill = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
GetPower = 20, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 6035, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.93

[State 6265, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31010
ID = 31000
Pos = 20, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6265, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 20, 0
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6035, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 6035, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------攻撃完了条件
[State 6035, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 6036

;========== 共通の処理 ==========

;--------------------消滅条件
[State 6035, ChangeState]
Type = ChangeState
Trigger1 = Var(1) > 52
Value = 6038

;--------------------消滅条件
[State 6035, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 6039

;--------------------毎フレーム処理
[State 6035, Explod]
Type = Explod
Trigger1 = Var(1) <= 35
Trigger1 = Var(1)%5 = 0
IgnoreHitPause = 0
Anim = 6031
ID = 6030
Pos = IfElse(Vel X>0,Floor(Vel X*2.5),0), 0
PosType = P1
SuperMove = 0
SprPriority = 10
OwnPal = 1

[State 6035, VelAdd]
Type = VelAdd
Trigger1 = Vel X > 0
X = -0.2

[State 6035, VelAdd]
Type = VelSet
Trigger1 = Vel X < 0
X = 0

[State 6035, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]屈拳ショット　弾　無力状態
;--------------------------------------------------
;各Varについて（St6030～6039共通）
;  Var( 1)	Time
;
;------------------------------
[StateDef 6036]
Type = A
MoveType = I
Physics = N

;--------------------復帰
[State 6036, ChangeState]
Type = ChangeState
Trigger1 = Time >= 5
Value = 6035

;--------------------消滅条件
[State 6036, ChangeState]
Type = ChangeState
Trigger1 = Var(1) > 52
Value = 6038

[State 6036, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 6039

;--------------------相殺処理
[State 6036, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6036, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6038
IgnoreHitPause = 1

;--------------------毎フレーム処理
[State 6036, Explod]
Type = Explod
Trigger1 = Var(1) <= 35
Trigger1 = Var(1)%5 = 0
IgnoreHitPause = 0
Anim = 6031
ID = 6030
Pos = IfElse(Vel X>0,Floor(Vel X*2.5),0), 0
PosType = P1
SuperMove = 0
SprPriority = 10
OwnPal = 1

[State 6036, VelAdd]
Type = VelAdd
Trigger1 = Vel X > 0
X = -0.2

[State 6036, VelAdd]
Type = VelSet
Trigger1 = Vel X < 0
X = 0

[State 6036, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]屈拳ショット　弾　消滅
;--------------------------------------------------
;各Varについて（St6030～6039共通）
;  Var( 1)	Time
;
;------------------------------
[StateDef 6038]
Type = A
MoveType = I
Physics = N

;--------------------消滅条件
[State 6038, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) > 70

;--------------------毎フレーム処理
[State 6038, VelAdd]
Type = VelAdd
Trigger1 = Vel X > 0
X = -0.2

[State 6038, VelAdd]
Type = VelSet
Trigger1 = Vel X < 0
X = 0

[State 6038, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 6038, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]屈拳ショット　弾　本体被弾消滅
;--------------------------------------------------
;各Varについて（St6030～6039共通）
;  Var( 1)	Time
;
;------------------------------
[StateDef 6039]
Type = A
MoveType = I
Physics = N

;--------------------消滅条件
[State 6039, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 0

;--------------------エフェクト消去
[State 6039, RemoveExplod]
Type = RemoveExplod
Trigger1 = Time = 0
Trigger1 = NumExplod(6031) > 0
ID = 6031

;--------------------毎フレーム処理
[State 6039, VelAdd]
Type = VelAdd
Trigger1 = Vel X > 0
X = -0.2

[State 6039, VelAdd]
Type = VelSet
Trigger1 = Vel X < 0
X = 0

[State 6039, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]EX射撃　弾１　初期設定
;--------------------------------------------------
;各Varについて（St6060～6069共通）
;  Var( 1)	アニメNo
;  Var( 2)	角度
;  Var( 3)	明度
;
;------------------------------
[StateDef 6060]
Type = A
MoveType = A
Physics = N
Anim = 6060
SprPriority = 9

;--------------------諸数値設定
[State 6060, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = Root,Var(20)

[State 6060, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 4*(Var(1)-3)

[State 6060, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6060+Var(1)

;--------------------速度設定
[State 6060, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  8*Cos(Var(2)*(Pi/180))
Y = -8*Sin(Var(2)*(Pi/180))

;--------------------次へ
[State 6060, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6065

;--------------------毎フレーム処理
[State 6060, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = Var(2)
Scale = 0.5, 0.5

[State 6060, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6060, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]EX射撃　弾２　初期設定
;--------------------------------------------------
;各Varについて（St6060～6069共通）
;  Var( 1)	アニメNo
;  Var( 2)	角度
;  Var( 3)	明度
;
;------------------------------
[StateDef 6061]
Type = A
MoveType = A
Physics = N
Anim = 6060
SprPriority = 9

;--------------------諸数値設定
[State 6061, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = Root,Var(20)

[State 6061, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 30+6*(Var(1)-3)

[State 6061, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6060+Var(1)

;--------------------速度設定
[State 6061, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  8*Cos(Var(2)*(Pi/180))
Y = -8*Sin(Var(2)*(Pi/180))

;--------------------次へ
[State 6061, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6065

;--------------------毎フレーム処理
[State 6061, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = Var(2)
Scale = 0.5, 0.5

[State 6061, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6061, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]EX射撃　弾３　初期設定
;--------------------------------------------------
;各Varについて（St6060～6069共通）
;  Var( 1)	アニメNo
;  Var( 2)	角度
;  Var( 3)	明度
;
;------------------------------
[StateDef 6062]
Type = A
MoveType = A
Physics = N
Anim = 6060
SprPriority = 9

;--------------------諸数値設定
[State 6062, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = Root,Var(20)

[State 6062, VarSet];角度
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 60+8*(Var(1)-3)

[State 6062, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6060+Var(1)

;--------------------速度設定
[State 6062, VelSet]
Type = VelSet
Trigger1 = Time = 1
X =  8*Cos(Var(2)*(Pi/180))
Y = -8*Sin(Var(2)*(Pi/180))

;--------------------次へ
[State 6062, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6065

;--------------------毎フレーム処理
[State 6062, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = Var(2)
Scale = 0.5, 0.5

[State 6062, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6062, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]EX射撃　弾　攻撃＆グレイズ
;--------------------------------------------------
;各Varについて（St6060～6069共通）
;  Var( 1)	アニメNo
;  Var( 2)	角度
;  Var( 3)	明度
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6065]
Type = A
MoveType = A
Physics = N

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 6065, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 6065, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 6065, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;========== グレイズ時の処理 ==========

;--------------------相殺設定
[State 6065, NotHitBy]
Type = NotHitBy
Trigger1 = MoveType = I
IgnoreHitPause = 1
Value = SCA

;--------------------グレイズ処理条件
[State 6065, ParentVarSet];グレイズ音
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-3-(EnemyNear,Const(Size.Ground.Front)), 12+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-2, 2-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 6065, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumExplod(31000) < 10
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-3-(EnemyNear,Const(Size.Ground.Front)), 12+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-2, 2-(EnemyNear,Const(Size.Head.Pos.Y))]
Persistent = 0
Anim = 31600
ID = 31000
Pos = 10, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6065, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-3-(EnemyNear,Const(Size.Ground.Front)), 12+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-2, 2-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 6067

;========== 攻撃時の処理 ==========

;--------------------相殺設定
[State 6065, HitBy]
Type = HitBy
Trigger1 = MoveType = A
IgnoreHitPause = 1
Value = SCA, NP, SP

[State 6065, HitOverride]
Type = HitOverride
Trigger1 = MoveType = A
IgnoreHitPause = 1
Attr = SCA, NP, SP
StateNo = 6069
Time = 1

;--------------------攻撃設定
[State 6065, HitDef]
Type = HitDef
Trigger1 = MoveType = A
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, NP
GuardFlag = MA
AnimType  = Midium
Air.AnimType = Back
;Priority = 1, Hit
Damage = Ceil(10*Parent,FVar(10)), 1
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime  = 18
Guard.Dist = 45
Ground.Velocity = -7.5
Air.Velocity = -5,-4
P1SprPriority = 9
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(16*Parent,FVar(10))
HitOnce = 1
Guard.Kill = 0
GetPower = 10, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6065, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit = 1
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.98

[State 6065, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit = 1
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31010
ID = 31000
Pos = 10, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6065, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 10, 0
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6065, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit = 1
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 2

[State 6065, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------攻撃完了条件
[State 6065, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveHit = 1
Trigger2 = MoveGuarded
Value = 6069

;========== 共通処理 ==========

;--------------------消滅条件
[State 6065, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------毎フレーム処理
[State 6065, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = Var(2)
Scale = 0.5, 0.5

[State 6065, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6065, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 9

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]EX射撃　弾　無力状態
;--------------------------------------------------
;各Varについて（St6060～6069共通）
;  Var( 1)	アニメNo
;  Var( 2)	角度
;  Var( 3)	明度
;
;------------------------------
[StateDef 6067]
Type = A
MoveType = I
Physics = N

;--------------------復帰
[State 6067, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 6065

;--------------------消滅条件
[State 6067, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------毎フレーム処理
[State 6067, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = Var(2)
Scale = 0.5, 0.5

[State 6067, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6067, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 9

[State 6067, NotHitBy]
Type = NotHitBy
Trigger1 = 1
IgnoreHitPause = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]EX射撃　弾　消滅
;--------------------------------------------------
;各Varについて（St6060～6069共通）
;  Var( 1)	アニメNo
;  Var( 2)	角度
;  Var( 3)	明度
;
;------------------------------
[StateDef 6069]
Type = A
MoveType = I
Physics = N

;--------------------消滅条件
[State 6069, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(3) <= 0

;--------------------明度設定
[State 6069, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 6069, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -26

[State 6069, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

[State 6069, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

;--------------------毎フレーム処理
[State 6069, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6069, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = Var(2)
Scale = 0.5, 0.5

[State 6069, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6069, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 9

[State 6069, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
