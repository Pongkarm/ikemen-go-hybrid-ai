
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]AI符宣言
;--------------------------------------------------
[StateDef 3500]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3000
SprPriority = 1

[State 3500, Turn]
Type = Turn
Trigger1 = Time = 0
Trigger1 = P2Dist X < -5

;--------------------霊力制御
[State 3500, VarSet];霊力回復
Type = VarSet
Trigger1 = Time = 0
V = 40
Value = 1000

;--------------------速度設定
[State 3500, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3500, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------超必殺効果
[State 3500, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 5
Value = S100, 12
Channel = 6

[State 3500, LifeSet]
Type = LifeSet
Trigger1 = AnimElem = 5
Value = 10000

[State 3500, Helper];カットイン（１Ｐ側）
Type = Helper
Trigger1 = TeamSide = 1
Trigger1 = AnimElem = 5
Persistent = 0
Facing = IfElse(Facing=1, 1, -1)
OwnPal = 1
PosType = P1
Pos = IfElse(Facing=1,(-Floor(BackEdgeDist+20)),(Floor(FrontEdgeDist+20))), Floor(170-ScreenPos Y)
ID = 6925
StateNo = 6925
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3500, Helper];カットイン（２Ｐ側）
Type = Helper
Trigger1 = TeamSide = 2
Trigger1 = AnimElem = 5
Persistent = 0
Facing = IfElse(Facing=1, -1, 1)
OwnPal = 1
PosType = P1
Pos = IfElse(Facing=1,(Floor(FrontEdgeDist+20)),(-Floor(BackEdgeDist+20))), Floor(170-ScreenPos Y)
ID = 6925
StateNo = 6925
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3500, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

;--------------------ストーリーモード制御
[State 3500, VarSet];CPU符発動
Type = VarSet
Trigger1 = AnimElem = 5
V = 46
Value = 1

[State 3500, VarAdd];符変更
Type = VarAdd
Trigger1 = AnimElem = 5
V = 52
Value = 1

;--------------------アーマーヘルパー
[State 3500, Helper]
Type = Helper
Trigger1 = AnimTime = 0
Trigger1 = NumHelper(6965) = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6965
StateNo = 6965
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------次へ
[State 3500, Turn]
Type = Turn
Trigger1 = AnimTime = 0
Trigger1 = P2Dist X < -5

[State 3500, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3500+(20*Var(52))

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]AI符宣言　次試合宣言用
;--------------------------------------------------
[StateDef 3501]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3000
SprPriority = 1

[State 3501, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

;--------------------霊力制御
[State 3501, VarSet];霊力回復
Type = VarSet
Trigger1 = Time = 0
V = 40
Value = 1000

;--------------------超必殺効果
[State 3501, PlaySnd]
Type = PlaySnd
Trigger1 = Anim = 3000
Trigger1 = AnimElem = 5
Value = S100, 12
Channel = 6

[State 3501, Helper];カットイン（１Ｐ側）
Type = Helper
Trigger1 = TeamSide = 1
Trigger1 = AnimElem = 5
Persistent = 0
Facing = IfElse(Facing=1, 1, -1)
OwnPal = 1
PosType = P1
Pos = IfElse(Facing=1,(-Floor(BackEdgeDist+20)),(Floor(FrontEdgeDist+20))), Floor(170-ScreenPos Y)
ID = 6925
StateNo = 6925
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3501, Helper];カットイン（２Ｐ側）
Type = Helper
Trigger1 = TeamSide = 2
Trigger1 = AnimElem = 5
Persistent = 0
Facing = IfElse(Facing=1, -1, 1)
OwnPal = 1
PosType = P1
Pos = IfElse(Facing=1,(Floor(FrontEdgeDist+20)),(-Floor(BackEdgeDist+20))), Floor(170-ScreenPos Y)
ID = 6925
StateNo = 6925
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3501, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3501, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------ストーリーモード制御
[State 3501, VarSet];CPU符発動
Type = VarSet
Trigger1 = Anim = 3000
Trigger1 = AnimElem = 5
V = 46
Value = 1

[State 3501, VarSet];CPU符発動
Type = VarSet
Trigger1 = Time = 0
V = 52
Value = 1

;--------------------終了
[State 3501, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 3000
Trigger1 = AnimTime = 0
Value = 0

[State 3501, ChangeState]
Type = ChangeState
Trigger1 = Time = 145
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]AI符宣言　次試合再宣言用
;--------------------------------------------------
[StateDef 3502]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3000
SprPriority = 1

[State 3502, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

;--------------------霊力制御
[State 3502, VarSet];霊力回復
Type = VarSet
Trigger1 = Time = 0
V = 40
Value = 1000

;--------------------超必殺効果
[State 3502, PlaySnd]
Type = PlaySnd
Trigger1 = Anim = 3000
Trigger1 = AnimElem = 5
Value = S100, 12
Channel = 6

[State 3502, Helper];カットイン（１Ｐ側）
Type = Helper
Trigger1 = TeamSide = 1
Trigger1 = AnimElem = 5
Persistent = 0
Facing = IfElse(Facing=1, 1, -1)
OwnPal = 1
PosType = P1
Pos = IfElse(Facing=1,(-Floor(BackEdgeDist+20)),(Floor(FrontEdgeDist+20))), Floor(170-ScreenPos Y)
ID = 6925
StateNo = 6925
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3502, Helper];カットイン（２Ｐ側）
Type = Helper
Trigger1 = TeamSide = 2
Trigger1 = AnimElem = 5
Persistent = 0
Facing = IfElse(Facing=1, -1, 1)
OwnPal = 1
PosType = P1
Pos = IfElse(Facing=1,(Floor(FrontEdgeDist+20)),(-Floor(BackEdgeDist+20))), Floor(170-ScreenPos Y)
ID = 6925
StateNo = 6925
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 3502, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3502, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------ストーリーモード制御
[State 3502, VarSet];CPU符発動
Type = VarSet
Trigger1 = Anim = 3000
Trigger1 = AnimElem = 5
V = 46
Value = 1

[State 3502, VarSet];符変更
Type = Null;VarSet
Trigger1 = Var(52) > 5
V = 52
Value = 5

;--------------------終了
[State 3502, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 3000
Trigger1 = AnimTime = 0
Value = 0

[State 3502, ChangeState]
Type = ChangeState
Trigger1 = Time = 145
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]符宣言準備①　落下
;--------------------------------------------------
[StateDef 3505]
Type = A
MoveType = I
Physics = N
Anim = IfElse(SelfAnimExist(5035), 5035, 5050)
Ctrl = 0
VelSet = -3, -4

[State 3505, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value = 5050

[State 3505, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3505, VarSet];CPU符停止
Type = VarSet
Trigger1 = Time = 0
V = 46
Value = 0

[State 3505, 1]
Type = Gravity
Trigger1 = 1

[State 3505, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 3506

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]符宣言準備②　地面に衝突
;--------------------------------------------------
[StateDef 3506]
Type = L
MoveType = I
Physics = N
Anim = 5100

[State 3506, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3506, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3506, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 3506, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.3

[State 3506, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 11
Channel = 6

[State 3506, EnvShake]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 100
Ampl = 3

[State 3506, PosFreeze]
Type = PosFreeze
Trigger1 = 1

[State 3506, VarSet];CPU符停止
Type = VarSet
Trigger1 = Time = 0
V = 46
Value = 0

[State 3506, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3507

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]符宣言準備③　跳ね上がり
;--------------------------------------------------
[StateDef 3507]
Type = L
MoveType = I
Physics = N
Anim = 5160

[State 3507, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3507, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3507, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = -3.36

[State 3507, VelAdd]
Type = VelAdd
Trigger1 = Time > 0
Y = .42

[State 3507, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 3508

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]符宣言準備④　横たわる
;--------------------------------------------------
[StateDef 3508]
Type = L
MoveType = I
Physics = N
Anim = 5170
VelSet = 0, 0

[State 3508, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3508, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3508, VarSet];CPU符停止
Type = VarSet
Trigger1 = Time = 0
V = 46
Value = 0

[State 3508, ChangeAnim]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Value = 5110
Persistent = 0

[State 3508, ChangeState]
Type = ChangeState
Trigger1 = Time = 60
Value = 3509

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]符宣言準備⑤　起き上がり
;--------------------------------------------------
[StateDef 3509]
Type = L
MoveType = I
Physics = N
Anim = 5120

[State 3509, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3509, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = IfElse(RoundState>2, 0, 3500)
Ctrl = IfElse(RoundState>2, 1, 0)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペルカード　分岐
;--------------------------------------------------
[StateDef 3510]
Type = U
MoveType = U
Physics = U
Ctrl = 0
SprPriority = 1

;--------------------アーマーヘルパー
[State 3510, Helper]
Type = Helper
Trigger1 = NumHelper(6965) = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6965
StateNo = 6965
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------次へ
[State 3510, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = Random%3 = 0
Value = 3511

[State 3510, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 3500+(20*Var(52))

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペル専用ダッシュ　分岐
;--------------------------------------------------
[StateDef 3511]
Type = S
MoveType = A
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------次へ
[State 3511, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 3512+(3*(Random%2))

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペル専用ダッシュ　開始
;--------------------------------------------------
[StateDef 3512]
Type = S
MoveType= I
Physics = S
Ctrl = 0
VelSet = 0,0
Anim = 100
SprPriority = 0

;--------------------
;グレイズ技多重ステートへ移行
[State 3512, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3512, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペル専用ダッシュ　飛翔
;--------------------------------------------------
[StateDef 3513]
Type = A
MoveType= I
Physics = N
VelSet = 7.5,-10.2
Anim = 101
SprPriority = 0

;--------------------
;グレイズ技多重ステートへ移行
[State 3513, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3513, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペル専用ダッシュ　終了
;--------------------------------------------------
[StateDef 3514]
Type = S
MoveType= I
Physics = S
VelSet = 0, 0
Anim = 102
SprPriority = 0

;--------------------
;グレイズ技多重ステートへ移行
[State 3514, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3514, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペル専用バックダッシュ　開始
;--------------------------------------------------
[StateDef 3515]
Type = S
MoveType= I
Physics = S
PowerAdd= 0
Ctrl = 0
VelSet = 0,0
Anim = 105
SprPriority = 0

;--------------------
;グレイズ技多重ステートへ移行
[State 3515, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3515, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペル専用バックダッシュ　飛翔
;--------------------------------------------------
[StateDef 3516]
Type = A
MoveType= I
Physics = N
VelSet = -11,-17
Anim = 106
SprPriority = 0

;--------------------
;グレイズ技多重ステートへ移行
[State 3516, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3516, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]CPUスペル専用バックダッシュ　終了
;--------------------------------------------------
[StateDef 3517]
Type = S
MoveType= I
Physics = S
VelSet = 0, 0
Anim = 107
SprPriority = 0

;--------------------
;グレイズ技多重ステートへ移行
[State 3517, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 3517, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]バッドレディスクランブル　分岐
;--------------------------------------------------
[StateDef 3520]
Type = S
MoveType = I
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------次へ
[State 3520, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = P2Dist X = [5, 100]
Trigger1 = Random%100 = [0,10]
Value = 3525

[State 3520, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 3521

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中バッドレディスクランブル　開始
;--------------------------------------------------
[StateDef 3521]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 40
SprPriority = 1

[State 3521, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3521, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 40
Trigger1 = AnimTime = 0
Value = IfElse((Random%100<60), 41, 43)

[State 3521, VelSet]
Type = VelSet
Trigger1 = (Anim = 41) || (Anim = 43)
Trigger1 = AnimElem = 1
X = IfElse((Anim=41), 15, -15)
Y = -6

[State 3521, StateTypeSet]
Type = StateTypeSet
Trigger1 = (Anim = 41) || (Anim = 43)
Trigger1 = AnimElem = 1
StateType = A
Physics = N

;--------------------効果音
[State 3521, PlaySnd]
Type = PlaySnd
Trigger1 = (Anim = 41) || (Anim = 43)
Trigger1 = AnimElem = 1
Value = S206, 5

[State 3521, Helper];バックダッシュエフェクト
Type = Helper
Trigger1 = Anim = 41
Trigger1 = AnimElem = 1
Persistent = 0
OwnPal = 1
Facing = 1
PosType = P1
Pos = 12, -33
ID = 30020
StateNo = 30021
Name = " "

[State 3521, Helper];バックダッシュエフェクト
Type = Helper
Trigger1 = Anim = 43
Trigger1 = AnimElem = 1
Persistent = 0
OwnPal = 1
Facing = -1
PosType = P1
Pos = 12, -33
ID = 30020
StateNo = 30021
Name = " "

[State 3521, AfterImage]
Type = AfterImage
Trigger1 = (Anim = 41) || (Anim = 43)
Trigger1 = AnimElem = 1
Time = 50
Length = 8
PalBright = 0, 0, 0
PalContrast = 128, 0, 0
PalAdd = -30, -30, -30
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

;--------------------次へ
[State 3521, ChangeState]
Type = ChangeState
TriggerAll = Pos Y < -100
Trigger1 = Anim = 41
Trigger1 = FrontEdgeDist < 5
Trigger2 = Anim = 43
Trigger2 = BackEdgeDist < 5
Trigger3 = Time > 60
Value = 3522

;--------------------毎フレーム処理
[State 3521, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

[State 3521, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 3521, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中バッドレディスクランブル　壁張り付き
;--------------------------------------------------
[StateDef 3522]
Type = A
MoveType = I
Physics = N
Ctrl = 0
Anim = 1041
SprPriority = 1

[State 3522, Turn]
Type = Turn
Trigger1 = Time = 0
Trigger1 = Vel X > 0

;--------------------速度設定
[State 3522, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------壁張り付き処理
[State 3522, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 22
Value = Floor(BackEdgeDist)

[State 3522, PosAdd]
Type = PosAdd
Trigger1 = Time > 0
Trigger1 = Var(22) <= 5
X = Floor(Var(22)-BackEdgeDist)

[State 3522, VarSet]
Type = VarSet
Trigger1 = Time > 0
Trigger1 = Floor(BackEdgeDist) <= 5
V = 22
Value = Floor(BackEdgeDist)

[State 3522, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
Trigger1 = Var(22) > 5
Trigger1 = BackEdgeDist > 5
X = IfElse(BackEdgeDist<15, -Floor(BackEdgeDist), -15)

[State 3522, PosAdd]
Type = PosAdd
Trigger1 = Time > 0
Trigger1 = Var(22) > 5
Trigger1 = BackEdgeDist > 5
X = IfElse(BackEdgeDist-5>4, -8, -4)

;--------------------突撃角度設定
[State 3522, VarSet]
Type = VarSet
Trigger1 = Time = 40
FV = 15
Value = IfElse((Pos Y>-120), 20, IfElse((Pos Y>-240), 25, 30))

;--------------------次へ
[State 3522, AfterImage]
Type = AfterImage
Trigger1 = Time > 40
Time = 80
Length = 8
PalBright = 0, 0, 0
PalContrast = 128, 0, 0
PalAdd = -30, -30, -30
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

[State 3522, ChangeState]
Type = ChangeState
Trigger1 = Time > 40
Value = 3523

;--------------------毎フレーム処理
[State 3522, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

[State 3522, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 3522, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中バッドレディスクランブル　攻撃
;--------------------------------------------------
[StateDef 3523]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 3520
SprPriority = 1

[State 3523, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 2
Value = S206, 11

[State 3523, VelSet]
Type = VelSet
Trigger1 = Time = [2,9]
X = (Time+3)*Cos(FVar(15)*Pi/180)
Y = (Time+3)*Sin(FVar(15)*Pi/180)

;--------------------攻撃設定
[State 3523, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = A, HA
Damage = 200, 200
AnimType = Hard
Air.AnimType = Back
GuardFlag = 
Guard.Dist = 0
Priority = 6, Hit
GetPower = 0, 0
GivePower = 0, 3
PauseTime = 0, 0
SparkXY = 0, -20
Ground.Type = High
Ground.SlideTime = 18
Ground.HitTime  = 24
Ground.Velocity = -8,-6
Guard.Velocity = -8
Air.Velocity = -8,-6
Fall = 1
Air.Fall = 1
Fall.Recover = 0
GetPower  = 0, 0
GivePower = 0, 0

;--------------------ヒット後処理
[State 3523, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.80

[State 3523, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 50, -10
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3523, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 20
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 50, -10
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 3523, VarSet];ヒット音
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 4

;--------------------次へ
[State 3523, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 3524

;--------------------毎フレーム処理
[State 3523, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

[State 3523, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 3523, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

[State 3523, Helper]
Type = Helper
Trigger1 = NumHelper(6440) < 8
Trigger1 = Time%4 = 2
OwnPal = 1
PosType = P1
Pos = 35,-13
ID = 6440
StateNo = 6441
Name = "BadLadyScramble"

[State 3523, Helper];小赤弾　出現
Type = Helper
Trigger1 = NumHelper(6620) < 8
Trigger1 = Time%4 = 2
OwnPal = 1
PosType = P1
Pos = 10, -40
ID = 6620
StateNo = 6620
Name = "SmallRedBall"

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中バッドレディスクランブル　終了
;--------------------------------------------------
[StateDef 3524]
Type = C
MoveType = I
Physics = N
Ctrl = 0
Anim = 3521
SprPriority = 0
MoveHitPersist = 1

;--------------------速度設定
[State 3524, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3524, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------終了
[State 3524, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]地上バッドレディスクランブル　開始
;--------------------------------------------------
[StateDef 3525]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3040
SprPriority = 1

;--------------------諸数値初期化
[State 3525, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------速度設定0
[State 3525, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3525, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------アニメ変更
[State 3525, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 3040
Trigger1 = AnimTime = 0
Value = 3041

;--------------------諸数値変化
[State 3525, VarAdd];Time
Type = VarAdd
Trigger1 = Anim = 3041
V = 20
Value = 1

[State 3525, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 3041
StateType = A
Physics = N

;--------------------速度設定1
[State 3525, VelSet]
Type = VelSet
Trigger1 = Anim = 3041
Trigger1 = AnimElem = 1, =1
X = 10
Y = -4

;--------------------効果音
[State 3525, PlaySnd]
Type = PlaySnd
Trigger1 = Anim = 3041
Trigger1 = AnimElem = 1, =1
Value = S206, 11

[State 3525, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Trigger2 = Anim = 3041
Trigger2 = AnimElem = 1, =1
Time = 40
Length = 8
PalBright = 0, 0, 0
PalContrast = 128, 0, 0
PalAdd = -30, -30, -30
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

;--------------------次へ
[State 3525, ChangeState]
Type = ChangeState
Trigger1 = Anim = 3041
Trigger1 = AnimElem = 2
Value = 3526

;--------------------毎フレーム処理
[State 3525, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 3525, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]地上バッドレディスクランブル　攻撃
;--------------------------------------------------
[StateDef 3526]
Type = A
MoveType = A
Physics = N
SprPriority = 1

;--------------------攻撃設定
[State 3526, HitDef]
Type = HitDef
Trigger1 = Var(34)
Persistent = 0
Attr = A, HA
Damage = Ceil(20*FVar(10)), Ceil(20*FVar(10))
AnimType = Hard
Air.AnimType = Back
GuardFlag = 
Guard.Dist = 0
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
[State 3526, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.98

[State 3526, Explod];ヒットエフェクトＡ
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

[State 3526, Explod];ヒットエフェクトＢ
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

[State 3526, Explod];ガードエフェクトＡ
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

[State 3526, Explod];ガードエフェクトＢ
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

[State 3526, VarSet];ヒット音
Type = VarSet
Trigger1 = MoveHit
IgnoreHitPause = 1
V = 17
Value = 3

[State 3526, VarSet];ガード音
Type = VarSet
Trigger1 = MoveGuarded
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------次へ
[State 3526, ChangeState]
Type = ChangeState
Trigger1 = Var(20) >= 42
Value = 3528

[State 3526, ChangeState]
Type = ChangeState
Trigger1 = MoveContact
Value = 3527

;--------------------毎フレーム処理
[State 3526, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3526, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

[State 3526, Helper]
Type = Helper
Trigger1 = NumHelper(6440) < 8
Trigger1 = Var(20)%4 = 2
OwnPal = 1
PosType = P1
Pos = 35,-33
ID = 6440
StateNo = 6440
Name = "BadLadyScramble"

[State 3526, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 20
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]地上バッドレディスクランブル　無力状態
;--------------------------------------------------
[StateDef 3527]
Type = A
MoveType = A
Physics = N
SprPriority = 1

;--------------------次へ
[State 3527, ChangeState]
Type = ChangeState
Trigger1 = Var(20) >= 42
Value = 3528

[State 3527, ChangeState]
Type = ChangeState
Trigger1 = Time > 0
Value = 3526

;--------------------毎フレーム処理
[State 3527, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = , AA, AT
Time = 3

[State 3527, Width]
Type = Width
Trigger1 = 1
Edge = 30, 10
Player = 30, 10

[State 3527, Helper]
Type = Helper
Trigger1 = NumHelper(6440) < 8
Trigger1 = Var(20)%4 = 2
OwnPal = 1
PosType = P1
Pos = 35,-33
ID = 6440
StateNo = 6440
Name = "BadLadyScramble"

[State 3527, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 20
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]地上バッドレディスクランブル　終了
;--------------------------------------------------
[StateDef 3528]
Type = A
MoveType = I
Physics = N
Anim = 3042
SprPriority = 0

;--------------------速度設定
[State 3528, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.5

[State 3528, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

;--------------------次へ
[State 3528, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 3529

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]地上バッドレディスクランブル　着地
;--------------------------------------------------
[StateDef 3529]
Type = S
MoveType = I
Physics = S
Anim = 3023
SprPriority = 0

;--------------------速度設定
[State 3529, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3529, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------終了
[State 3529, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]マイハートブレイク　開始
;--------------------------------------------------
[StateDef 3540]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3540
SprPriority = 1

;--------------------速度設定
[State 3540, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 3540, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------演出
[State 3540, Helper]
Type = Helper
Trigger1 = Time = 0
OwnPal = 1
PosType = P1
Pos = 0,-91
ID = 6640
StateNo = 6640
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = "MyHeartBreak"

[State 3540, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S206, 9

[State 3540, Helper]
Type = Helper
Trigger1 = Time = 40
OwnPal = 1
PosType = P1
Pos = 0, -70
ID = 6641
StateNo = 6641
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = "MyHeartBreak"

[State 3540, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 100
Length = 8
PalBright = 0, 0, 0
PalContrast = 128, 0, 0
PalAdd = -30, -30, -30
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

;--------------------射出方向分岐
; 0:前方向
; 1:斜方向
[State 3540, VarSet]
Type = VarSet
Trigger1 = Time = 39
Trigger1 = NumEnemy > 0
V = 20
Value = IfElse((P2StateType=A), 1, 0)

[State 3540, VarSet]
Type = VarSet
Trigger1 = Time = 39
Trigger1 = Random%10 = [0,1]
V = 20
Value = IfElse((Var(20)=1), 0, 1)

;--------------------次へ
[State 3540, ChangeState]
Type = ChangeState
Trigger1 = Time >= 80
Value = 3541

;--------------------毎フレーム処理
[State 3540, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]マイハートブレイク　投げ
;--------------------------------------------------
[StateDef 3541]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 3541
SprPriority = 1

;--------------------演出
[State 3541, AttackDist]
Type = AttackDist
Trigger1 = Animelem = 2, >=0
Trigger1 = Animelem = 4, <0
Value = 320

[State 3541, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S206, 8

[State 3541, Helper]
Type = Helper
Trigger1 = AnimElem = 3
PauseMoveTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 105,-67
ID = 6645
StateNo = 6645
Size.XScale = 1.2
Size.YScale = 1.2
Name = "MyHeartBreak"

;--------------------次へ
[State 3541, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 6
Value = 3542

;--------------------毎フレーム処理
[State 3541, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]マイハートブレイク　終了
;--------------------------------------------------
[StateDef 3542]
Type = S
MoveType = I
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------終了
[State 3542, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]AIスペル　小赤弾　初期設定（俯角0～50）
;--------------------------------------------------
;各Varについて（St6620～6629共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6620]
Type = A
MoveType = A
Physics = N
Anim = 6620
SprPriority = 10

;--------------------諸数値設定
[State 6620, VarRandom];移動方向
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 500

[State 6620, VarRandom];速度
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 40, 60

[State 6620, VarRandom];大きさ
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 200, 400

;--------------------速度設定
[State 6620, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 0.1*Var(2)*Cos(0.1*Var(1)*(Pi/180))
Y = 0.1*Var(2)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6620, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6625

;--------------------毎フレーム処理
[State 6620, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6620, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6620, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]AIスペル　小赤弾　初期設定（前方広角15）
;--------------------------------------------------
;各Varについて（St6620～6629共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6621]
Type = A
MoveType = A
Physics = N
Anim = 6620
SprPriority = 10

;--------------------諸数値設定
[State 6621, VarRandom];移動方向
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -150, 150

[State 6621, VarRandom];速度
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 40, 60

[State 6621, VarRandom];大きさ
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 200, 400

;--------------------速度設定
[State 6621, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 0.1*Var(2)*Cos(0.1*Var(1)*(Pi/180))
Y = 0.1*Var(2)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6621, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6625

;--------------------毎フレーム処理
[State 6621, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6621, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6621, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]AIスペル　小赤弾　初期設定（仰角10～40）
;--------------------------------------------------
;各Varについて（St6620～6629共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6622]
Type = A
MoveType = A
Physics = N
Anim = 6620
SprPriority = 10

;--------------------諸数値設定
[State 6622, VarRandom];移動方向
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -400, -100

[State 6622, VarRandom];速度
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 40, 60

[State 6622, VarRandom];大きさ
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 200, 400

;--------------------速度設定
[State 6622, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 0.1*Var(2)*Cos(0.1*Var(1)*(Pi/180))
Y = 0.1*Var(2)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6622, ChangeState]
Type = ChangeState
Trigger1 = Time = 1
Value = 6625

;--------------------毎フレーム処理
[State 6622, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6622, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6622, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]AIスペル　小赤弾　攻撃
;--------------------------------------------------
;各Varについて（St6620～6629共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 6625]
Type = A
MoveType = A
Physics = N

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 6625, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 6625, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 6625, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 6625, ParentVarSet];グレイズ音
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 5+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-5, 5-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 6625, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 5+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-5, 5-(EnemyNear,Const(Size.Head.Pos.Y))]
Persistent = 0
Anim = 31600
ID = 31000
Pos = 0, 0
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

[State 6625, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-5-(EnemyNear,Const(Size.Ground.Front)), 5+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-5, 5-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 6626

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 6625, HitDef]
Type = HitDef
Trigger1 = MoveType = A
Trigger1 = Parent,Var(34)
Trigger1 = NumEnemy > 0
Persistent = 0
Attr = A, SP
GuardFlag = MA
AnimType  = Midium
Air.AnimType = Back
Priority = 1, Hit
Damage = 20, 1
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime  = 18
Guard.Dist = 45
Ground.Velocity = -7.5
Air.Velocity = -5,-4
P1SprPriority = 10
Fall = 0
Air.Fall = 1
Fall.Recover = IfElse((Enemy,CanRecover=0), 0, 1)
Fall.RecoverTime = 24
Guard.Kill = 0
HitOnce = 1
GetPower = 10, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6625, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31010
ID = 31000
Pos = 0, 0
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6625, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 0, 0
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6625, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 8

[State 6625, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------攻撃完了条件
[State 6625, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 6629

;========== 共通の処理 ==========

;--------------------消滅条件
[State 6625, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-50,370])
Trigger2 = !(ScreenPos Y = [-50,290])
Value = 6629

;--------------------毎フレーム処理
[State 6625, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6625, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

[State 6625, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6625, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]AIスペル　小赤弾　無力状態
;--------------------------------------------------
;各Varについて（St6620～6629共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6626]
Type = A
MoveType = I
Physics = N

;--------------------復帰
[State 6626, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 6625

;--------------------消滅条件
[State 6626, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-50,370])
Trigger2 = !(ScreenPos Y = [-50,290])
Value = 6629

;--------------------毎フレーム処理
[State 6626, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6626, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6626, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6626, SprPriority]
Type = SprPriority
Trigger1 = 1
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]AIスペル　小赤弾　消滅
;--------------------------------------------------
;各Varについて（St6620～6629共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6629]
Type = A
MoveType = I
Physics = N
VelSet = 0, 0

;--------------------消滅条件
[State 6629, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 0
Trigger1 = Var(3) <= 0

;--------------------毎フレーム処理
[State 6629, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6629, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6629, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6629, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -40

[State 6629, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]マイハートブレイク　演出用スピア
;--------------------------------------------------
;各Varについて（St6640独自）
;  Var( 1)	角度
;
;------------------------------
[StateDef 6640]
Type = A
MoveType = I
Physics = N
Anim = 6460
SprPriority = 10

;--------------------終了
[State 6640, DestroySelf]
Type = DestroySelf
Trigger1 = !(Root,StateNo = [3540,3541])
Trigger2 = Root,MoveType = H
Trigger3 = Root,Anim = 3541
Trigger3 = Root,AnimElem = 3

;--------------------角度設定
[State 6640, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6640, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3540
Trigger1 = Root,AnimElem = 7
Persistent = 0
V = 1
Value = 58

[State 6640, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3540
Trigger1 = Root,AnimElem = 8
Persistent = 0
V = 1
Value = 70

[State 6640, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3541
Trigger1 = Root,AnimElem = 1
Persistent = 0
V = 1
Value = 108

[State 6640, VarSet]
Type = VarSet
Trigger1 = Root,Anim = 3541
Trigger1 = Root,AnimElem = 2
Persistent = 0
V = 1
Value = 157

;--------------------位置設定
[State 6640, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 0
Time = 1
Facing = 1
Pos = 0, -91

[State 6640, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 58
Time = 1
Facing = 1
Pos = -38, -46

[State 6640, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 70
Time = 1
Facing = 1
Pos = -52, -33

[State 6640, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 108
Time = 1
Facing = 1
Pos = -28, -66

[State 6640, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 157
Time = 1
Facing = 1
Pos = 45, -80

;--------------------毎フレーム処理
[State 6640, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6640, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6640, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -Var(1)
Scale = 1.2, 1.2

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]マイハートブレイク　予告線
;--------------------------------------------------
;各Varについて（St6641独自）
;  Var( 1)	角度
; FVar( 1)	大きさ X
; FVar( 2)	大きさ Y
;
;------------------------------
[StateDef 6641]
Type = A
MoveType = I
Physics = N
Anim = 6641
SprPriority = 10

;--------------------終了
[State 6641, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != 3540
Trigger2 = Root,MoveType = H
Trigger3 = Time = 40

;--------------------角度設定
[State 6641, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = IfElse((Root,Var(20)=0), 0, 23)

;--------------------位置設定
[State 6641, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 0
Time = 1
Facing = 1
Pos = 0, -70

[State 6641, BindToRoot]
Type = BindToRoot
Trigger1 = Var(1) = 23
Time = 1
Facing = 1
Pos = 0, -70

;--------------------大きさ設定
[State 6641, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.25

[State 6641, VarAdd]
Type = VarAdd
Trigger1 = Time = [1,10]
FV = 1
Value = 0.25

[State 6641, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.15

[State 6641, VarAdd]
Type = VarAdd
Trigger1 = Time = [25,39]
FV = 2
Value = -0.01

;--------------------毎フレーム処理
[State 6641, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 6641, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 6641, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = Var(1)
Scale = FVar(1), FVar(2)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]マイハートブレイク　弾　初期設定
;--------------------------------------------------
;各Varについて（St6645～6648共通）
;  Var( 1)	射出角度
;
;------------------------------
[StateDef 6645]
Type = A
MoveType = A
Physics = N
Anim = 6646
SprPriority = 10

[State 6645, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = IfElse((Root,Var(20)=0), 180, 157)

[State 6645, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = Root,Var(20) =0
Value = 6645

[State 6645, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
Trigger1 = Var(1) = 157
X = -40
Y = -20

[State 6645, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 6646

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]マイハートブレイク　弾　攻撃
;--------------------------------------------------
;各Varについて（St6645～6648共通）
;  Var( 1)	射出角度
;
;------------------------------
[StateDef 6646]
Type = A
MoveType = A
Physics = N
SprPriority = 10

;--------------------速度設定
[State 6646, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = IfElse((Var(1)=180), 20, 18)
Y = IfElse((Var(1)=180),  0, -7.3)

;--------------------攻撃設定
[State 6646, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Persistent = 0
Attr = A, HP
AnimType  = Hard
Air.AnimType = Back
Damage = 200, 200
GuardFlag = 
Guard.Dist = 0
Priority = 6, Hit
SprPriority = 10
GetPower = 0, 0
GivePower = 0, 50
PauseTime = 0, 30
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
[State 6646, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.75

[State 6646, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31050
ID = 31000
Pos = Floor(IfElse((Var(1)=180),50,46)+0.25*(P2Dist X)-IfElse((Var(1)=180),50,46)), Floor(IfElse((Var(1)=180),0,-20)+0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))-IfElse((Var(1)=180),0,-20))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6646, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor(IfElse((Var(1)=180),50,46)+0.25*(P2Dist X)-IfElse((Var(1)=180),50,46)), Floor(IfElse((Var(1)=180),0,-20)+0.25*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))-IfElse((Var(1)=180),0,-20))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6646, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 7

[State 6646, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 6646, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Persistent = 0
IgnoreHitPause = 1
Value = 7001

;--------------------次へ
[State 6646, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-300,620])
Value = 6648

;--------------------毎フレーム処理
[State 6646, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6646, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

[State 6646, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = -Var(1)
Scale = 1.2, 1.2

[State 6646, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

[State 6646, Helper];小赤弾　出現
Type = Helper
Trigger1 = NumHelper(6620) < 8
Trigger1 = Time > 0
OwnPal = 1
PosType = P1
Pos = -30, 0
ID = 6620
StateNo = IfElse((Var(1)=180),6621,6622)
Name = "SmallRedBall"

;--------------------弾ヒット音
[State 6646, PlaySnd];弾
Type = PlaySnd
Trigger1 = Var(17) = 8
Value = S100, 8
Channel = 7

[State 6646, PlaySnd];弾
Type = PlaySnd
Trigger1 = Var(18) = 1
Value = S100, 9
Channel = 7

[State 6646, PlaySnd];弾
Type = PlaySnd
Trigger1 = Var(19) = 1
Value = S100, 26
Channel = 7

[State 6646, VarSet]
Type = VarSet
Trigger1 = Var(17) > 0
V = 17
Value = 0

[State 6646, VarSet]
Type = VarSet
Trigger1 = Var(18) > 0
V = 18
Value = 0

[State 6646, VarSet]
Type = VarSet
Trigger1 = Var(19) > 0
V = 19
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]マイハートブレイク　弾　消滅
;--------------------------------------------------
;各Varについて（St6645～6648共通）
;  Var( 1)	射出角度
;  Var(17)	弾ヒット音
;
;------------------------------
[StateDef 6648]
Type = A
MoveType = I
Physics = N
VelSet = 0, 0
SprPriority = 10

[State 6648, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible

[State 6648, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 0
Trigger1 = NumHelper(6620) = 0

;--------------------弾ヒット音
[State 6648, PlaySnd];弾
Type = PlaySnd
Trigger1 = Var(17) = 8
Value = S100, 8
Channel = 7

[State 6648, PlaySnd];弾
Type = PlaySnd
Trigger1 = Var(18) = 1
Value = S100, 9
Channel = 7

[State 6648, PlaySnd];弾
Type = PlaySnd
Trigger1 = Var(19) = 1
Value = S100, 26
Channel = 7

[State 6648, VarSet]
Type = VarSet
Trigger1 = Var(17) > 0
V = 17
Value = 0

[State 6648, VarSet]
Type = VarSet
Trigger1 = Var(18) > 0
V = 18
Value = 0

[State 6648, VarSet]
Type = VarSet
Trigger1 = Var(19) > 0
V = 19
Value = 0




;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]クイーン・オブ・ミッドナイト　地上射撃
;--------------------------------------------------
[StateDef 3590]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 320
SprPriority = 1

;--------------------弾出現
[State 3590, Helper]
Type = Helper
Trigger1 = AnimElem = 6, >= 0
Trigger1 = Time%8 = 1
PauseMoveTime = 0
Persistent = 3
OwnPal = 1
PosType = P1
Pos = 40,-41
ID = 6680
StateNo = 6680
Name = "QOM_Bullet_S"

;--------------------効果音
[State 3590, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6, >= 0
Trigger1 = Time%8 = 1
Persistent = 3
Value = S206, 16
Channel = 1

;--------------------終了
[State 3590, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]リング弾　初期設定
;--------------------------------------------------
;各Varについて（St6680～6689共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6680]
Type = A
MoveType = A
Physics = N
Anim = 6680
SprPriority = 10

;--------------------諸数値設定
[State 6680, VarRandom];移動方向
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -200, 200

[State 6680, VarSet];速度
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 100

[State 6680, VarSet];大きさ
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 500

;--------------------速度設定
[State 6680, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0.1*Var(2)*Cos(0.1*Var(1)*(Pi/180))
Y = 0.1*Var(2)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6680, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 6689

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]リング弾　攻撃
;--------------------------------------------------
;各Varについて（St6680～6689共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6689]
Type = A
MoveType = A
Physics = N

;--------------------攻撃完了条件
[State 6689, DestroySelf]
Type = Destroyself
Trigger1 = !(ScreenPos X = [-50,370])
Trigger2 = !(ScreenPos Y = [-50,290])

;--------------------毎フレーム処理
[State 6689, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0;0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6689, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

[State 6689, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6689, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

[State 6689, Helper]
Type = Helper
Trigger1 = Time%4 = 1
Trigger1 = (ScreenPos X = [-50,370])
Trigger1 = (ScreenPos Y = [-50,290])
PauseMoveTime = 0
;Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6690
StateNo = 6690
Name = "QOM_Bullet_S"

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]赤小弾　初期設定
;--------------------------------------------------
;各Varについて（St6690～6699共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6690]
Type = A
MoveType = A
Physics = N
Anim = 6620
SprPriority = 10

;--------------------諸数値設定
[State 6680, VarRandom];移動方向
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = Parent,Var(1)-100, Parent,Var(1)+100

[State 6680, VarSet];速度
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 90

[State 6680, VarSet];大きさ
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 500

;--------------------速度設定
[State 6690, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0.001*Var(2)*Cos(0.1*Var(1)*(Pi/180))
Y = 0.001*Var(2)*Sin(0.1*Var(1)*(Pi/180))

;--------------------次へ
[State 6690, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 6699

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]赤小弾　攻撃
;--------------------------------------------------
;各Varについて（St6690～6699共通）
;  Var( 1)	移動方向
;  Var( 2)	速度
;  Var( 3)	大きさ
;
;------------------------------
[StateDef 6699]
Type = A
MoveType = A
Physics = N

;--------------------攻撃完了条件
[State 6699, DestroySelf]
Type = Destroyself
Trigger1 = !(ScreenPos X = [-50,370])
Trigger2 = !(ScreenPos Y = [-50,290])

;--------------------毎フレーム処理
[State 6699, AngleDraw]
Type = AngleDraw
Trigger1 = 1
IgnoreHitPause = 1
Value = 0;0.1*Var(1)
Scale = 0.001*Var(3), 0.001*Var(3)

[State 6699, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

[State 6699, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 6699, SprPriority]
Type = SprPriority
Trigger1 = 1
IgnoreHitPause = 1
Value = 10

[State 6690, VelAdd]
Type = VelAdd
Trigger1 = Abs(Vel X) < Abs(0.05*Var(2)*Cos(0.1*Var(1)*(Pi/180)))
Trigger2 = Abs(Vel Y) < Abs(0.05*Var(2)*Sin(0.1*Var(1)*(Pi/180)))
X = 0.002*Var(2)*Cos(0.1*Var(1)*(Pi/180))
Y = 0.002*Var(2)*Sin(0.1*Var(1)*(Pi/180))
