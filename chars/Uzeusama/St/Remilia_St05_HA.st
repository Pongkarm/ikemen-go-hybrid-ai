
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]不夜城レッド　開始
;--------------------------------------------------
[StateDef 3020]
Type = S
MoveType = A
Physics = N
Ctrl = 0
Anim = 3020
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

[State 3020, Turn]
Type = Turn
Trigger1 = Time = 1
Trigger1 = P2Dist X < 0
Trigger1 = PrevStateNo = 801

;--------------------敗北フラグあり
[State 3020, ChangeState];弐符へ移行
Type = ChangeState
Trigger1 = Var(51) = 1
Trigger1 = Time = 0
Value = 3030

;--------------------速度設定
[State 3020, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3020, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3020, VelSet]
Type = VelSet
Trigger1 = Time = 33
X = 0
Y = -8

[State 3020, VelMul]
Type = VelMul
Trigger1 = Time > 33
Y = 0.98

;--------------------霊力制御
[State 3020, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 37
V = 40
Value = -500

[State 3020, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 37
V = 42
Value = 60

;--------------------超必殺効果
[State 3020, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 40
MoveTime = 40
Darken = 0
Pos = 0, -45
Anim = -1

[State 3020, Helper];壱符エフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30200
StateNo = 30200
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3020, PowerAdd]
Type = PowerAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Time = 0
Value = -1000

[State 3020, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 12

[State 3020, Helper];カットイン　１Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 1
OwnPal = 1
PosType = Left
Pos = -220, Floor(170-ScreenPos Y)
Facing = 1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3020, Helper];カットイン　２Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 2
OwnPal = 1
PosType = Right
Pos = 220, Floor(170-ScreenPos Y)
Facing = -1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3020, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3020, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------不夜城レッド効果
[State 3020, ScreenBound]
Type = ScreenBound
Trigger1 = Time >= 33
Value = 1
Movecamera = 1, 0

[State 3020, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 37
Value = S206, 6

[State 3020, Helper]
Type = Helper
Trigger1 = Time = 37
OwnPal = 1
PosType = P1
Pos = 0, -Ceil(Pos Y)
ID = 6420
StateNo = 6420
Size.XScale = 1.5
Size.YScale = 1.5
Name = "HuyajouRed"

;--------------------次へ
[State 3020, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3021

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]不夜城レッド　滞空
;--------------------------------------------------
[StateDef 3021]
Type = A
MoveType = A
Physics = N
Anim = 3021
SprPriority = 1

;--------------------速度設定
[State 3021, VelMul]
Type = VelMul
Trigger1 = 1
Y = 0.92

;--------------------不夜城レッド効果
[State 3021, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3021, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

[State 3021, EnvShake]
Type = EnvShake
Trigger1 = TimeMod = 4, 0
Trigger1 = Time <= 100
Time = 4
Freq = 60
Ampl = 5
Phase = 0

;--------------------次へ
[State 3021, ChangeState]
Type = ChangeState
Trigger1 = Time > 126
Value = 3022

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]不夜城レッド　終了
;--------------------------------------------------
[StateDef 3022]
Type = A
MoveType = I
Physics = N
Anim = 3022
SprPriority = 1

;--------------------速度設定
[State 3022, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

;--------------------不夜城レッド効果
[State 3022, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

;--------------------次へ
[State 3022, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 3023

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]不夜城レッド　着地
;--------------------------------------------------
[StateDef 3023]
Type = S
MoveType = I
Physics = S
Anim = 3023
SprPriority = 0

;--------------------速度設定
[State 3023, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3023, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------終了
[State 3023, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]スカーレットデビル　開始
;--------------------------------------------------
[StateDef 3030]
Type = S
MoveType = A
Physics = N
Ctrl = 0
Anim = 3020
SprPriority = 1

;--------------------速度設定
[State 3030, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3030, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3030, VelSet]
Type = VelSet
Trigger1 = Time = 33
X = 0
Y = -8

[State 3030, VelMul]
Type = VelMul
Trigger1 = Time > 33
Y = 0.99

;--------------------霊力制御
[State 3030, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 37
V = 40
Value = -500

[State 3030, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 37
V = 42
Value = 60

;--------------------超必殺効果
[State 3030, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 40
MoveTime = 40
Darken = 0
Pos = 0,-50
Anim = -1

[State 3030, Helper];弐符エフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30200
StateNo = 30300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3030, PowerAdd]
Type = PowerAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Time = 0
Value = -1000

[State 3030, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 12

[State 3030, Helper];カットイン　１Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 1
OwnPal = 1
PosType = Left
Pos = -220, Floor(170-ScreenPos Y)
Facing = 1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3030, Helper];カットイン　２Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 2
OwnPal = 1
PosType = Right
Pos = 220, Floor(170-ScreenPos Y)
Facing = -1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3030, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3030, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------スカーレットデビル効果
[State 3030, ScreenBound]
Type = ScreenBound
Trigger1 = Time >= 33
Value = 1
Movecamera = 1, 0

[State 3030, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 37
Value = S206, 10

[State 3030, Helper]
Type = Helper
Trigger1 = Time = 37
OwnPal = 1
PosType = P1
Pos = 0, -Ceil(Pos Y)
ID = 6430
StateNo = 6430
Size.XScale = 2.0
Size.YScale = 2.0
Name = "ScarletDevil"

;--------------------次へ
[State 3030, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3031

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]スカーレットデビル　滞空
;--------------------------------------------------
[StateDef 3031]
Type = A
MoveType = A
Physics = N
Anim = 3021
SprPriority = 1

;--------------------速度設定
[State 3031, VelMul]
Type = VelMul
Trigger1 = 1
Y = 0.94

;--------------------スカーレットデビル効果
[State 3031, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3031, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

[State 3031, EnvShake]
Type = EnvShake
Trigger1 = TimeMod = 4, 0
Trigger1 = Time <= 150
Time = 4
Freq = 60
Ampl = 5
Phase = 0

;--------------------次へ
[State 3031, ChangeState]
Type = ChangeState
Trigger1 = Time > 184
Value = 3022

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングクレイドル　開始
;--------------------------------------------------
[StateDef 3040]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 3040
SprPriority = 1

;--------------------敗北フラグあり
[State 3040, ChangeState];弐符へ移行
Type = ChangeState
Trigger1 = Var(51) = 1
Trigger1 = Time = 0
Value = 3050

;--------------------速度設定
[State 3040, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3040, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------超必殺効果
[State 3040, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 40
MoveTime = 40
Darken = 0
Pos = 0, -45
Anim = -1

[State 3040, Helper];壱符エフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30200
StateNo = 30200
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3040, PowerAdd]
Type = PowerAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Time = 0
Value = -1000

[State 3040, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 12

[State 3040, Helper];カットイン　１Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 1
OwnPal = 1
PosType = Left
Pos = -220, Floor(170-ScreenPos Y)
Facing = 1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3040, Helper];カットイン　２Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 2
OwnPal = 1
PosType = Right
Pos = 220, Floor(170-ScreenPos Y)
Facing = -1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3040, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3040, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

[State 3040, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10

;--------------------次へ
[State 3040, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3041

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングクレイドル　攻撃準備
;--------------------------------------------------
[StateDef 3041]
Type = A
MoveType = A
Physics = N
Anim = 3041
SprPriority = 1

;--------------------諸数値初期化
[State 3041, VarSet];Time
Type = VarSet
Trigger1 = 1
V = 20
Value = Time

;--------------------速度設定
[State 3041, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 10
Y = -4

;--------------------霊力制御
[State 3041, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 1
V = 40
Value = -500

[State 3041, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 1
V = 42
Value = 60

;--------------------効果音
[State 3041, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = S206, 11

;--------------------次へ
[State 3041, ChangeState]
Type = ChangeState
Trigger1 = Time = 2
Value = 3042

;--------------------毎フレーム処理
[State 3041, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3041, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングクレイドル　攻撃
;--------------------------------------------------
[StateDef 3042]
Type = A
MoveType = A
Physics = N
SprPriority = 1

;--------------------攻撃設定
[State 3042, HitDef]
Type = HitDef
Trigger1 = Var(34)
Persistent = 0
Attr = A, HA
Damage = Ceil(10*FVar(10)), 3
AnimType = Hard
Air.AnimType = Back
GuardFlag = HA
Guard.Dist = 100
Priority = 6, Hit
GetPower = 0, 0
GivePower = 0, 3
PauseTime = 0, 0
SparkXY = 0, -50
Ground.Type = High
Ground.SlideTime = 18
Ground.HitTime  = 24
Ground.Velocity = -5,-4
Guard.Velocity = -5
Air.Velocity = -5,-4
Fall = 1
Air.Fall = 1
Fall.Recover = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 3042, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.98

[State 3042, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 70, -60
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3042, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 70, -60
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3042, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 70, -60
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3042, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 70, -60
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3042, VarSet];ヒット音
Type = VarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
V = 17
Value = 3

[State 3042, VarSet];ガード音
Type = VarSet
Trigger1 = MoveGuarded
IgnoreHitPause = 1
V = 18
Value = 1

[State 3042, TargetState]
Type = Null;TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Persistent = 0
IgnoreHitPause = 1
Value = 7035

;--------------------次へ
[State 3042, ChangeState]
Type = ChangeState
Trigger1 = Var(20) >= 42
Value = 3044

[State 3042, ChangeState]
Type = ChangeState
Trigger1 = MoveContact
Value = 3043

;--------------------毎フレーム処理
[State 3042, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3042, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

[State 3042, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

[State 3042, Helper]
Type = Helper
Trigger1 = NumHelper(6440) < 8
Trigger1 = Var(20)%4 = 2
OwnPal = 1
PosType = P1
Pos = 35,-33
ID = 6440
StateNo = 6440
Name = "DemonKingCradle"

[State 3042, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 20
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングクレイドル　無力状態
;--------------------------------------------------
[StateDef 3043]
Type = A
MoveType = A
Physics = N
SprPriority = 1

;--------------------次へ
[State 3043, ChangeState]
Type = ChangeState
Trigger1 = Var(20) >= 42
Value = 3044

[State 3043, ChangeState]
Type = ChangeState
Trigger1 = Time > 0
Value = 3042

;--------------------毎フレーム処理
[State 3043, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3043, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

[State 3043, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

[State 3043, Helper]
Type = Helper
Trigger1 = NumHelper(6440) < 8
Trigger1 = Var(20)%4 = 2
OwnPal = 1
PosType = P1
Pos = 35,-33
ID = 6440
StateNo = 6440
Name = "DemonKingCradle"

[State 3043, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 20
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングクレイドル　終了
;--------------------------------------------------
[StateDef 3044]
Type = A
MoveType = I
Physics = A
Anim = 3042
SprPriority = 0

[State 3044, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.5
Y = 1

[State 3044, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

[State 3044, ChangeState]
Type = ChangeState
Trigger1 = Time > 25
Value = 3045

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングクレイドル　落下
;--------------------------------------------------
[StateDef 3045]
Type = A
MoveType = I
Physics = A
SprPriority = 0

[State 3045, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ドラキュラクレイドル　開始
;--------------------------------------------------
[StateDef 3050]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 3040
SprPriority = 1

;--------------------速度設定
[State 3050, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3050, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------超必殺効果
[State 3050, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 40
MoveTime = 40
Darken = 0
Pos = 0, -45
Anim = -1

[State 3050, Helper];弐符エフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30200
StateNo = 30300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3050, PowerAdd]
Type = PowerAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Time = 0
Value = -1000

[State 3050, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 12

[State 3050, Helper];カットイン　１Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 1
OwnPal = 1
PosType = Left
Pos = -220, Floor(170-ScreenPos Y)
Facing = 1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3050, Helper];カットイン　２Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 2
OwnPal = 1
PosType = Right
Pos = 220, Floor(170-ScreenPos Y)
Facing = -1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3050, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3050, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

[State 3050, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10

;--------------------次へ
[State 3050, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3051

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ドラキュラクレイドル　攻撃準備
;--------------------------------------------------
[StateDef 3051]
Type = A
MoveType = A
Physics = N
Anim = 3051
SprPriority = 1

;--------------------諸数値初期化
[State 3051, VarSet];Time
Type = VarSet
Trigger1 = 1
V = 20
Value = Time

;--------------------速度設定
[State 3051, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 10
Y = -4

;--------------------霊力制御
[State 3051, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 1
V = 40
Value = -500

[State 3051, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
Trigger1 = Time = 1
V = 42
Value = 60

;--------------------効果音
[State 3051, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = S206, 15

[State 3051, Helper]
Type = Helper
Trigger1 = Time = 0
OwnPal = 1
PosType = P1
Pos = 50,-47
ID = 6445
StateNo = 6445
Name = "DracuraCradle"

;--------------------次へ
[State 3051, ChangeState]
Type = ChangeState
Trigger1 = Time = 2
Value = 3052

;--------------------毎フレーム処理
[State 3051, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3051, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ドラキュラクレイドル　攻撃
;--------------------------------------------------
[StateDef 3052]
Type = A
MoveType = A
Physics = N
SprPriority = 1

;--------------------攻撃設定
[State 3052, HitDef]
Type = HitDef
Trigger1 = Var(34)
Persistent = 0
Attr = A, HA
Damage = Ceil(12*FVar(10)), 3
AnimType = Hard
Air.AnimType = Back
GuardFlag = HA
Guard.Dist = 105
Priority = 6, Hit
GetPower = 0, 0
GivePower = 0, 3
PauseTime = 0, 0
SparkXY = 0, -50
Ground.Type = High
Ground.SlideTime = 18
Ground.HitTime  = 24
Ground.Velocity = -5,-4
Guard.Velocity = -5
Air.Velocity = -5,-4
Fall = 1
Air.Fall = 1
Fall.Recover = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 3052, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.98

[State 3052, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 70, -60
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3052, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 70, -60
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3052, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 70, -60
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3052, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 70, -60
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3052, VarSet];ヒット音
Type = VarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
V = 17
Value = 3

[State 3052, VarSet];ガード音
Type = VarSet
Trigger1 = MoveGuarded
IgnoreHitPause = 1
V = 18
Value = 1

[State 3052, TargetState]
Type = Null;TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Persistent = 0
IgnoreHitPause = 1
Value = 7035

;--------------------次へ
[State 3052, ChangeState]
Type = ChangeState
Trigger1 = Var(20) >= 58
Value = 3054

[State 3052, ChangeState]
Type = ChangeState
Trigger1 = MoveContact
Value = 3053

;--------------------毎フレーム処理
[State 3052, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3052, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

[State 3052, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

[State 3052, Helper]
Type = Helper
Trigger1 = NumHelper(6440) < 8
Trigger1 = Var(20)%4 = 2
OwnPal = 1
PosType = P1
Pos = 35,-33
ID = 6440
StateNo = 6440
Name = "DracuraCradle"

[State 3052, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 20
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ドラキュラクレイドル　無力状態
;--------------------------------------------------
[StateDef 3053]
Type = A
MoveType = A
Physics = N
SprPriority = 1

;--------------------次へ
[State 3053, ChangeState]
Type = ChangeState
Trigger1 = Var(20) >= 58
Value = 3054

[State 3053, ChangeState]
Type = ChangeState
Trigger1 = Time > 0
Value = 3052

;--------------------毎フレーム処理
[State 3053, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3053, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

[State 3053, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

[State 3053, Helper]
Type = Helper
Trigger1 = NumHelper(6440) < 8
Trigger1 = Var(20)%4 = 2
OwnPal = 1
PosType = P1
Pos = 35,-33
ID = 6440
StateNo = 6440
Name = "DracuraCradle"

[State 3053, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 20
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ドラキュラクレイドル　終了
;--------------------------------------------------
[StateDef 3054]
Type = A
MoveType = I
Physics = A
Anim = 3042
SprPriority = 0

[State 3054, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.5
Y = 1

[State 3054, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

[State 3054, ChangeState]
Type = ChangeState
Trigger1 = Time > 25
Value = 3045

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ハートブレイク　開始
;--------------------------------------------------
[StateDef 3060]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 3060
SprPriority = 1

;--------------------敗北フラグあり
[State 3060, ChangeState];弐符へ移行
Type = ChangeState
Trigger1 = Var(51) = 1
Trigger1 = Time = 0
Value = 3070

;--------------------
;グレイズ技多重ステートへ移行
[State 3060, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3060, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ハートブレイク　投げ
;--------------------------------------------------
[StateDef 3061]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 3061
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 3061, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3061, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ハートブレイク　投げ後硬直
;--------------------------------------------------
[StateDef 3062]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3062
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 3062, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3062, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ハートブレイク　終了
;--------------------------------------------------
[StateDef 3063]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3063
SprPriority = 1

[State 3063, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]スピア・ザ・グングニル　開始
;--------------------------------------------------
[StateDef 3070]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 3060
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 3070, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3070, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]スピア・ザ・グングニル　投げ
;--------------------------------------------------
[StateDef 3071]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 3061
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 3071, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3071, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]スピア・ザ・グングニル　投げ後硬直
;--------------------------------------------------
[StateDef 3072]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3062
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 3072, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3072, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングハント　開始
;--------------------------------------------------
[StateDef 3220]
Type = S
MoveType = A
Physics = N
Ctrl = 0
Anim = 3220
VelSet = 0, 0
SprPriority = 1

;--------------------超必殺効果
[State 3220, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 40
MoveTime = 40
Darken = 0
Pos = 0, -45
Anim = -1

[State 3220, Helper];壱符エフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30200
StateNo = 30200
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3220, PowerAdd]
Type = PowerAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Time = 0
Value = -1000

[State 3220, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 12

[State 3220, Helper];カットイン　１Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 1
OwnPal = 1
PosType = Left
Pos = -220, Floor(170-ScreenPos Y)
Facing = 1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3220, Helper];カットイン　２Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 2
OwnPal = 1
PosType = Right
Pos = 220, Floor(170-ScreenPos Y)
Facing = -1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3220, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3220, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

[State 3220, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

;--------------------次へ
[State 3220, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3221

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングハント　飛翔
;--------------------------------------------------
[StateDef 3221]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 3221
SprPriority = 1

;--------------------霊力制御
[State 3221, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 0
V = 40
Value = -500

[State 3221, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
V = 42
Value = 60

;--------------------速度設定
[State 3221, VelSet]
Type = VelSet
Trigger1 = Time = 1
Y = -40

[State 3221, VelSet]
Type = VelSet
Trigger1 = Time = 8
Y = 0

[State 3221, VarSet]
Type = VarSet
Trigger1 = Time = 10
V = 20
Value = Floor(P2Dist X)-10

[State 3221, VelSet]
Type = VelSet
Trigger1 = AnimElem = 2
Y = 40

[State 3221, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 2
X = Var(20)

;--------------------諸数値設定
[State 3221, VarSet]
Type = VarSet
Trigger1 = AnimElem = 1
V = 20
Value = 0

[State 3221, VarSet]
Type = VarSet
Trigger1 = AnimElem = 2
V = 20
Value = 1

;--------------------効果音
[State 3222, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = S206, 5

;--------------------攻撃設定
[State 3221, HitDef]
Type = HitDef
TriggerAll = Pos Y < -30
TriggerAll = Var(34)
Trigger1 = (AnimElem = 2, <0) && (P2StateType = A)
Trigger2 = (AnimElem = 2,>=0)
Persistent = 0
Attr = A, HT
Damage = 0, 30
AnimType = Hard
Air.AnimType = Back
GuardFlag = H
Guard.Dist = 70
Priority = 6, Hit
GetPower = 0, 0
GivePower = 0, 10
PauseTime = 0, 0
Guard.PauseTime = 0, 10
SparkXY = 0, -50
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 18
Ground.HitTime  = 24
Ground.Velocity = -5, 6
Guard.Velocity = -5
Air.Velocity = -5, 6
Fall = 1
Air.Fall = 1
Fall.Recover = 0
P1StateNo = 3222
P2StateNo = 3225
P2Facing = 1

[State 3222, ChangeState]
Type = ChangeState
Trigger1 = MoveGuarded
Value = 3223

;--------------------毎フレーム処理
[State 3221, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

[State 3221, Helper];高速ジャンプエフェクト
Type = Helper
Trigger1 = Time = 0
Trigger1 = Pos Y > -240
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30000
StateNo = 30000
Name = " "

[State 3221, Helper];高速ジャンプエフェクト
Type = Helper
Trigger1 = Time%2 = 0
Trigger1 = Time > 0
Trigger1 = Pos Y > -240
OwnPal = 1
PosType = P1
Pos = 0, -60
ID = 30000
StateNo = 30000
Name = " "

;--------------------次へ
[State 3221, ChangeState]
Type = ChangeState
Trigger1 = Vel Y >  0
Trigger1 = Pos Y >= 0
Value = 3224

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングハント　攻撃成功
;--------------------------------------------------
[StateDef 3222]
Type = A
MoveType = I
Physics = N
Ctrl = 0
Anim = 3222
VelSet = 0, 0
SprPriority = 1

[State 3224, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
X = -20*Var(20)
Y = -Floor(Pos Y - (Target,Pos Y + Target,Const(Size.Head.Pos.Y)))

[State 3222, TargetLifeAdd]
Type = TargetLifeAdd
Trigger1 = Time = 34
Value = -Ceil(180*FVar(10))

[State 3222, TargetBind]
Type = TargetBind
Trigger1 = Time = 0
Time = 64
Pos = 20, -30

[State 3222, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 4
Channel = 7

[State 3222, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 34
Value = S100, 6
Channel = 7

[State 3222, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = Time = 34
Anim = 31070
ID = 31000
Pos = 30, -30
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3222, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time = 34
Anim = 31110
ID = 31000
Pos = 30, -30
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3222, Helper]
Type = Helper
Trigger1 = AnimTime = 0
Persistent = 0
PosType = P2
Pos = 0, 0
ID = 7043
StateNo = 7043
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3222, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3222, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 1048

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングハント　攻撃失敗
;--------------------------------------------------
[StateDef 3223]
Type = A
MoveType = I
Physics = N
Ctrl = 0
VelSet = 0, 0
SprPriority = 0

[State 3223, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time <= 10
Value = 43

[State 3223, NotHitBy]
Type = NotHitBy
Trigger1 = Time <= 10
Value = SCA
Time = 1

[State 3223, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = Time = 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 30, -30
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3223, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = Time = 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 30, -30
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

;--------------------速度設定
[State 3223, VelSet]
Type = VelSet
Trigger1 = Time = 10
X = -2.5
Y = -7

[State 3223, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time > 10
Physics = A

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングハント　着地
;--------------------------------------------------
[StateDef 3224]
Type = C
MoveType = I
Physics = C
Anim = 3224
Velset = 0, 0
SprPriority = 1

[State 3224, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3224, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100,19
Channel = 6

;--------------------終了
[State 3224, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]デーモンキングハント　やられ
;--------------------------------------------------
[StateDef 3225]
Type = A
MoveType= H
Physics = N
Ctrl = 0
VelSet = 0, 0
SprPriority = 2

[State 3225, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3225

[State 3225, PosAdd]
Type = Null;PosAdd
Trigger1 = Time = [34,63]
X = IfElse(Time%2=0, 1, -1)

[State 3225, PosAdd]
Type = PosAdd
Trigger1 = Time = 64
Y = -Const(Size.Head.Pos.Y)

[State 3225, ChangeState]
Type = ChangeState
Trigger1 = Time = 64
Value = 7046;7031

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングレイ　開始
;--------------------------------------------------
[StateDef 3240]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 3240
SprPriority = 1

;--------------------速度設定
[State 3240, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3240, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------霊力制御
[State 3240, VarAdd];霊力消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Var(41) = 0
Trigger1 = Time = 40
V = 40
Value = -500

[State 3240, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(41) = 0
V = 42
Value = 60

;--------------------超必殺効果
[State 3240, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 40
MoveTime = 40
Darken = 0
Pos = 0,-45
Anim = -1

[State 3240, Helper];壱符エフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30200
StateNo = 30200
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3240, PowerAdd]
Type = PowerAdd
Trigger1 = PalNo != [11,12]
Trigger1 = Time = 0
Value = -1000

[State 3240, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 12

[State 3240, Helper];カットイン　１Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 1
OwnPal = 1
PosType = Left
Pos = -220, Floor(170-ScreenPos Y)
Facing = 1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3240, Helper];カットイン　２Ｐ側
Type = Helper
Trigger1 = (TeamMode = Single) || (TeamMode = Turns)
Trigger1 = Time = 0
Trigger1 = TeamSide = 2
OwnPal = 1
PosType = Right
Pos = 220, Floor(170-ScreenPos Y)
Facing = -1
ID = 6920
StateNo = 6920
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3240, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3240, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------次へ
[State 3240, ChangeState]
Type = ChangeState
Trigger1 = Time = 40
Value = 3241

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングレイ　放出
;--------------------------------------------------
[StateDef 3241]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 3241
VelSet = 0, -4
SprPriority = 1

[State 3241, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 5, -110
ID = 6540
StateNo = 6540
Name = "StarBowBreak"

[State 3241, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 5, -110
ID = 6550
StateNo = 6550
Name = "StarBowBreak"

;--------------------速度設定
[State 3241, VelMul]
Type = VelMul
Trigger1 = Time > 0
Y = 0.9

[State 3241, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3241, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

;--------------------次へ
[State 3241, ChangeState]
Type = ChangeState
Trigger1 = Helper(6540),StateNo = 6549
Value = 3242

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]デーモンキングレイ　終了
;--------------------------------------------------
[StateDef 3242]
Type = A
MoveType = I
Physics = N
Ctrl = 0
SprPriority = 1

[State 3242, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

[State 3242, Gravity]
Type = Gravity
Trigger1 = Time >= 30

[State 3242, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 25
Value = 3242

[State 3242, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 3023

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]不夜城レッド　初期設定
;--------------------------------------------------
;各Varについて（St6420～6424共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6420]
Type = S
MoveType = A
Physics = N
Anim = 6420
SprPriority = 10

;--------------------諸数値初期化
[State 6420, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6420, VarSet];ヒット回数
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 12

;--------------------炎円
[State 6420, Explod]
Type = Explod
Trigger1 = Time = 0
IgnoreHitPause = 0
Anim = 6425
ID = 6425
Pos = 0, 0
PosType = P1
BindTime = -1
RemoveTime = -1
SuperMove = 0
Scale = 1.5, 1.5
SprPriority = 10

;--------------------次へ
[State 6420, ChangeState]
Type = ChangeState
Trigger1 = Time > 4
Value = 6421

;--------------------毎フレーム処理
[State 6420, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6420, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1, 1

[State 6420, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = 1

[State 6420, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]不夜城レッド　攻撃
;--------------------------------------------------
;各Varについて（St6420～6424共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6421]
Type = S
MoveType = A
Physics = N
SprPriority = 10

;--------------------攻撃設定
[State 6421, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Attr = S, HA
AnimType  = Hard
Air.AnimType = Back
Damage = Ceil(15*Parent,FVar(10)*Parent,FVar(11)), 2
GuardFlag = M
Guard.Dist = 80
;Priority = 6, Hit
SprPriority = 10
GetPower = 0, 0
GivePower = 0, 3
PauseTime = 0, 4
SparkXY = 0, Floor((P2Dist Y)-40)
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 32
Ground.Velocity = 0,-8
Guard.Velocity = -3
Air.Velocity = 0,-8
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 6421, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.98

[State 6421, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6421, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6421, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6421, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6421, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 6421, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 6421, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Persistent = 0
IgnoreHitPause = 1
Value = 7035

;--------------------次へ
[State 6421, ChangeState]
Type = ChangeState
Trigger1 = MoveContact
Value = 6422

;--------------------終了
[State 6421, ChangeState]
Type = ChangeState
Trigger1 = Var(1) > 98
Trigger2 = Root,MoveType = H
Value = 6423

;--------------------毎フレーム処理
[State 6421, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6421, ScreenBound]
Type = ScreenBound
Trigger1 = 1
IgnoreHitPause = 1
Value = 1
MoveCamera = 1, 1

[State 6421, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 6421, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]不夜城レッド　無力状態
;--------------------------------------------------
;各Varについて（St6420～6424共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6422]
Type = S
MoveType = A
Physics = N
SprPriority = 10

[State 6422, VarAdd]
Type = VarAdd
Trigger1 = Time = 0
V = 2
Value = -1

;--------------------次へ
[State 6422, ChangeState]
Type = ChangeState
Trigger1 = Time > 4
Trigger1 = Var(2) > 0
Value = 6421

;--------------------終了
[State 6422, ChangeState]
Type = ChangeState
Trigger1 = Var(1) > 98
Trigger2 = Root,MoveType = H
Value = 6423

;--------------------毎フレーム処理
[State 6422, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6422, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1, 1

[State 6422, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 6422, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]不夜城レッド　終了
;--------------------------------------------------
;各Varについて（St6420～6424共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6423]
Type = S
MoveType = I
Physics = N
Anim = 6421
SprPriority = 10

;--------------------炎円終了
[State 6423, RemoveExplod]
Type = RemoveExplod
Trigger1 = Time = 0
Trigger1 = NumExplod(6425) > 0
ID = 6425

[State 6423, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6426
ID = 6426
Pos = 0, 0
PosType = P1
BindTime = -1
SuperMove = 0
Scale = 1.5, 1.5
SprPriority = 10

;--------------------終了
[State 6423, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;--------------------毎フレーム処理
[State 6423, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6423, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1, 1

[State 6423, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]スカーレットデビル　初期設定
;--------------------------------------------------
;各Varについて（St6430～6434共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6430]
Type = S
MoveType = A
Physics = N
Anim = 6430
SprPriority = 10

;--------------------諸数値初期化
[State 6430, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6430, VarSet];ヒット回数
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 20

;--------------------炎円
[State 6430, Explod]
Type = Explod
Trigger1 = Time = 0
IgnoreHitPause = 0
Anim = 6425
ID = 6425
Pos = 0, 0
PosType = P1
BindTime = -1
RemoveTime = -1
SuperMove = 0
Scale = 2.0, 2.0
SprPriority = 10

;--------------------次へ
[State 6430, ChangeState]
Type = ChangeState
Trigger1 = Time > 4
Value = 6431

;--------------------毎フレーム処理
[State 6430, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6430, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1, 1

[State 6430, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = 1

[State 6430, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]スカーレットデビル　攻撃
;--------------------------------------------------
;各Varについて（St6430～6434共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6431]
Type = S
MoveType = A
Physics = N
SprPriority = 10

;--------------------攻撃設定
[State 6431, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Attr = S, HA
AnimType  = Hard
Air.AnimType = Back
Damage = Ceil(15*Parent,FVar(10)*Parent,FVar(11)), 2
GuardFlag = M
Guard.Dist = 95
;Priority = 6, Hit
SprPriority = 10
GetPower = 0, 0
GivePower = 0, 3
PauseTime = 0, 4
SparkXY = 0, Floor((P2Dist Y)-40)
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 32
Ground.Velocity = 0,-7
Guard.Velocity = -3
Air.Velocity = 0,-7
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 6431, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.98

[State 6431, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6431, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6431, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6431, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor(P2Dist X*0.8), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6431, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 6431, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 6431, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Persistent = 0
IgnoreHitPause = 1
Value = 7035

;--------------------次へ
[State 6431, ChangeState]
Type = ChangeState
Trigger1 = MoveContact
Value = 6432

;--------------------終了
[State 6431, ChangeState]
Type = ChangeState
Trigger1 = Var(1) > 154
Trigger2 = Root,MoveType = H
Value = 6433

;--------------------毎フレーム処理
[State 6431, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6431, ScreenBound]
Type = ScreenBound
Trigger1 = 1
IgnoreHitPause = 1
Value = 1
MoveCamera = 1, 1

[State 6431, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 6431, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]スカーレットデビル　無力状態
;--------------------------------------------------
;各Varについて（St6430～6434共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6432]
Type = S
MoveType = A
Physics = N
SprPriority = 10

[State 6432, VarAdd]
Type = VarAdd
Trigger1 = Time = 0
V = 2
Value = -1

;--------------------次へ
[State 6432, ChangeState]
Type = ChangeState
Trigger1 = Time > 4
Trigger1 = Var(2) > 0
Value = 6431

;--------------------終了
[State 6432, ChangeState]
Type = ChangeState
Trigger1 = Var(1) > 154
Trigger2 = Root,MoveType = H
Value = 6433

;--------------------毎フレーム処理
[State 6432, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6432, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1, 1

[State 6432, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 6432, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]スカーレットデビル　終了
;--------------------------------------------------
;各Varについて（St6430～6434共通）
;  Var( 1)	Time
;  Var( 2)	ヒット回数
;
;------------------------------
[StateDef 6433]
Type = S
MoveType = I
Physics = N
Anim = 6421
SprPriority = 10

;--------------------炎円終了
[State 6433, RemoveExplod]
Type = RemoveExplod
Trigger1 = Time = 0
Trigger1 = NumExplod(6425) > 0
ID = 6425

[State 6433, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6426
ID = 6426
Pos = 0, 0
PosType = P1
BindTime = -1
SuperMove = 0
Scale = 2.0, 2.0
SprPriority= 10

;--------------------終了
[State 6433, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;--------------------毎フレーム処理
[State 6433, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6433, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1, 1

[State 6433, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンキングクレイドル　輪
;--------------------------------------------------
;各Varについて（St6440独自）
;  Var( 1)	アニメランダム
;  Var( 2)	明度
; FVar( 1)	拡大率 X
; FVar( 2)	拡大率 Y
;
;------------------------------
[StateDef 6440]
Type = A
MoveType = I
Physics = N
Anim = 6025
SprPriority = 10

;--------------------アニメランダム
[State 6440, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 6440, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6025+Var(1)

;--------------------拡大率変更
[State 6440, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.30

[State 6440, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.10

[State 6440, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.024

[State 6440, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.06

[State 6440, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 15
Scale = FVar(1), FVar(2)

;--------------------明度変更
[State 6440, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 6440, VarAdd]
Type = VarAdd
Trigger1 = Time >= 12
V = 2
Value = -20

[State 6440, VarSet]
Type = VarSet
Trigger1 = Var(2) < 0
V = 2
Value = 0

[State 6440, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------毎フレーム処理
[State 6440, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6440, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------終了
[State 6440, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) <= 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンキングクレイドル　輪（逆）
;--------------------------------------------------
;各Varについて（St6441独自）
;  Var( 1)	アニメランダム
;  Var( 2)	明度
; FVar( 1)	拡大率 X
; FVar( 2)	拡大率 Y
;
;------------------------------
[StateDef 6441]
Type = A
MoveType = I
Physics = N
Anim = 6025
SprPriority = 10

;--------------------アニメランダム
[State 6441, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 6441, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6025+Var(1)

;--------------------拡大率変更
[State 6441, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.30

[State 6441, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.10

[State 6441, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.024

[State 6441, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.06

[State 6441, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -15
Scale = FVar(1), FVar(2)

;--------------------明度変更
[State 6441, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 6441, VarAdd]
Type = VarAdd
Trigger1 = Time >= 12
V = 2
Value = -20

[State 6441, VarSet]
Type = VarSet
Trigger1 = Var(2) < 0
V = 2
Value = 0

[State 6441, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------毎フレーム処理
[State 6441, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6441, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------終了
[State 6441, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) <= 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]ドラキュラクレイドル　炎円
;--------------------------------------------------
[StateDef 6445]
Type = A
MoveType = I
Physics = N
Anim = 6425
SprPriority = 10

;--------------------毎フレーム処理
[State 6445, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6445, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 105
Scale = 2.0, 6.0;1.2, 1.2

[State 6445, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6445, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != -0
Trigger2 = Floor(RootDist Y) != 20
X = Floor(RootDist X)+10
Y = Floor(RootDist Y)-30

;--------------------終了
[State 6445, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != [3051,3053]

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]ハートブレイク　演出用スピア
;--------------------------------------------------
;各Varについて（St6460独自）
;  Var( 1)	角度
;  Var( 2)	壱符 or 弐符
;
;------------------------------
[StateDef 6460]
Type = A
MoveType = I
Physics = N
Anim = 6460
SprPriority = 10

;--------------------壱符 or 弐符
[State 6460, VarSet]
Type = VarSet
Trigger1 = Time = 0
Persistent = 0
V = 2
Value = IfElse((Root,Var(12)=3070),1,0)

;--------------------終了
[State 6460, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != 119
Trigger2 = Root,MoveType = H
Trigger3 = Root,Anim = 3061
Trigger3 = Root,MoveType = A
Trigger3 = Root,AnimElem = 7

;--------------------角度設定
[State 6460, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6460, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3061
Trigger1 = Root,MoveType = A
Trigger1 = Root,AnimElem = 1
Persistent = 0
V = 1
Value = 58

[State 6460, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3061
Trigger1 = Root,MoveType = A
Trigger1 = Root,AnimElem = 2
Persistent = 0
V = 1
Value = 70

[State 6460, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3061
Trigger1 = Root,MoveType = A
Trigger1 = Root,AnimElem = 5
Persistent = 0
V = 1
Value = 108

[State 6460, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3061
Trigger1 = Root,MoveType = A
Trigger1 = Root,AnimElem = 6
Persistent = 0
V = 1
Value = 157

;--------------------位置設定
[State 6460, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 0
Time = 1
Facing = 1
Pos = 0, -91

[State 6460, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 58
Time = 1
Facing = 1
Pos = -38, -46

[State 6460, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 70
Time = 1
Facing = 1
Pos = -52, -33

[State 6460, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 108
Time = 1
Facing = 1
Pos = -28, -66

[State 6460, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 157
Time = 1
Facing = 1
Pos = 45, -80

;--------------------毎フレーム処理
[State 6460, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6460, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6460, AngleDraw]
Type = AngleDraw
Trigger1 = Var(2) = 0
Value = -Var(1)
Scale = 1.2, 1.2

[State 6460, AngleDraw]
Type = AngleDraw
Trigger1 = Var(2) = 1
Value = -Var(1)
Scale = 1.5, 1.5

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]ハートブレイク　弾　攻撃
;--------------------------------------------------
[StateDef 6461]
Type = A
MoveType = A
Physics = N
Anim = 6461
SprPriority = 10

;--------------------速度設定
[State 6461, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 22.5
Y = 0

;--------------------螺旋エフェクト
[State 6461, Explod]
Type = Explod
Trigger1 = Time = 0
Persistent = 0
IgnoreHitPause = 0
Anim = 6465
ID = 6465
Pos = -60, -5
PosType = P1
Facing = 1
BindTime = -1
SuperMove = 0
SprPriority = 10
Scale = 1, 1

;--------------------攻撃設定
[State 6461, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, HP
AnimType  = Hard
Air.AnimType = Back
Damage = Ceil(180*Parent,FVar(10)*Parent,FVar(11)), 35
GuardFlag = H
Guard.Dist = 320
;Priority = 6, Hit
SprPriority = 10
GetPower = 0, 0
GivePower = 0, 50
PauseTime = 0, 1
SparkXY = 0, 0
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 32
Ground.Velocity = -9,-4
Guard.Velocity = -9
Air.Velocity = -9,-4
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 6461, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.75

[State 6461, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31050
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6461, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6461, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6461, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6461, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 7

[State 6461, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------次へ
[State 6461, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-300,620])
Value = 6462

;--------------------毎フレーム処理
[State 6461, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6461, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

[State 6461, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = -180
Scale = 1.2, 1.2

[State 6461, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]ハートブレイク　弾　消滅
;--------------------------------------------------
[StateDef 6462]
Type = A
MoveType = I
Physics = N
SprPriority = 10

[State 6462, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible

[State 6462, RemoveExplod]
Type = RemoveExplod
Trigger1 = NumExplod(6465) > 0
ID = 6465

[State 6461, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]スピア・ザ・グングニル　弾　攻撃
;--------------------------------------------------
[StateDef 6471]
Type = A
MoveType = A
Physics = N
Anim = 6471
SprPriority = 10

;--------------------速度設定
[State 6471, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 22.5
Y = 0

;--------------------螺旋エフェクト
[State 6471, Explod]
Type = Explod
Trigger1 = Time = 0
Persistent = 0
IgnoreHitPause = 0
Anim = 6465
ID = 6465
Pos = -80, 0
PosType = P1
Facing = 1
BindTime = -1
SuperMove = 0
SprPriority = 10
Scale = 1.2, 1.2

;--------------------攻撃設定
[State 6471, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, HP
AnimType  = Hard
Air.AnimType = Back
Damage = Ceil(310*Parent,FVar(10)*Parent,FVar(11)), 60
GuardFlag = H
Guard.Dist = 320
;Priority = 6, Hit
SprPriority = 10
GetPower = 0, 0
GivePower = 0, 50
PauseTime = 0, 1
SparkXY = 0, 0
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 32
Ground.Velocity = -9,-4
Guard.Velocity = -9
Air.Velocity = -9,-4
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 6471, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.50

[State 6471, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31050
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6471, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6471, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6471, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor(50+0.75*(P2Dist X)-50), Floor(0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6471, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 7

[State 6471, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------次へ
[State 6471, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-300,620])
Value = 6462

;--------------------毎フレーム処理
[State 6471, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6471, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

[State 6471, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = -180
Scale = 1.5, 1.5

[State 6471, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンキングレイ　初期設定
;--------------------------------------------------
[StateDef 6540]
Type = A
MoveType = A
Physics = N
Anim = 6540
SprPriority = 10

;--------------------諸数値設定
[State 6540, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6540, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 2

[State 6540, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = -135

;-------------------- 終了
[State 6540, ChangeState]
Type = ChangeState
Trigger1 = Time > 0
Value = 6545

;-------------------- 毎フレーム処理
[State 6540, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6540, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6540, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = Var(3)
Scale = 1.5, Var(2)*0.02

[State 6540, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 1
Pos = 5, -110

[State 6540, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンキングレイ　攻撃
;--------------------------------------------------
[StateDef 6545]
Type = A
MoveType = A
Physics = N
SprPriority = 10

[State 6545, VarRandom];ヒットエフェクト表示位置ランダム化
Type = VarRandom
Trigger1 = 1
V = 20
Range = -5, 5

[State 6545, VarRandom];ヒットエフェクト表示位置ランダム化
Type = VarRandom
Trigger1 = 1
V = 21
Range = -5, 5

;--------------------攻撃設定
[State 6545, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Attr = S, HA
AnimType  = Hard
Air.AnimType = Back
Damage = Ceil(80*Parent,FVar(10)*Parent,FVar(11)), 8
GuardFlag = MA
Guard.Dist = 320
;Priority = 6, Hit
SprPriority = 10
GetPower = 0, 0
GivePower = 0, 3
PauseTime = 0, 4
Guard.PauseTime = 0, 0
SparkXY = 0, Floor((P2Dist Y)-40)
Ground.Type = High
Ground.SlideTime = 24
Ground.HitTime  = 32
Ground.Velocity = -4,-6
Guard.Velocity = -8
Air.Velocity = -4,-6
AirGuard.Velocity = -6,-4
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 6545, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.60

[State 6545, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = Var(20)+Floor(P2Dist X), Var(21)+Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6545, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Var(20)+Floor(P2Dist X), Var(21)+Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6545, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Var(20)+Floor(P2Dist X), Var(21)+Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6545, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Var(20)+Floor(P2Dist X), Var(21)+Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6545, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3;8

[State 6545, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;-------------------- 終了
[State 6545, ChangeState]
Type = ChangeState
Trigger1 = Var(1) >= 70
Trigger2 = Root,MoveType = H
Trigger2 = Root,StateNo != [120,159]
Value = 6549

;-------------------- 無力状態ステートへ
[State 6545, ChangeState]
Type = ChangeState
Trigger1 = MoveContact
Value = 6547

;-------------------- 毎フレーム処理
[State 6545, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6545, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6545, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = Var(3)
Scale = 1.5, Var(2)*0.02

[State 6545, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 1
Pos = 5, -110

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 6545, PlaySnd]
Type = PlaySnd
Trigger1 = Var(1) = 10
Persistent = 0
Value = S206, 14

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = Var(1) < 10
V = 2
Value = 2

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [80,90)
V = 3
Value = 2

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [60,80)
V = 3
Value = 3

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [45,60)
V = 3
Value = 6

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [-45,45)
V = 3
Value = 8

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [-120,-45)
V = 3
Value = 6

[State 6545, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [-135,-120)
V = 3
Value = 3

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンキングレイ　無力状態
;--------------------------------------------------
[StateDef 6547]
Type = A
MoveType = A
Physics = N
SprPriority = 10

;-------------------- 終了
[State 6547, ChangeState]
Type = ChangeState
Trigger1 = Var(1) >= 70
Trigger2 = Root,MoveType = H
Trigger2 = Root,StateNo != [120,159]
Value = 6549

;-------------------- 攻撃ステートへ戻る
[State 6547, ChangeState]
Type = ChangeState
Trigger1 = Time > 0
Value = 6545

;-------------------- 毎フレーム処理
[State 6547, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6547, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6547, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = Var(3)
Scale = 1.5, Var(2)*0.02

[State 6547, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 1
Pos = 5, -110

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 6547, PlaySnd]
Type = PlaySnd
Trigger1 = Var(1) = 10
Persistent = 0
Value = S206, 14

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = Var(1) < 10
V = 2
Value = 2

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [80,90)
V = 3
Value = 2

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [60,80)
V = 3
Value = 3

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [45,60)
V = 3
Value = 6

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [-45,45)
V = 3
Value = 8

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [-120,-45)
V = 3
Value = 6

[State 6547, VarAdd]
Type = VarAdd
Trigger1 = Var(1) >= 20
Trigger1 = Var(3) = [-135,-120)
V = 3
Value = 3

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンキングレイ　終了
;--------------------------------------------------
[StateDef 6549]
Type = A
MoveType = I
Physics = N
SprPriority = 10

[State 6549, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = -1

[State 6549, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) = 0

;-------------------- 毎フレーム処理
[State 6549, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6549, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6549, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = Var(3)
Scale = 1.5, Var(2)*0.02

[State 6549, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]デーモンキングレイ　光球
;--------------------------------------------------
[StateDef 6550]
Type = A
MoveType = I
Physics = N
Anim = 6360
SprPriority = 10

;--------------------光球拡大率
[State 6550, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 50

[State 6550, VarAdd]
Type = VarAdd
Trigger1 = Time = [1,5]
V = 1
Value = 10

[State 6550, VarRandom]
Type = VarRandom
Trigger1 = Time > 5
Trigger1 = Root,StateNo = 3241
V = 1
Range = 120, 150

[State 6550, VarAdd]
Type = VarAdd
Trigger1 = Root,StateNo != 3241
V = 1
Value = -5

[State 6550, VarSet]
Type = VarSet
Trigger1 = Var(1) < 0
V = 1
Value = 0

;-------------------- 毎フレーム処理
[State 6550, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6550, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6550, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = Var(1)*0.01, Var(1)*0.01

[State 6550, BindToRoot]
Type = BindToRoot
Trigger1 = Root,MoveType != H
Time = 1
Pos = 5, -110

;-------------------- 終了
[State 6550, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0
