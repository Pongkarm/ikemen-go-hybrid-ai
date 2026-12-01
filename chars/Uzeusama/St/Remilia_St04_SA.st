
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードウォークＡ　開始
;--------------------------------------------------
[StateDef 1000]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1000
SprPriority = 1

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

;--------------------
;グレイズ技多重ステートへ移行
[State 1000, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1000, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードウォークＡ　終了
;--------------------------------------------------
[StateDef 1001]
Type = S
MoveType = A
Physics = S
Anim = 1001
SprPriority = 1
MoveHitPersist = 1

;--------------------終了
[State 1001, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードウォークＢ　開始
;--------------------------------------------------
[StateDef 1010]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1010
SprPriority = 1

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

;--------------------
;グレイズ技多重ステートへ移行
[State 1010, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1010, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードウォークＢ　連続
;--------------------------------------------------
[StateDef 1011]
Type = S
MoveType = A
Physics = S
Anim = 1011
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1011, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1011, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードウォークＢ　終了
;--------------------------------------------------
[StateDef 1012]
Type = S
MoveType = A
Physics = S
Anim = 1001
SprPriority = 1
MoveHitPersist = 1

;--------------------終了
[State 1012, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードクレイドルＡ　開始
;--------------------------------------------------
[StateDef 1020]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1020
SprPriority = 1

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

;--------------------速度設定
[State 1020, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------無敵化
[State 1020, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value = , AA, AT
Time = 13

;--------------------次へ
[State 1020, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 1021

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードクレイドルＡ　攻撃
;--------------------------------------------------
[StateDef 1021]
Type = A
MoveType = A
Physics = N
Anim = 1021

;--------------------速度設定
[State 1021, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 2
Y = -3

;--------------------効果音
[State 1021, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 4

[State 1021, Helper];高速ジャンプエフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30000
StateNo = 30000
Name = " "

[State 1021, Explod]
Type = Explod
Trigger1 = Time = 0
Persistent = 0
IgnoreHitPause = 0
Anim = 6220
ID = 6220
Pos = 0, 0
PosType = P1
BindTime = -1
SuperMove = 0
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

;--------------------攻撃設定
[State 1021, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
;Trigger1 = AnimElem = 2, >=0
Attr = A, NA
Damage = Ceil(75*FVar(10)), 15
AnimType = Hard
Air.AnimType = Back
GuardFlag = MA
Guard.Dist = 70
Priority = 5, Hit
PauseTime = 10, 10
SparkXY = 0, -50
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 24+(24*Var(35))
Ground.HitTime  = 24+(24*Var(35))
Ground.Velocity = -3-(2*Var(35)),-8-(2*Var(35))
Guard.Velocity = -3
Air.Velocity = -3-(2*Var(35)),-8-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 1021, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 1021, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 30, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 1021, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 30, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 1021, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 30, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 1021, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 30, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

;--------------------カウンターヒット判定
[State 1021, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 1021, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 1021, Helper];カウンターヒットエフェクト
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 30, -50
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 1021, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------次へ
[State 1021, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 1022

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードクレイドルＡ　終了
;--------------------------------------------------
[StateDef 1022]
Type = A
MoveType = I
Physics = N
Anim = 1022

;--------------------速度設定
[State 1022, VelAdd]
Type = VelAdd
Trigger1 = Time > 1
Y = 0.38

;--------------------次へ
[State 1022, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 1023

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードクレイドル　着地
;--------------------------------------------------
[StateDef 1023]
Type = C
MoveType = A
Physics = C
Anim = 1023
SprPriority = 1

;--------------------速度設定
[State 1023, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 1023, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------終了
[State 1023, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードクレイドルＢ　開始
;--------------------------------------------------
[StateDef 1030]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1020
SprPriority = 1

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

;--------------------速度設定
[State 1030, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------無敵化
[State 1030, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value = , AA, AT
Time = 17

;--------------------次へ
[State 1030, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 1031

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードクレイドルＢ　攻撃
;--------------------------------------------------
[StateDef 1031]
Type = A
MoveType = A
Physics = N
Anim = 1031

;--------------------速度設定
[State 1031, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 6
Y = -4

;--------------------効果音
[State 1031, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 4

[State 1031, Helper];高速ジャンプエフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30000
StateNo = 30000
Name = " "

[State 1031, Explod]
Type = Explod
Trigger1 = Time = 0
Persistent = 0
IgnoreHitPause = 0
Anim = 6230
ID = 6230
Pos = 0, 0
PosType = P1
BindTime = -1
SuperMove = 0
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

;--------------------攻撃設定
[State 1031, HitDef]
Type = HitDef
Trigger1 = Var(34)
;Trigger1 = AnimElem = 2, >=0
Persistent = 0
Attr = A, NA
Damage = Ceil(110*FVar(10)), 15
AnimType = Hard
Air.AnimType = Back
GuardFlag = MA
Guard.Dist = 80
Priority = 5, Hit
PauseTime = 10, 10
SparkXY = -10, -50
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 24
Ground.Velocity = -5,-8
Guard.Velocity = -5
Air.Velocity = -5,-8
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))
Guard.Kill = 0
GetPower = 80, 80
GivePower = 0, 40

;--------------------ヒット後処理
[State 1031, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 1031, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 30, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 1031, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 30, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 1031, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 30, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 1031, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 30, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

;--------------------次へ
[State 1031, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 1032

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードクレイドルＢ　終了
;--------------------------------------------------
[StateDef 1032]
Type = A
MoveType = I
Physics = N
Anim = 1022

;--------------------速度設定資料
;Time4-5	5.5 3.5
;Time6-7	5.0 2.5
;Time8-9	5.0 2.0
;Time10-11	4.5 2.0
;Time12-13	4.0 1.5
;Time14-15	4.0 1.0

;上がった距離	80
;落ちるまで	46F

;--------------------速度設定
[State 1032, VelMul]
Type = VelMul
Trigger1 = Time > 3
Trigger1 = Vel X > 1.5
X = 0.95

[State 1032, VelAdd]
Type = VelAdd
Trigger1 = Time > 3
Y = 0.3

;--------------------次へ
[State 1032, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 1023

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアローＡ　開始
;--------------------------------------------------
[StateDef 1040]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 40
SprPriority = 1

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

;--------------------諸数値初期化
[State 1040, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 1

[State 1040, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 21
Value = 0

;--------------------速度設定
[State 1040, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------次へ
[State 1040, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 1043

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアローＢ　開始
;--------------------------------------------------
[StateDef 1041]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 40
SprPriority = 1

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

;--------------------諸数値初期化
[State 1041, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 2

[State 1041, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 21
Value = 0

;--------------------速度設定
[State 1041, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------次へ
[State 1041, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 1043

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアローＣ　開始
;--------------------------------------------------
[StateDef 1042]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 40
SprPriority = 1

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

;--------------------諸数値初期化
[State 1042, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 3

[State 1042, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 21
Value = 0

;--------------------速度設定
[State 1042, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------次へ
[State 1042, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 1043

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアロー　ジャンプ準備
;--------------------------------------------------
[StateDef 1043]
Type = U
MoveType = U
Physics = U

;--------------------
;グレイズ技多重ステートへ移行
[State 1043, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1043, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアロー　ジャンプ
;--------------------------------------------------
[StateDef 1044]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1040
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1044, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1044, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアロー　壁に掴まり
;--------------------------------------------------
[StateDef 1045]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1041
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1045, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1045, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアロー　攻撃
;--------------------------------------------------
[StateDef 1046]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1042
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1046, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1046, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアロー　跳ね返り
;--------------------------------------------------
[StateDef 1048]
Type = A
MoveType = I
Physics = A
Ctrl = 0
Anim = 43
SprPriority = 0

;--------------------速度設定
[State 1048, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = -2.5
Y = -7

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードアロー　着地
;--------------------------------------------------
[StateDef 1049]
Type = C
MoveType = I
Physics = C
Ctrl = 0
Anim = 1043
SprPriority = 0
MoveHitPersist = 1

;--------------------速度設定
[State 1049, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.2

[State 1049, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 1049, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------終了
[State 1049, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]サーヴァントフライヤー
;--------------------------------------------------
[StateDef 1060]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1060
SprPriority = 1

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

;--------------------速度設定
[State 1060, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;キャンセル可能
Trigger1 = Time = 35;20

;--------------------霊力制御
[State 1060, VarAdd];霊力消費
Type = VarAdd
TriggerAll = PalNo != [11,12]
TriggerAll = Var(41) = 0
Trigger1 = Time = 20
Trigger2 = Time = 35
V = 40
Value = -60

[State 1060, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(41) = 0
Trigger1 = Time = 20
Trigger2 = Time = 35
V = 42
Value = 60

;--------------------魔方陣出現
[State 1060, Helper]
Type = Helper
Trigger1 = Time = 19
StateNo = 6260
ID = 6260
Pos = 0, 0
PosType = P1
SprPriority = 10
OwnPal = 1
Name = "ServantFlyer"

;--------------------弾出現
[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6261
ID = 6261
Pos = 42, -59
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6261
ID = 6261
Pos = 42, -48
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6261
ID = 6261
Pos = 21, -63
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6261
ID = 6261
Pos = 21, -44
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6262
ID = 6261
Pos = 52, -31
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6262
ID = 6261
Pos = 52, -79
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6262
ID = 6261
Pos = -8, -27
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

[State 1060, Helper]
Type = Helper
Trigger1 = Time = 20
StateNo = 6262
ID = 6261
Pos = -8, -83
PosType = P1
OwnPal = 1
Name = "ServantFlyer"

;--------------------終了
[State 1060, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＡ　一撃目
;--------------------------------------------------
[StateDef 1100]
Type = C
MoveType = A
Physics = C
Ctrl = 0
Anim = 1100
SprPriority = 1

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

;--------------------
;グレイズ技多重ステートへ移行
[State 1100, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1100, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＡ　一撃目終了
;--------------------------------------------------
[StateDef 1101]
Type = C
MoveType = I
Physics = C
Ctrl = 0
SprPriority = 1

;--------------------次へ
[State 1101, ChangeState]
Type = ChangeState
TriggerAll = AnimElem = 5, >=0
TriggerAll = AnimElem = 5, <=15
Trigger1 = Command = "236B"
Trigger2 = Var(20) = 1
Trigger3 = Var(49) = 1
Trigger3 = AnimElem = 5, =2
Trigger4 = AnimElem = 5, =15
Value = 1102

[State 1101, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＡ　二撃目
;--------------------------------------------------
[StateDef 1102]
Type = S
MoveType = A
Physics = S
Anim = 1101
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1102, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1102, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＡ　二撃目終了
;--------------------------------------------------
[StateDef 1103]
Type = S
MoveType = I
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------次へ
[State 1103, ChangeState]
Type = ChangeState
TriggerAll = AnimElem = 5, >=0
TriggerAll = AnimElem = 5, <=15
Trigger1 = Command = "236B"
Trigger2 = Var(20) = 1
Trigger3 = Var(49) = 1
Trigger3 = AnimElem = 5, =2
Trigger4 = AnimElem = 5, =15
Value = 1104

[State 1103, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＡ　三撃目
;--------------------------------------------------
[StateDef 1104]
Type = C
MoveType = A
Physics = C
Ctrl = 0
Anim = 1102
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1104, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1104, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＡ　三撃目終了
;--------------------------------------------------
[StateDef 1105]
Type = C
MoveType = I
Physics = C
Ctrl = 0
SprPriority = 1

;--------------------次へ
[State 1105, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＢ　一撃目
;--------------------------------------------------
[StateDef 1110]
Type = C
MoveType = A
Physics = C
Ctrl = 0
Anim = 1110
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1110, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1110, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＢ　一撃目終了
;--------------------------------------------------
[StateDef 1111]
Type = C
MoveType = I
Physics = C
Ctrl = 0
SprPriority = 1

;--------------------次へ
[State 1111, ChangeState]
Type = ChangeState
TriggerAll = AnimElem = 5, >=0
TriggerAll = AnimElem = 5, <=15
Trigger1 = Command = "236B"
Trigger2 = Var(20) = 1
Trigger3 = Var(49) = 1
Trigger3 = AnimElem = 5, =2
Trigger4 = AnimElem = 5, =15
Value = 1112

[State 1111, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＢ　二撃目
;--------------------------------------------------
[StateDef 1112]
Type = S
MoveType = A
Physics = S
Anim = 1111
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1112, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1112, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＢ　二撃目終了
;--------------------------------------------------
[StateDef 1113]
Type = S
MoveType = I
Physics = S
Ctrl = 0
SprPriority = 1

[State 1113, ChangeState]
Type = ChangeState
TriggerAll = AnimElem = 5, >=0
TriggerAll = AnimElem = 5, <=15
Trigger1 = Command = "236B"
Trigger2 = Var(20) = 1
Trigger3 = Var(49) = 1
Trigger3 = AnimElem = 5, =2
Trigger4 = AnimElem = 5, =15
Value = 1114

[State 1113, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＢ　三撃目
;--------------------------------------------------
[StateDef 1114]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1112
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1114, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1114, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードステップＢ　三撃目終了
;--------------------------------------------------
[StateDef 1115]
Type = S
MoveType = I
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------次へ
[State 1115, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レプリカントサーヴァントＡ
;--------------------------------------------------
[StateDef 1120]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1120
VelSet = 0, 0
SprPriority = 1

;--------------------効果音
[State 1120, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2, =5
Value = S300, 10

;--------------------霧エフェクトの表示
[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Persistent = 0
Anim = 6320
ID = 6320
Pos = 65, 10
PosType = P1
SuperMove = 0
Scale = 0.5, 0.8
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Persistent = 0
Anim = 6320
ID = 6320
Pos = 55, -90
PosType = P1
Facing = -1
VFacing = -1
SuperMove = 0
Scale = 0.6, 0.8
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Persistent = 0
Anim = 6321
ID = 6321
Pos = 65, 10
PosType = P1
SuperMove = 0
Scale = 0.5, 0.8
SprPriority = 10
OwnPal = 1

[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Persistent = 0
Anim = 6321
ID = 6321
Pos = 55, -90
PosType = P1
Facing = -1
VFacing = -1
SuperMove = 0
Scale = 0.6, 0.8
SprPriority = 10
OwnPal = 1

;--------------------ヘルパーの表示
[State 1120, Helper]
Type = Helper
Trigger1 = AnimElem = 5
SprPriority = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 60, 0
ID = 6330
StateNo = 6325
Name = "RS-Sakuya"

;--------------------終了
[State 1120, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レプリカントサーヴァントＢ
;--------------------------------------------------
[StateDef 1121]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1120
VelSet = 0, 0
SprPriority = 1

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
[State 1121, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2, =5
Value = S300, 10

;--------------------霧エフェクトの表示
[State 1121, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Persistent = 0
Anim = 6320
ID = 6320
Pos = 65, 10
PosType = P1
SuperMove = 0
Scale = 0.5, 0.8
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

[State 1121, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Persistent = 0
Anim = 6320
ID = 6320
Pos = 55, -90
PosType = P1
Facing = -1
VFacing = -1
SuperMove = 0
Scale = 0.6, 0.8
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

[State 1121, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Persistent = 0
Anim = 6321
ID = 6321
Pos = 65, 10
PosType = P1
SuperMove = 0
Scale = 0.5, 0.8
SprPriority = 10
OwnPal = 1

[State 1121, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Persistent = 0
Anim = 6321
ID = 6321
Pos = 55, -90
PosType = P1
Facing = -1
VFacing = -1
SuperMove = 0
Scale = 0.6, 0.8
SprPriority = 10
OwnPal = 1

;--------------------ヘルパーの表示
[State 1121, Helper]
Type = Helper
Trigger1 = AnimElem = 5
SprPriority = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 60, 0
ID = 6330
StateNo = 6330
Name = "RS-Meirin"

;--------------------終了
[State 1121, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レプリカントサーヴァントＣ
;--------------------------------------------------
[StateDef 1122]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1120
VelSet = 0, 0
SprPriority = 1

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 100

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
[State 1122, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2, =5
Value = S300, 10

;--------------------霧エフェクトの表示
[State 1122, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Persistent = 0
Anim = 6320
ID = 6320
Pos = 65, 10
PosType = P1
SuperMove = 0
Scale = 0.5, 0.8
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

[State 1122, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Persistent = 0
Anim = 6320
ID = 6320
Pos = 55, -90
PosType = P1
Facing = -1
VFacing = -1
SuperMove = 0
Scale = 0.6, 0.8
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

[State 1122, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Persistent = 0
Anim = 6321
ID = 6321
Pos = 65, 10
PosType = P1
SuperMove = 0
Scale = 0.5, 0.8
SprPriority = 10
OwnPal = 1

[State 1122, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Persistent = 0
Anim = 6321
ID = 6321
Pos = 55, -90
PosType = P1
Facing = -1
VFacing = -1
SuperMove = 0
Scale = 0.6, 0.8
SprPriority = 10
OwnPal = 1

;--------------------ヘルパーの表示
[State 1122, Helper]
Type = Helper
Trigger1 = AnimElem = 5
SprPriority = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 60, 0
ID = 6330
StateNo = 6335
Name = "RS-Patchouli"

;--------------------終了
[State 1122, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット地上Ａ　開始
;--------------------------------------------------
[StateDef 1140]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1140
SprPriority = 1

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 100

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

;--------------------
;グレイズ技多重ステートへ移行
[State 1140, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1140, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット地上Ａ　攻撃
;--------------------------------------------------
[StateDef 1141]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1141
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1141, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1141, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット地上Ａ　終了
;--------------------------------------------------
[StateDef 1142]
Type = A
MoveType = I
Physics = N
Ctrl = 0
SprPriority = 0
MoveHitPersist = 1

[State 1142, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 1022
Elem = 2

;--------------------すり抜け処理
[State 1142, PlayerPush]
Type = PlayerPush
Trigger1 = 1;MoveHit
Value = 0

;--------------------速度設定
[State 1142, VelMul]
Type = VelMul
Trigger1 = Vel X > 1
X = 0.90

[State 1142, VelMul]
Type = VelMul
Trigger1 = Time = 0
Y = 0.4

[State 1142, VelAdd]
Type = VelAdd
Trigger1 = Time > 8
Y = 0.3

;--------------------次へ
[State 1142, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 1023

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット地上Ｂ　開始
;--------------------------------------------------
[StateDef 1145]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1140
SprPriority = 1

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -30

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -70

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------
;グレイズ技多重ステートへ移行
[State 1145, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1145, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット地上Ｂ　攻撃
;--------------------------------------------------
[StateDef 1146]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1141
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1146, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1146, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット空中Ａ　開始
;--------------------------------------------------
[StateDef 1150]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1150
SprPriority = 1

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

;--------------------
;グレイズ技多重ステートへ移行
[State 1150, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1150, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット空中Ａ　攻撃
;--------------------------------------------------
[StateDef 1151]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1151
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1151, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1151, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット空中Ｂ　開始
;--------------------------------------------------
[StateDef 1155]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1150
SprPriority = 1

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

;--------------------
;グレイズ技多重ステートへ移行
[State 1155, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1155, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードバレット空中Ｂ　攻撃
;--------------------------------------------------
[StateDef 1156]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 1151
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 1156, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 1156, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンロードレイ
;--------------------------------------------------
[StateDef 1160]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 1160
VelSet = 0, 0
SprPriority = 1

;--------------------霊力制御
[State 1160, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 40
Value = -250

[State 1160, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = AnimElem = 6
V = 42
Value = 60

;--------------------効果音
[State 1160, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S207, 2

;--------------------弾出現
[State 1160, Helper]
Type = Helper
Trigger1 = AnimElem = 6
SprPriority = 10
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 25,-50
ID = 6364
StateNo = 6364
Name = "DemonLordRay"

;--------------------終了
[State 1160, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードアローエフェクト
;--------------------------------------------------
;各Varについて（St6240独自）
; FVar( 1)	本体突撃角度 
;
;------------------------------
[StateDef 6240]
Type = A
MoveType = I
Physics = N
Anim = 6240
SprPriority = 10

;--------------------諸数値初期化
[State 6240, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = -(Root,FVar(15)-14)

[State 6240, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != [1046, 1047]
Trigger1 = (Root,StateNo != 119) && (Var(12)!=[1046,1047])

;--------------------毎フレーム処理
[State 6240, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 99999
Facing = 1
Pos = 0, 0

[State 6240, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = FVar(1)

[State 6240, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6240, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]サーヴァントフライヤー　魔方陣
;--------------------------------------------------
[StateDef 6260]
Type = S
MoveType = I
Physics = N
Anim = 6900
SprPriority = 0

;霊力消費
Trigger1 = Time = 1
Trigger2 = Time = 16

;--------------------効果音
[State 6260, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Trigger2 = Time = 16
Value = S206, 0
Channel = 1

;--------------------霊力制御
[State 6260, ParentVarAdd];霊力消費
Type = ParentVarAdd
TriggerAll = PalNo != [11,12]
TriggerAll = Parent,Var(41) = 0
Trigger1 = Time = 1
Trigger2 = Time = 16
V = 40
Value = -60

[State 6260, ParentVarSet];霊力回復停止時間
Type = ParentVarSet
TriggerAll = Parent,Var(41) = 0
Trigger1 = Time = 1
Trigger2 = Time = 16
V = 42
Value = 60

;--------------------魔方陣出現
[State 6260, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6260
ID = 6260
Pos = 41, -61
PosType = P1
Vel = 1.35*0.5, 3.7*0.5
Scale = 0.5, 1.0
SprPriority = 2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1

[State 6260, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6260
ID = 6260
Pos = 41, -49
PosType = P1
Vel = 1.35*0.5, -3.7*0.5
Scale = 0.5, 1.0
SprPriority = 2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1

[State 6260, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6260
ID = 6260
Pos = 22, -65
PosType = P1
Vel = -1.70*0.5, 4.7*0.5
Scale = 0.5, 1.0
SprPriority = 2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1

[State 6260, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6260
ID = 6260
Pos = 22, -45
PosType = P1
Vel = -1.70*0.5, -4.7*0.5
Scale = 0.5, 1.0
SprPriority = 2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1

;--------------------消滅
[State 6260, RemoveExplod]
Type = RemoveExplod
Trigger1 = NumExplod(6260) > 0
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
ID = 6260

[State 6260, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = Time > 40
Trigger2 = NumExplod(6260) = 0
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]サーヴァントフライヤー　弾１　初期設定
;--------------------------------------------------
;各Varについて（St6261～6269共通）
;  Var( 1)	明度
;
;------------------------------
[StateDef 6261]
Type = A
MoveType = A
Physics = N
Anim = 6020
SprPriority = 10

;--------------------速度設定
[State 6261, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 6261, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 8

;--------------------次へ
[State 6261, ChangeState]
Type = ChangeState
Trigger1 = Time > 0
Value = 6265

;--------------------毎フレーム処理
[State 6261, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6261, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]サーヴァントフライヤー　弾２　初期設定
;--------------------------------------------------
;各Varについて（St6261～6269共通）
;  Var( 1)	明度
;
;------------------------------
[StateDef 6262]
Type = A
MoveType = A
Physics = N
Anim = 6020
SprPriority = 10

;--------------------速度設定
[State 6262, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 6262, VelSet]
Type = VelSet
Trigger1 = Time > 15
X = 8

;--------------------次へ
[State 6262, ChangeState]
Type = ChangeState
Trigger1 = Time > 15
Value = 6265

;--------------------毎フレーム処理
[State 6262, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time = 15
Flag = NoShadow

[State 6262, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time < 15
Flag = Invisible

[State 6262, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;--------------------消滅
[State 6262, DestroySelf]
Type = DestroySelf
Trigger1 = Time < 15
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]サーヴァントフライヤー　弾　攻撃
;--------------------------------------------------
;各Varについて（St6261～6269共通）
;  Var( 1)	明度
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6265]
Type = A
MoveType = A
Physics = N

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 6265, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 6265, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 6265, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 6265, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6265, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6269
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 6265, ParentVarSet];グレイズ音
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 35+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 6265, Explod];グレイズエフェクト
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

[State 6265, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 35+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 6266

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 6265, HitDef]
Type = HitDef
Trigger1 = MoveType = A
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, NP
AnimType  = Midium
Air.AnimType = Back
Damage = Ceil(15*Parent,FVar(10)*Parent,FVar(11)), 2
GuardFlag = MA
Guard.Dist = 70
;Priority = 2, Hit
SprPriority = 10
PauseTime = 0, 4
Guard.PauseTime = 0, 9
SparkXY = 0, 0
Ground.Type = High
Ground.SlideTime = 18
Ground.HitTime  = 18
Ground.Velocity = -3, 0
Guard.Velocity = -6
Air.Velocity = -3,-3.5
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(24*Parent,FVar(10))
HitOnce = 1
Guard.Kill = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
GetPower = 20, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 6265, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.92

[State 6265, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31010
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

[State 6265, Explod];ガードエフェクトＡ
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

[State 6265, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 2

[State 6265, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------攻撃完了条件
[State 6265, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 6269

;========== 共通の処理 ==========

;--------------------消滅条件
[State 6265, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------毎フレーム処理
[State 6265, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6265, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]サーヴァントフライヤー　弾　無力状態
;--------------------------------------------------
;各Varについて（St6261～6269共通）
;  Var( 1)	明度
;
;------------------------------
[StateDef 6266]
Type = A
MoveType = I
Physics = N

;--------------------復帰
[State 6266, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 6265

;--------------------消滅条件
[State 6266, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = !(ScreenPos X = [-100,420])
Trigger3 = !(ScreenPos Y = [-100,340])
Value = 30150

;--------------------相殺処理
[State 6266, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 6266, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6269
IgnoreHitPause = 1

;--------------------毎フレーム処理
[State 6266, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]サーヴァントフライヤー　弾　消滅
;--------------------------------------------------
;各Varについて（St6261～6269共通）
;  Var( 1)	明度
;
;------------------------------
[StateDef 6269]
Type = A
MoveType = I
Physics = N

;--------------------消滅条件
[State 6269, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(1) <= 0

;--------------------明度設定
[State 6269, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 256

[State 6269, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = -26

[State 6269, VarSet]
Type = VarSet
Trigger1 = Var(1) < 0
V = 1
Value = 0

[State 6269, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;--------------------毎フレーム処理
[State 6269, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6269, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

[State 6269, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　咲夜　動作１
;--------------------------------------------------
[StateDef 6325]
Type = S
MoveType = A
Physics = N
Ctrl = 0
Anim = 6325
SprPriority = 1

[State 6325, VelSet]
Type = VelSet
Trigger1 = AnimElem = 15
X = 4
Y = -6

[State 6325, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 15, >0
Y = 0.22

;--------------------ナイフヘルパー
[State 6325, Helper]
Type = Helper
Trigger1 = AnimElem = 15
SprPriority = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -55
ID = 6327
StateNo = 6327
Name = "RS-Knife"

[State 6325, Helper]
Type = Helper
Trigger1 = AnimElem = 15
SprPriority = 0
PauseMoveTime = 0
Persistent = 0
Facing = -1
OwnPal = 1
PosType = P1
Pos = 0, -55
ID = 6327
StateNo = 6328
Name = "RS-Knife"

;--------------------効果音
[State 6325, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 14
Value = S202, 3

;--------------------攻撃設定
[State 6325, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Attr = A, NP
HitFlag = MAF
GuardFlag = M
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(20*Parent,FVar(10)), 2
PauseTime = 4,4
SparkXY = 50, -40
Ground.Type = High
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 90
Ground.Velocity = -4-(2*Var(35)),-5-(2*Var(35))
Air.Velocity = -4-(2*Var(35)),-5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 24+72*Var(35)
Guard.Kill = 0
GetPower = 0, 40
GivePower = 0, 20

;--------------------ヒット後処理
[State 6325, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.965

[State 6325, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Anim = 31060
ID = 31000
Pos = 30, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6325, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Anim = 31110
ID = 31000
Pos = 30, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6325, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Anim = 31500
ID = 31000
Pos = 30, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6325, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Anim = 31510
ID = 31000
Pos = 30, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6325, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
V = 17
Value = 7

[State 6325, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------カウンターヒット判定
[State 6325, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 6325, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 6325, Helper];カウンターヒットエフェクト
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 30, -50
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 6325, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------ヒット判定リセット
[State 6325, MoveHitReset]
Type = MoveHitReset
Trigger1 = MoveContact
IgnoreHitPause = 1

;--------------------次へ
[State 6325, ChangeState]
Type = ChangeState
Trigger1 = Time > 78
Value = 6326

;--------------------毎フレーム処理
[State 6325, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6325, NotHitBy]
Type = NotHitBy
Trigger1 = 1
IgnoreHitPause = 1
Value = SCA

[State 6325, PlayerPush]
Type = PlayerPush
Trigger1 = 1
IgnoreHitPause = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　咲夜　動作２
;--------------------------------------------------
[StateDef 6326]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 6326
SprPriority = 1

[State 6326, VelAdd]
Type = VelAdd
Trigger1 = Time > 0
Y = 0.22

;--------------------終了
[State 6326, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;--------------------毎フレーム処理
[State 6326, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6326, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 6326, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　ナイフ１
;--------------------------------------------------
[StateDef 6327]
Type = A
MoveType = I
Physics = N
Ctrl = 0
Anim = 6327
SprPriority = 4

;--------------------明度設定
[State 6327, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 255

[State 6327, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 6327, VarSet]
Type = VarSet
Trigger1 = Parent,StateNo != 6325
Persistent = 0
V = 2
Value = 1

[State 6327, VarAdd]
Type = VarAdd
Trigger1 = Var(2) = 1
V = 1
Value = -12

;--------------------終了
[State 6327, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) <= 0

;--------------------毎フレーム処理
[State 6327, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6327, PosAdd]
Type = PosAdd
TriggerAll = Var(2) = 0
Trigger1 = Floor(ParentDist X) != 0
Trigger2 = Floor(ParentDist Y) != 55
X = Floor(ParentDist X)
Y = Floor(ParentDist Y-55)

[State 6327, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 30
Scale = 1.50, 0.70

[State 6327, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6327, PalFX]
Type = PalFX
Trigger1 = Var(2) = 1
Trigger1 = Var(1) >= 0
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　ナイフ２
;--------------------------------------------------
[StateDef 6328]
Type = A
MoveType = I
Physics = N
Ctrl = 0
Anim = 6327
SprPriority = 4

;--------------------明度設定
[State 6328, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 255

[State 6328, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 6328, VarSet]
Type = VarSet
Trigger1 = Parent,StateNo != 6325
Persistent = 0
V = 2
Value = 1

[State 6328, VarAdd]
Type = VarAdd
Trigger1 = Var(2) = 1
V = 1
Value = -12

;--------------------終了
[State 6328, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) <= 0

;--------------------毎フレーム処理
[State 6328, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6328, PosAdd]
Type = PosAdd
TriggerAll = Var(2) = 0
Trigger1 = Floor(ParentDist X) != 0
Trigger2 = Floor(ParentDist Y) != 55
X = Floor(ParentDist X)
Y = Floor(ParentDist Y-55)

[State 6328, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 30
Scale = 0.95, 0.55

[State 6328, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6328, PalFX]
Type = PalFX
Trigger1 = Var(2) = 1
Trigger1 = Var(1) >= 0
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　美鈴　動作１
;--------------------------------------------------
[StateDef 6330]
Type = C
MoveType = A
Physics = N
Ctrl = 0
Anim = 6330
SprPriority = 1

[State 6330, VelSet]
Type = VelSet
Trigger1 = AnimElem = 9
X = 8

[State 6330, VelSet]
Type = VelSet
Trigger1 = AnimElem = 12
X = 0

[State 6330, VelMul]
Type = VelMul
Trigger1 = 1
X = 0.85

;--------------------効果音
[State 6330, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 10
Value = S100, 18

;--------------------攻撃設定
[State 6330, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = C, NP
HitFlag = MAF
GuardFlag = L
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(30*Parent,FVar(10)), 3
PauseTime = 10,10
SparkXY = 0, -5
Ground.Type = Low
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 90
Ground.Velocity = -4-(2*Var(35))
Air.Velocity = -4-(2*Var(35)),-3-(2*Var(35))
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 24+72*Var(35)
Guard.Kill = 0
GetPower = 0, 40
GivePower = 0, 20

;--------------------ヒット後処理
[State 6330, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.95

[State 6330, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 40, -5
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6330, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 40, -5
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6330, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 40, -5
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6330, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 40, -5
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6330, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 6330, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------カウンターヒット判定
[State 6330, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 6330, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 6330, Helper];カウンターヒットエフェクト
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 40, -5
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 6330, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------次へ
[State 6330, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger2 = MoveContact
Value = 6331

;--------------------毎フレーム処理
[State 6330, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6330, NotHitBy]
Type = NotHitBy
Trigger1 = 1
IgnoreHitPause = 1
Value = SCA

[State 6330, PlayerPush]
Type = PlayerPush
Trigger1 = 1
IgnoreHitPause = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　美鈴　動作２
;--------------------------------------------------
[StateDef 6331]
Type = S
MoveType = A
Physics = N
Ctrl = 0
Anim = 6331
SprPriority = 1

[State 6331, VelSet]
Type = VelSet
Trigger1 = AnimElem = 1
X = 12

[State 6331, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0

[State 6331, VelMul]
Type = VelMul
Trigger1 = 1
X = 0.85

;--------------------効果音
[State 6331, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = S100, 18

;--------------------攻撃設定
[State 6331, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = S, NP
HitFlag = MAF
GuardFlag = M
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(30*Parent,FVar(10)), 3
PauseTime = 10,10
SparkXY = 30, -40
Ground.Type = High
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 60
Ground.Velocity = -4-(2*Var(35))
Air.Velocity = -4-(2*Var(35)),-3-(2*Var(35))
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 24+72*Var(35)
Guard.Kill = 0
GetPower = 0, 40
GivePower = 0, 20

;--------------------ヒット後処理
[State 6331, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.95

[State 6331, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 30, -40
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6331, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 30, -40
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6331, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 30, -40
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6331, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 30, -40
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6331, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 6331, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------カウンターヒット判定
[State 6331, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 6331, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 6331, Helper];カウンターヒットエフェクト
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 30, -40
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 6331, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------次へ
[State 6331, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Trigger2 = MoveContact
Value = 6332

;--------------------毎フレーム処理
[State 6331, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6331, NotHitBy]
Type = NotHitBy
Trigger1 = 1
IgnoreHitPause = 1
Value = SCA

[State 6331, PlayerPush]
Type = PlayerPush
Trigger1 = 1
IgnoreHitPause = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　美鈴　動作３
;--------------------------------------------------
[StateDef 6332]
Type = S
MoveType = A
Physics = N
Ctrl = 0
Anim = 6332
SprPriority = 1

[State 6332, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 10

[State 6332, VelSet]
Type = VelSet
Trigger1 = AnimElem = 5
X = 0

;--------------------効果音
[State 6332, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S100, 18

;--------------------攻撃設定
[State 6332, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = S, NP
HitFlag = MAF
GuardFlag = M
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(40*Parent,FVar(10)), 4
PauseTime = 10,10
SparkXY = 50, -60
Ground.Type = High
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 80
Ground.Velocity = -3-(2*Var(35)), -8-(2*Var(35))
Air.Velocity = -3-(2*Var(35)),-8-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 40+120*Var(35)
Guard.Kill = 0
GetPower = 0, 40
GivePower = 0, 20

;--------------------ヒット後処理
[State 6332, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.95

[State 6332, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 45, -70
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6332, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 45, -70
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6332, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 45, -70
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6332, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 45, -70
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6332, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 6332, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------カウンターヒット判定
[State 6332, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 6332, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 6332, Helper];カウンターヒットエフェクト
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 45, -70
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 6332, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------終了
[State 6332, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;--------------------毎フレーム処理
[State 6332, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6332, NotHitBy]
Type = NotHitBy
Trigger1 = 1
IgnoreHitPause = 1
Value = SCA

[State 6332, PlayerPush]
Type = PlayerPush
Trigger1 = 1
IgnoreHitPause = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　パチュリー　動作１
;--------------------------------------------------
[StateDef 6335]
Type = S
MoveType = A
Physics = N
Ctrl = 0
Anim = 6335
SprPriority = 1

[State 6335, VelSet]
Type = VelSet
Trigger1 = AnimElem = 10
X = 0
Y = -4

[State 6335, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 10, >0
X = 0
Y = 0.15

;--------------------効果音
[State 6335, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 10
Value = S204, 9

[State 6335, Helper]
Type = Helper
Trigger1 = AnimElem = 10
SprPriority = 0
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = -BackEdgeDist-60, -Floor(Pos Y)
ID = 6338
StateNo = 6338
Name = "RS-Wind"

[State 6335, Explod]
Type = Explod
Trigger1 = AnimElem = 10, >=0
Trigger1 = Time%4 = 0
Anim = 6337
ID = 6337
Pos = IfElse((Facing=1),Floor(160-ScreenPos X)-50,Floor(ScreenPos X-160)-50), -Floor(Pos Y)-16
PosType = P1
VFacing = IfElse(Random%2=0, 1, -1)
Vel = 5, 0
Random = 200, 0
SprPriority = 10
OwnPal = 1

;--------------------次へ
[State 6335, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 6336

;--------------------毎フレーム処理
[State 6335, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　パチュリー　動作２
;--------------------------------------------------
[StateDef 6336]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 6336
SprPriority = 1

[State 6336, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = 0.15

[State 6336, Explod]
Type = Explod
Trigger1 = Time%4 = 0
Anim = 6337
ID = 6337
Pos = IfElse((Facing=1),Floor(160-ScreenPos X)-50,Floor(ScreenPos X-160)-50), -Floor(Pos Y)-16
PosType = P1
VFacing = IfElse(Random%2=0, 1, -1)
Vel = 5, 0
Random = 200, 0
SprPriority = 10
OwnPal = 1

;--------------------終了
[State 6336, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;--------------------毎フレーム処理
[State 6336, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]レプリカントサーヴァント　風
;--------------------------------------------------
[StateDef 6338]
Type = A
MoveType = I
Physics = N
Ctrl = 0
Anim = 6338
SprPriority = 0

[State 6338, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 10

[State 6338, VelSet]
Type = VelAdd
Trigger1 = Time > 60
X = -0.5

;--------------------終了
[State 6338, DestroySelf]
Type = DestroySelf
Trigger1 = Vel X <= 0

;--------------------毎フレーム処理
[State 6338, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

[State 6338, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 1

[State 3338, Width]
Type = Width
Trigger1 = 1
Player = 30, 30

[State 6338, PosAdd]
Type = PosAdd
Trigger1 = P2Dist X < -30
X = Ceil(P2Dist X -60-Vel X)

[State 6338, PosAdd]
Type = PosAdd
Trigger1 = P2Dist X > 100
X = Ceil(P2Dist X -60-Vel X)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードバレット　エフェクト
;--------------------------------------------------
;各Varについて（St6340独自）
; FVar( 1)	本体突撃角度 
;
;------------------------------
[StateDef 6340]
Type = A
MoveType = I
Physics = N
Anim = 6240
SprPriority = 10

;--------------------諸数値初期化
[State 6340, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = -(Root,FVar(15)-14)

[State 6340, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != 1151
Trigger1 = (Root,StateNo != 119) && (Var(12)!=1151)

;--------------------毎フレーム処理
[State 6340, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 99999
Facing = 1
Pos = 0, 0

[State 6340, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = FVar(1)

[State 6340, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6340, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードバレット　輪
;--------------------------------------------------
;各Varについて（St6345独自）
;  Var( 1)	アニメランダム
;  Var( 2)	明度
;  Var( 3)	角度
; FVar( 1)	拡大率 X
; FVar( 2)	拡大率 Y
;
;------------------------------
[StateDef 6345]
Type = A
MoveType = I
Physics = N
Anim = 6025
SprPriority = 10

;--------------------角度変更
[State 6345, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = Floor(Root,FVar(15))

;--------------------アニメランダム
[State 6345, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 6345, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6025;+Var(1)

;--------------------拡大率変更
[State 6345, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.2

[State 6345, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.6

[State 6345, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.02

[State 6345, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.05

[State 6345, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -Var(3)
Scale = FVar(1), FVar(2)

;--------------------明度変更
[State 6345, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 6345, VarAdd]
Type = VarAdd
Trigger1 = Time >= 12
V = 2
Value = -20

[State 6345, VarSet]
Type = VarSet
Trigger1 = Var(2) < 0
V = 2
Value = 0

[State 6345, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------毎フレーム処理
[State 6345, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6345, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------終了
[State 6345, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) <= 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードレイ　拡散
;--------------------------------------------------
;各Varについて（St6361独自）
;  Var( 1)	明度
; FVar( 1)	拡大率 X
; FVar( 2)	拡大率 Y
;
;------------------------------
[StateDef 6361]
Type = A
MoveType = I
Physics = N
Anim = 6361
SprPriority = 10

;--------------------拡大率設定
[State 6361, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.425

[State 6361, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.3

[State 6361, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.075*0.9

[State 6361, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.2*0.9

;--------------------毎フレーム処理
[State 6361, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(2)

[State 6361, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6361, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;--------------------明度設定
[State 6361, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 256

[State 6361, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = -22

[State 6361, VarSet]
Type = VarSet
Trigger1 = Var(1) < 0
V = 1
Value = 0

[State 6361, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;--------------------消滅条件
[State 6361, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードレイ　光条　初期設定
;--------------------------------------------------
;各Varについて（St6364～6369共通）
;  Var( 1)	Time
;  Var( 2)	光球拡大率
;
;------------------------------
[StateDef 6364]
Type = A
MoveType = A
Physics = N
Anim = 6362
SprPriority = 10

;--------------------諸数値設定
[State 6364, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6364, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 10

[State 6364, Explod]
Type = Explod
Trigger1 = Time = 0
Pos = 0, 0
PosType = P1
Facing = 1
Persistent = 0
SprPriority = 10
OwnPal = 1
BindTime = -1
RemoveTime = -1
Anim = 6360
ID = 6360

;--------------------次へ
[State 6364, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 6365

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードレイ　光条　攻撃
;--------------------------------------------------
;各Varについて（St6364～6369共通）
;  Var( 1)	Time
;  Var( 2)	光球拡大率
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6365]
Type = A
MoveType = A
Physics = N

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 6365, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 6365, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 6365, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 6365, ParentVarSet];グレイズ音
Type = ParentVarSet
TriggerAll = MoveType = I
TriggerAll = NumEnemy > 0
TriggerAll = P2Dist X > -10
TriggerAll = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Trigger1 = Var(1) = [15, 18]
Trigger2 = Var(1) = [25, 28]
Trigger3 = Var(1) = [35, 38]
V = 19
Value = 1

[State 6365, Explod];グレイズエフェクト
Type = Explod
TriggerAll = MoveType = I
TriggerAll = NumEnemy > 0
TriggerAll = P2Dist X > -10
TriggerAll = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Trigger1 = Var(1) = [15, 18]
Trigger2 = Var(1) = [25, 28]
Trigger3 = Var(1) = [35, 38]
Persistent = 0
Anim = 31600
ID = 31000
Pos = Floor(P2Dist X), 0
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

[State 6365, ChangeState]
Type = ChangeState
TriggerAll = MoveType = I
TriggerAll = NumEnemy > 0
TriggerAll = P2Dist X > -10
TriggerAll = P2Dist Y = [0, -(EnemyNear,Const(Size.Head.Pos.Y))]
Trigger1 = Var(1) = [15, 18]
Trigger2 = Var(1) = [25, 28]
Trigger3 = Var(1) = [35, 38]
Value = 6366

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 6365, HitDef]
Type = HitDef
TriggerAll = MoveType = A
TriggerAll = Parent,Var(34)
Trigger1 = Var(1) = [15, 18]
Trigger2 = Var(1) = [25, 28]
Trigger3 = Var(1) = [35, 38]
Persistent = 0
Attr = A, NP
GuardFlag = MA
AnimType  = Back
Air.AnimType = Back
;Priority = 3, Hit
Damage = Ceil(50*Parent,FVar(10)*Parent,FVar(11)), 15
PauseTime = 0, 4
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 24
Guard.Dist = 320
Ground.Velocity = -4, -3
Guard.Velocity = -4
Air.Velocity = -4,-3
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*Parent,FVar(10))
Guard.Kill = 0
GetPower = 60, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6365, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.95

[State 6365, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = Floor(P2Dist X), 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6365, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor(P2Dist X), 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6365, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor(P2Dist X), 0
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6365, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor(P2Dist X), 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6365, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 8

[State 6365, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------攻撃状態完了
[State 6365, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 6366

;========== 共通の処理 ==========

;--------------------消滅条件
[State 6365, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = Var(2) <= 0
Trigger3 = Root,StateNo != 1160
Value = 6369

;--------------------光球拡大率
[State 6365, VarSet]
Type = VarSet
Trigger1 = Var(1) = 0
V = 2
Value = 10

[State 6365, VarAdd]
Type = VarAdd
Trigger1 = Var(1) = [1,8]
V = 2
Value = 5

[State 6365, VarRandom]
Type = VarRandom
Trigger1 = Var(1) = 9
Trigger2 = Var(1) = [12,13]
V = 2
Range = 60, 90

[State 6365, VarRandom]
Type = VarRandom
Trigger1 = Var(1) = [10,11]
Trigger2 = Var(1) = [14,17]
Trigger3 = Var(1) = [24,27]
Trigger4 = Var(1) = [34,37]
V = 2
Range = 110, 135

[State 6365, VarRandom]
Type = VarRandom
Trigger1 = Var(1) = [18,23]
Trigger2 = Var(1) = [28,33]
Trigger3 = Var(1) = [38,53]
V = 2
Range = 60, 135

[State 6365, VarSet]
Type = VarSet
Trigger1 = Var(1) = 54
V = 2
Value = 50

[State 6365, VarAdd]
Type = VarAdd
Trigger1 = Var(1) > 54
V = 2
Value = -5

[State 6365, ModifyExplod]
Type = ModifyExplod
Trigger1 = NumExplod(6360) > 0
Trigger1 = Var(1) >= 0
Trigger1 = Var(2) >= 0
ID = 6360
Scale = Var(2)*0.01, Var(2)*0.01

;--------------------毎フレーム処理
[State 6365, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6365, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 25, -50

[State 6365, Helper];拡散
Type = Helper
Trigger1 = Var(1) = 15
Trigger2 = Var(1) = 25
Trigger3 = Var(1) = 35
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6361
StateNo = 6361
Name = "DiffusionLight"

[State 6365, VarAdd];時間経過
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードレイ　光条　無力状態
;--------------------------------------------------
;各Varについて（St6364～6369共通）
;  Var( 1)	Time
;  Var( 2)	光球拡大率
;
;------------------------------
[StateDef 6366]
Type = A
MoveType = I
Physics = N

;--------------------復帰
[State 6366, ChangeState]
Type = ChangeState
Trigger1 = Var(1) = 24
Trigger2 = Var(1) = 34
Value = 6365

;--------------------消滅条件
[State 6366, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = Var(2) <= 0
Trigger3 = Root,StateNo != 1160
Value = 6369

;--------------------光球拡大率
[State 6366, VarSet]
Type = VarSet
Trigger1 = Var(1) = 0
V = 2
Value = 10

[State 6366, VarAdd]
Type = VarAdd
Trigger1 = Var(1) = [1,8]
V = 2
Value = 5

[State 6366, VarRandom]
Type = VarRandom
Trigger1 = Var(1) = 9
Trigger2 = Var(1) = [12,13]
V = 2
Range = 60, 90

[State 6366, VarRandom]
Type = VarRandom
Trigger1 = Var(1) = [10,11]
Trigger2 = Var(1) = [14,17]
Trigger3 = Var(1) = [24,27]
Trigger4 = Var(1) = [34,37]
V = 2
Range = 110, 135

[State 6366, VarRandom]
Type = VarRandom
Trigger1 = Var(1) = [18,23]
Trigger2 = Var(1) = [28,33]
Trigger3 = Var(1) = [38,53]
V = 2
Range = 60, 135

[State 6366, VarSet]
Type = VarSet
Trigger1 = Var(1) = 54
V = 2
Value = 50

[State 6366, VarAdd]
Type = VarAdd
Trigger1 = Var(1) > 54
V = 2
Value = -5

[State 6366, ModifyExplod]
Type = ModifyExplod
Trigger1 = NumExplod(6360) > 0
Trigger1 = Var(1) >= 0
Trigger1 = Var(2) >= 0
ID = 6360
Scale = Var(2)*0.01, Var(2)*0.01

;--------------------毎フレーム処理
[State 6366, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6366, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 25, -50

[State 6366, Helper];拡散
Type = Helper
Trigger1 = Var(1) = 15
Trigger2 = Var(1) = 25
Trigger3 = Var(1) = 35
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6361
StateNo = 6361
Name = "DiffusionLight"

[State 6366, VarAdd];時間経過
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンロードレイ　光条　消滅
;--------------------------------------------------
;各Varについて（St6364～6369共通）
;  Var( 1)	Time
;  Var( 2)	光球拡大率
;
;------------------------------
[StateDef 6369]
Type = A
MoveType = I
Physics = N

[State 6369, RemoveExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 6360

[State 6369, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible

;--------------------消滅条件
[State 6369, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 0
