
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳
;--------------------------------------------------
[StateDef 200]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 200
SprPriority = 1

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
trigger1 = !IsHelper
x = 10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
trigger1 = !IsHelper
y = -10

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
trigger1 = !IsHelper
y = 10


[State 400, 1]
type = VelSet
trigger1 = Random = [0, 200]
trigger1 = IsHelper
x = 10

[State 400, 1]
type = VelSet
trigger1 = Random = [201, 400]
trigger1 = IsHelper
x = -100

[State 400, 1]
type = VelSet
trigger1 = Random = [401, 600]
trigger1 = IsHelper
y = -10

[State 400, 1]
type = VelSet
trigger1 = Random = [601, 800]
trigger1 = IsHelper
y = 10

;--------------------効果音
[State 200, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = S100, 16

;--------------------攻撃設定
[State 200, HitDef]
Type = HitDef
Trigger1 = Var(34)
trigger2 = (GameTime%20) = 0
Persistent = 0
Attr = S, NA
HitFlag = MAF
GuardFlag = M
AnimType = Light
Air.AnimType = Back
Priority = 2, Hit
Damage = Ceil(18*FVar(10)), 2
PauseTime = 10,10
SparkXY = 0, -50
HitSound = S100, 4
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 10
Ground.HitTime  = 10
Guard.Dist = 90
Ground.Velocity = -4
Air.Velocity = -4,-3.5
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(24*FVar(10))
Guard.Kill = 0
GetPower = 20, 10
GivePower = 0, 5

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -50

;--------------------ヒット後処理
[State 200, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.98

[State 200, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31050
ID = 31000
Pos = 40, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 200, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveContact
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 40, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 200, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 40, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 200, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 200, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レバー拳　動作１
;--------------------------------------------------
[StateDef 210]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 210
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
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 210, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S100, 17

[State 210, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Persistent = 0
IgnoreHitPause = 0
Anim = 6951
ID = 210
Pos = 31, -39
PosType = P1
BindTime = -1
SuperMove = 0
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

;--------------------攻撃設定
[State 210, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = S, NA
HitFlag = MAF
GuardFlag = M
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(40*FVar(10)), 4
PauseTime = 10,10
SparkXY = 0, -40
HitSound = S100, 4
GuardSound = S100, 9
Ground.Type = Low
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 100
Ground.Velocity = -4-(2*Var(35))
Air.Velocity = -4-(2*Var(35)),-3-(2*Var(35))
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(24*FVar(10))+(24*Var(35))
Guard.Kill = 0
GetPower = 60, 40
GivePower = 0, 20

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -40

;--------------------ヒット後処理
[State 210, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.95

[State 210, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31050
ID = 31000
Pos = 40, -40
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 210, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveContact
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 40, -40
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 210, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 40, -40
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

;--------------------カウンターヒット判定
[State 210, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 210, PlaySnd]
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

[State 210, Helper];カウンターヒットエフェクト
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
Pos = 40, -40
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 210, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------次へ
[State 210, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 211

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レバー拳　動作２
;--------------------------------------------------
[StateDef 211]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 211
VelSet = 7, 0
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
y = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 100

;--------------------効果音
[State 211, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S100, 17

[State 211, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Persistent = 0
IgnoreHitPause = 0
Anim = 6952
ID = 211
Pos = 43, -46
PosType = P1
BindTime = -1
SuperMove = 0
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

;--------------------攻撃設定
[State 211, HitDef]
Type = HitDef
Trigger1 = Var(34)
trigger2 = (GameTime%20) = 0
Persistent = 0
Attr = S, NA
HitFlag = MAF
GuardFlag = M
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(50*FVar(10)), 5
PauseTime = 10,10
SparkXY = 0, -45
HitSound = S100, 4
GuardSound = S100, 9
Ground.Type = Low
Ground.SlideTime = 16
Ground.HitTime  = 16
Guard.Dist = 120
Ground.Velocity = -4
Air.Velocity = -4,-3
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(24*FVar(10))
Guard.Kill = 0
GetPower = 60, 40
GivePower = 0, 20

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -45

;--------------------ヒット後処理
[State 211, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.95

[State 211, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31050
ID = 31000
Pos = 40, -45
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 211, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveContact
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 40, -45
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 211, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 40, -45
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 211, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 4
MoveType = I

;--------------------終了
[State 211, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち蹴
;--------------------------------------------------
[StateDef 220]
Type = C
MoveType = A
Physics = S
Ctrl = 0
Anim = 220
SprPriority = 1

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 100

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -30

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 100

;--------------------効果音
[State 220, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S100, 18

;--------------------攻撃設定
[State 220, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = C, NA
HitFlag = M
GuardFlag = L
AnimType = Midium
Air.AnimType = Back
Priority = 4, Hit
Damage = Ceil(85*FVar(10)), 9
PauseTime = 10,10
SparkXY = 0, -10
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = Low
Ground.SlideTime = 22+(22*Var(35))
Ground.HitTime  = 22+(22*Var(35))
Guard.Dist = 70
Ground.Velocity = -6
Air.Velocity = 0,-3
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(35*FVar(10))+(35*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -10

;--------------------ヒット後処理
[State 220, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.90

[State 220, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 30, -10
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 220, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 30, -10
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 220, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 30, -10
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 220, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 30, -10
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
[State 220, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 220, PlaySnd]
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

[State 220, Helper];カウンターヒットエフェクト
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
Pos = 30, -10
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 220, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
TriggerAll = Var(35) = 1
TriggerAll = MoveHit
TriggerAll = P2MoveType = H
TriggerAll = P2StateNo = [5000,5099]
Trigger1 = Target,StateType = S
Trigger2 = Target,StateType = C
Persistent = 0
IgnoreHitPause = 1
Value = 7020

[State 220, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 220, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 6
MoveType = I

;--------------------終了
[State 220, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レバー蹴
;--------------------------------------------------
[StateDef 230]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 230
SprPriority = 1


[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 100

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 230, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = S100, 18

;--------------------攻撃設定
[State 230, HitDef]
Type = HitDef
Trigger1 = Var(34)
trigger2 = (GameTime%20) = 0
Persistent = 0
Attr = S, NA
HitFlag = MAF
GuardFlag = H
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = Ceil(75*FVar(10)), 8
PauseTime = 10,10
SparkXY = 0, -50
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = Low
Ground.SlideTime = 22
Ground.HitTime  = 22
Guard.Dist = 75
Ground.Velocity = -4, -9
Guard.Velocity = -6
Air.Velocity = -4,-9
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -50

;--------------------ヒット後処理
[State 230, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.90

[State 230, Explod];ヒットエフェクトＡ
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

[State 230, Explod];ヒットエフェクトＢ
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

[State 230, Explod];ガードエフェクトＡ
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

[State 230, Explod];ガードエフェクトＢ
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

;--------------------攻撃状態終了
[State 230, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 4
MoveType = I

;--------------------終了
[State 230, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]クラッシュ拳
;--------------------------------------------------
[StateDef 240]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 240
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
[State 240, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S100, 18

;エフェクト表示位置
;Trigger1 = AnimElem = 6
;Pos = 0, 0

[State 240, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Persistent = 0
IgnoreHitPause = 0
Anim = 6953
ID = 240
Pos = 0, 0
PosType = P1
BindTime = -1
SuperMove = 0
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

;--------------------攻撃設定
[State 240, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = S, NA
HitFlag = MAF
GuardFlag = H
AnimType = Hard
Air.AnimType = Back
Priority = 5, Hit
Damage = 0, 10
PauseTime = 10,10
SparkXY = 0, -50
;HitSound = S100, 2
;GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 22+(22*Var(35))
Ground.HitTime  = 22+(22*Var(35))
Guard.Dist = 120
Ground.Velocity = -6+(-6*Var(35)), -4+(-2*Var(35))
Guard.Velocity = -8
Air.Velocity = -6+(-6*Var(35)),-4+(-2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(60*FVar(10))+(60*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 240, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.75

[State 240, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Trigger1 = Var(33) = 0; ガードクラッシュでない時
Persistent = 0
Anim = 31020
ID = 31000
Pos = 50, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 240, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Trigger1 = Var(33) = 0; ガードクラッシュでない時
Persistent = 0
Anim = 31110
ID = 31000
Pos = 50, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 240, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 50, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 240, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 50, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 240, VarSet];ヒット音
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3*(Var(33)=0)

[State 240, VarSet];ガード音
Type = VarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------カウンターヒット判定
[State 240, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 240, PlaySnd]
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

[State 240, Helper];カウンターヒットエフェクト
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
Pos = 50, -50
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 240, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------ガードクラッシュ判定
[State 240, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = !MoveContact
Trigger1 = EnemyNear,StateType = C
Trigger1 = EnemyNear,StateNo = [120, 159]
V = 33
Value = 1
IgnoreHitPause = 1

[State 240, PlaySnd]
Type = PlaySnd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Value = S100, 27
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 240, Helper];ガードクラッシュエフェクト
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 50, -50
ID = 31400
StateNo = 31400
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 240, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
Value = -Ceil(FVar(10)*95)*(1-Var(33))
Kill = 1
Absolute = 0

[State 240, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Value = 7040-30*Var(33)
Persistent = 0
IgnoreHitPause = 1

[State 240, Helper]
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
PosType = P2
Pos = 0, 0
ID = 7043
StateNo = 7043
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 240, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = !MoveContact
Trigger1 = !(EnemyNear,StateType = C)
Trigger2 = !(EnemyNear,StateNo = [120, 159])
V = 33
Value = 0
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 240, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 9
MoveType = I

;--------------------終了
[State 240, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]屈拳
;--------------------------------------------------
[StateDef 400]
Type = C
MoveType = A
Physics = C
Ctrl = 0
Anim = 400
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
y = -220

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 220

;--------------------効果音
[State 400, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = S100, 18

;--------------------攻撃設定
[State 400, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = C, NA
HitFlag = MAF
GuardFlag = M
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = Ceil(70*FVar(10)), 7
PauseTime = 10,10
SparkXY = 0, -50
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = Low
Ground.SlideTime = 22+(22*Var(35))
Ground.HitTime  = 22+(22*Var(35))
Guard.Dist = 100
Ground.Velocity = -6-(2*Var(35)),-6.5-(2*Var(35))
Guard.Velocity = -5.5
Air.Velocity = -6-(2*Var(35)),-5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(24*FVar(10))+(24*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -50

;--------------------ヒット後処理
[State 400, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.90

[State 400, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 40, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 400, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 40, -50
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 400, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 40, -50
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 400, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 40, -50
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
[State 400, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 400, PlaySnd]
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

[State 400, Helper];カウンターヒットエフェクト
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
Pos = 40, -50
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 400, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 400, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 4
MoveType = I

;--------------------終了
[State 400, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]屈蹴
;--------------------------------------------------
[StateDef 420]
Type = C
MoveType = A
Physics = N
Ctrl = 0
Anim = 420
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

;--------------------速度設定
[State 420, VelSet]
Type = VelSet
Trigger1 = Time = 10
X = 12

[State 420, VelMul]
Type = VelMul
Trigger1 = Time >= 20
X = 0.85

;--------------------効果音
[State 420, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S100, 18

;--------------------攻撃設定
[State 420, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = C, NA
HitFlag = M
GuardFlag = L
AnimType = Hard
Air.AnimType = Back
Priority = 5, Hit
Damage = Ceil(90*FVar(10)), 9
PauseTime = 10,10
SparkXY = 0, -5
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = Low
Ground.SlideTime = 22+(22*Var(35))
Ground.HitTime  = 22+(22*Var(35))
Guard.Dist = 70
Ground.Velocity = 0, -3.5-(1*Var(35))
Guard.Velocity = -6
Air.Velocity = 0,-3.5-(1*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -5

;--------------------ヒット後処理
[State 420, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 420, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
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

[State 420, Explod];ヒットエフェクトＢ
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

[State 420, Explod];ガードエフェクトＡ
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

[State 420, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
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

;--------------------カウンターヒット判定
[State 420, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 420, PlaySnd]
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

[State 420, Helper];カウンターヒットエフェクト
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

[State 420, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 420, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 10
MoveType = I

;--------------------終了
[State 420, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]クラッシュ蹴
;--------------------------------------------------
[StateDef 440]
Type = C
MoveType = A
Physics = C
Ctrl = 0
Anim = 440
SprPriority = 1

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

[State 440, StateTypeSet]
Type = StateTypeSet
Trigger1 = Animelem = 8
Physics = N

;--------------------速度設定
[State 440, VelSet]
Type = VelSet
Trigger1 = Animelem = 8
X = 10
Y = 0

[State 440, VelMul]
Type = VelMul
Trigger1 = AnimElem = 12, >0
X = 0.85

[State 440, Explod]
Type = Explod
Trigger1 = AnimElem = 11
Persistent = 0
IgnoreHitPause = 0
Anim = 6954
ID = 440
Pos = 45, 0
PosType = P1
BindTime = -1
SuperMove = 0
Scale = 1.5, 1.5
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

;--------------------攻撃設定
[State 440, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = C, NA
HitFlag = M
GuardFlag = L
AnimType = Hard
Air.AnimType = Back
Priority = 5, Hit
Damage = 0, 9
PauseTime = 10,10
SparkXY = 0, -10
;HitSound = S100, 2
;GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 22+(22*Var(35))
Ground.HitTime  = 22+(22*Var(35))
Guard.Dist = 130
Ground.Velocity = -6-(2*Var(35)), -7-(2*Var(35))
Guard.Velocity = -6
Air.Velocity = -6-(2*Var(35)),-3-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(60*FVar(10))+(60*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 440, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.75

[State 440, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Trigger1 = Var(33) = 0; ガードクラッシュでない時
Persistent = 0
Anim = 31020
ID = 31000
Pos = 100, -10
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 440, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Trigger1 = Var(33) = 0; ガードクラッシュでない時
Persistent = 0
Anim = 31110
ID = 31000
Pos = 100, -10
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 440, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 100, -10
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 440, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 100, -10
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 440, VarSet];ヒット音
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3*(Var(33)=0)

[State 440, VarSet];ガード音
Type = VarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------カウンターヒット判定
[State 440, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 440, PlaySnd]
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

[State 440, Helper];カウンターヒットエフェクト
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
Pos = 100, -10
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 440, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------ガードクラッシュ判定
[State 440, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = !MoveContact
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,StateNo = [120, 159]
V = 33
Value = 1
IgnoreHitPause = 1

[State 440, PlaySnd]
Type = PlaySnd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Value = S100, 27
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 440, Helper];ガードクラッシュエフェクト
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 100, -10
ID = 31400
StateNo = 31400
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 440, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
Value = -Ceil(85*FVar(10))*(1-Var(33))
Kill = 1
Absolute = 0

[State 440, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Value = 7000+10*Var(33)
Persistent = 0
IgnoreHitPause = 1

[State 440, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = !MoveContact
Trigger1 = !(EnemyNear,StateType = S)
Trigger2 = !(EnemyNear,StateNo = [120, 159])
V = 33
Value = 0
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 440, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 13
MoveType = I

;--------------------終了
[State 440, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳
;--------------------------------------------------
[StateDef 600]
Type = A
MoveType = A
Physics = A
Ctrl = 0
Anim = 600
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
y = 1000

;--------------------効果音
[State 600, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S100, 18

[State 600, Explod]
Type = Explod
Trigger1 = AnimElem = 4
Persistent = 0
IgnoreHitPause = 0
Anim = 6955
ID = 600
Pos = 0, 0
PosType = P1
BindTime = -1
SuperMove = 0
SprPriority = 10
OwnPal = 1
RemoveOnGetHit = 1

;--------------------攻撃設定
[State 600, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = A, NA
HitFlag = MAF
GuardFlag = HA
AnimType = Midium
Air.AnimType = Back
Priority = 4, Hit
Damage = Ceil(80*FVar(10)), 8
PauseTime = 10,10
SparkXY = 0, -30
HitSound = S100, 4
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 70
Ground.Velocity = -4.5
Air.Velocity = 0, 10
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -30

;--------------------ヒット後処理
[State 600, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.80

[State 600, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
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

[State 600, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveContact
Trigger1 = NumEnemy > 0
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

[State 600, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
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

;--------------------カウンターヒット判定
[State 600, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 600, PlaySnd]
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

[State 600, Helper];カウンターヒットエフェクト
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
Pos = 30, -30
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 600, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 600, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 6
MoveType = I

;--------------------終了
[State 600, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 34
Value = 41
Elem = 11

[State 600, ChangeState]
Type = ChangeState
Trigger1 = Time = 34
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴　一撃目
;--------------------------------------------------
[StateDef 620]
Type = A
MoveType = A
Physics = A
Ctrl = 0
Anim = 620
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
y = -200

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 200

;--------------------効果音
[State 620, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S100, 18

;--------------------攻撃設定
[State 620, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = A, NA
HitFlag = MAF
GuardFlag = HA
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(45*FVar(10)), 5
PauseTime = 10,10
SparkXY = 0, -50
HitSound = S100, 1
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 75
Ground.Velocity = -4-(2*Var(35))
Air.Velocity = -3, -5
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 60, 40
GivePower = 0, 20

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -50

;--------------------ヒット後処理
[State 620, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.92

[State 620, Explod];ヒットエフェクトＡ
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

[State 620, Explod];ヒットエフェクトＢ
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

[State 620, Explod];ガードエフェクトＡ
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

[State 620, Explod];ガードエフェクトＢ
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
[State 620, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 620, PlaySnd]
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

[State 620, Helper];カウンターヒットエフェクト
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

[State 620, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 620, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 5
MoveType = I

;--------------------次へ
[State 620, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 621

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴　二撃目
;--------------------------------------------------
[StateDef 621]
Type = A
MoveType = A
Physics = A
Ctrl = 0
Anim = 621
SprPriority = 1

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 55

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -155

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

;--------------------効果音
[State 621, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = S100, 18

;--------------------攻撃設定
[State 621, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
trigger2 = (GameTime%20) = 0
Attr = A, NA
HitFlag = MAF
GuardFlag = HA
AnimType = Midium
Air.AnimType = Back
Priority = 3, Hit
Damage = Ceil(45*FVar(10)), 5
PauseTime = 10,10
SparkXY = 0, -50
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime  = 16+(16*Var(35))
Guard.Dist = 80
Ground.Velocity = -4.5-(2*Var(35))
Air.Velocity = -9, 9
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 60, 40
GivePower = 0, 20

;ヒットエフェクト表示位置
;Pos = Floor(P2Dist X), -20

;--------------------ヒット後処理
[State 621, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.95

[State 621, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = 30, -20
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 621, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = 30, -20
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 621, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = 30, -20
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 621, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = 30, -20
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
[State 621, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 621, PlaySnd]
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

[State 621, Helper];カウンターヒットエフェクト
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
Pos = 30, -20
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 621, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2StateType = A
Value = 7045
Persistent = 0
IgnoreHitPause = 1

[State 621, Helper]
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2StateType = A
Persistent = 0
IgnoreHitPause = 1
PosType = P2
Pos = 0, 0
ID = 7043
StateNo = 7043
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 621, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 621, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 2
MoveType = I

;--------------------終了
[State 621, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 16
Value = 41
Elem = 11

[State 621, ChangeState]
Type = ChangeState
Trigger1 = Time = 16
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]霊撃（通常）
;--------------------------------------------------
[StateDef 800]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 800
SprPriority = 1

;--------------------速度設定
[State 800, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 800, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------効果音
[State 800, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S100, 22
Channel = 6

[State 800, Helper];霊撃エフェクト
Type = Helper
Trigger1 = AnimElem = 4
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30100
StateNo = 30100
Name = " "

[State 800, Helper];攻撃判定
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6040
StateNo = 6040
Name = " "

[State 800, VarAdd];ボム消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = AnimElem = 4
Persistent = 0
V = 43
Value = -1

;--------------------無敵化
[State 800, NotHitBy]
Type = NotHitBy
Trigger1 = Time <= 13
Value = SCA
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 800, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 800, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]霊撃（攻撃キャンセル）
;--------------------------------------------------
[StateDef 801]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 801
SprPriority = 1

;--------------------速度設定
[State 801, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 801, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------効果音
[State 801, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S100, 22
Channel = 6

[State 801, Helper];霊撃エフェクト
Type = Helper
Trigger1 = AnimElem = 4
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30100
StateNo = 30100
Name = " "

[State 801, Helper];攻撃判定
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6040
StateNo = 6041
Name = " "

[State 801, VarAdd];ボム消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = AnimElem = 4
Persistent = 0
V = 43
Value = -1

;--------------------無敵化
[State 801, NotHitBy]
Type = NotHitBy
Trigger1 = Time <= 13
Value = SCA
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 801, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 801, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]霊撃（ガードキャンセル）
;--------------------------------------------------
[StateDef 802]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 802
SprPriority = 1

;--------------------速度設定
[State 802, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 802, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------効果音
[State 802, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S100, 22
Channel = 6

[State 802, Helper];霊撃エフェクト
Type = Helper
Trigger1 = AnimElem = 4
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30100
StateNo = 30100
Name = " "

[State 802, Helper];攻撃判定
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6040
StateNo = 6042
Name = " "

[State 802, VarAdd];ボム消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = AnimElem = 4
Persistent = 0
V = 43
Value = -1

;--------------------無敵化
[State 802, NotHitBy]
Type = NotHitBy
Trigger1 = Time <= 13
Value = SCA
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 802, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 802, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊撃（通常）
;--------------------------------------------------
[StateDef 6040]
Type = S
Movetype= A
Physics = N
Anim = 6040
SprPriority = 1

;--------------------攻撃設定
[State 6040, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Persistent = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = 0, 0
PauseTime = 0, 0
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 120
Ground.HitTime = 120
Guard.HitTime = 24
Air.HitTime  = 120
Guard.CtrlTime = 24
Guard.Dist = 100
Ground.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
Guard.Velocity = IfElse((P2Dist X<0), 7, -7)
Air.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
AirGuard.Velocity = IfElse((P2Dist X<0), 3, -3), -3.5
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 0
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6040, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.80

[State 6040, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6040, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6040, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6040, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6040, ParentVarSet];ヒットしたら霊力回復
Type = ParentVarSet
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
V = 40
Value = 1000
Persistent = 0
IgnoreHitPause = 1

[State 6040, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 6040, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊撃（攻撃キャンセル）
;--------------------------------------------------
[StateDef 6041]
Type = S
Movetype= A
Physics = N
Anim = 6040
SprPriority = 1

;--------------------攻撃設定
[State 6041, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Persistent = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = Floor(Root,FVar(10)*Root,FVar(11)*50), 5
PauseTime = 0, 0
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 120
Ground.HitTime = 120
Guard.HitTime = 24
Air.HitTime  = 120
Guard.CtrlTime = 24
Guard.Dist = 100
Ground.Velocity = 0, -9
Guard.Velocity = IfElse((P2Dist X<0), 7, -7)
Air.Velocity = 0, -9
AirGuard.Velocity = IfElse((P2Dist X<0), 3, -3), -3.5
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 0
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6041, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.80

[State 6041, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6041, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6041, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6041, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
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
[State 6041, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 6041, PlaySnd]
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

[State 6041, Helper];カウンターヒットエフェクト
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
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 6041, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0
;--------------------

[State 6041, ParentVarSet];ヒットしたら霊力回復
Type = ParentVarSet
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
V = 40
Value = 1000
Persistent = 0
IgnoreHitPause = 1

[State 6041, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 6041, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊撃（ガードキャンセル）
;--------------------------------------------------
[StateDef 6042]
Type = S
Movetype= A
Physics = N
Anim = 6040
SprPriority = 1

;--------------------攻撃設定
[State 6042, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Persistent = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = 0, 0
PauseTime = 0, 0
HitSound = S100, 2
GuardSound = S100, 9
Ground.Type = High
Ground.SlideTime = 120
Ground.HitTime = 120
Guard.HitTime = 24
Air.HitTime  = 120
Guard.CtrlTime = 24
Guard.Dist = 100
Ground.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
Guard.Velocity = IfElse((P2Dist X<0), 7, -7)
Air.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
AirGuard.Velocity = IfElse((P2Dist X<0), 3, -3), -3.5
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 0
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 6042, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.50

[State 6042, Explod];ヒットエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31020
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6042, Explod];ヒットエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31110
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6042, Explod];ガードエフェクトＡ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31500
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
PosType = P1
Facing = 1
VFacing = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 6042, Explod];ガードエフェクトＢ
Type = Explod
Trigger1 = NumExplod(31000) < 10
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
Anim = 31510
ID = 31000
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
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
[State 6042, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 6042, PlaySnd]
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

[State 6042, Helper];カウンターヒットエフェクト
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
Pos = Floor((P2Dist X)*0.75), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 6042, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0
;--------------------

[State 6042, ParentVarSet];ヒットしたら霊力回復
Type = ParentVarSet
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
V = 40
Value = 1000
Persistent = 0
IgnoreHitPause = 1

[State 6042, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 6042, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
