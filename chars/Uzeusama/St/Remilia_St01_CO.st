
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち
;--------------------------------------------------
[StateDef 0]
Type = S
Physics = S
SprPriority = 0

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

[State 0, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 0
Value = 0

[State 0, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 0, VelSet]
Type = VelSet
Trigger1 = Abs(Vel X) < 2
Trigger2 = Time = 4
X = 0

[State 0, ChangeState]
Type = ChangeState
Trigger1 = !Alive
Value = 5050

[State 0, NotHitBy];開戦前攻撃防止
Type = NotHitBy
Trigger1 = RoundState < 2
Value = SCA
Time = 30

[State 0, 変数]
type = VarAdd
trigger1 = time = 1
v = 49
value = 1

[State 0, 音を鳴らす]
type = PlaySnd
trigger1 = RoundNo = 2
trigger1 = time = 1
trigger1 = Var(49) = 1
value = 8888, 0

[State 0, 音を鳴らす]
type = PlaySnd
trigger1 = RoundNo >= 3
trigger1 = time = 1
trigger1 = Var(49) = 1
value = 8888, 1

[State 0]
type = Hitdef
trigger1 = time = 0
attr = S,NA
damage = 500, 500
animtype = back
fall = 1
getpower = 500, 200
givepower = 100, 50
guardflag = HMLA
priority = 7,Hit
pausetime = 30, 1
hitsound = s7777,0
guardsound = 6,0
sparkno = 3
sparkxy = -10,-45
ground.type = low
ground.slidetime = 10
ground.hittime = 1
ground.velocity = -8,-5
airguard.velocity = -10,-3
air.velocity = -10,-3

;---------- 地上に戻す
; これがあると他キャラとの不具合があるので不使用
[State 0, PosSet]
Type = Null;PosSet
Trigger1 = Time = 0
Y = 0

;---------- 異常ヘルパー削除
[State 0, DestroySelf]
Type = DestroySelf
Trigger1 = IsHelper

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがむ（AI用にちょっと改造）
;--------------------------------------------------
[StateDef 10]
Type = C
Physics = C
VelSet = 0, 0

[State -2]
type = AngleDraw
trigger1 = 1

[State -2]
type = AngleAdd
trigger1 = IsHelper
value = 30

[State 10, ChangeState]
Type = ChangeState
Trigger1 = Var(49) = 1
Value = 11

[State 10, ChangeAnim]
Type = ChangeAnim
Trigger1 = Var(49) = 0
Trigger1 = Time = 0
Value = 10

[State 10, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみ（AI用にちょっと改造）
;--------------------------------------------------
[StateDef 11]
Type = C
Physics = C
SprPriority = 0

[State -2]
type = AngleDraw
trigger1 = 1

[State -2]
type = AngleAdd
trigger1 = IsHelper
value = 30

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

[State 11, ChangeAnim]
Type = ChangeAnim
Trigger1 = Var(49) = 0
Trigger1 = Time = 0
Value = 11

[State 11, ChangeAnim]
Type = ChangeAnim
Trigger1 = Var(49) = 1
Trigger1 = Anim != 0
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立つ（AI用にちょっと改造）
;--------------------------------------------------
[StateDef 12]
Type = S
Physics = S

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 200

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -200

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -200

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 200

[State 12, ChangeState]
Type = ChangeState
Trigger1 = Var(49) = 1
Value = 0

[State 12, ChangeAnim]
Type = ChangeAnim
Trigger1 = Var(49) = 0
Trigger1 = Time = 0
Value = 12

[State 12, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]歩き（AI用にちょっと改造）
;--------------------------------------------------
[StateDef 20]
Type = S
Physics = S
SprPriority = 0

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 100

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
y = 10

[State 20, VelSet]
Type = VelSet
Trigger1 = 1
X = IfElse((Command="holdback"), Const(Velocity.Walk.Back.X), Const(Velocity.Walk.Fwd.X))

[State 20, ChangeAnim]
Type = ChangeAnim
TriggerAll = Vel X > 0
Trigger1 = Anim != 20
Value = 20

[State 20, ChangeAnim]
Type = ChangeAnim
TriggerAll = Vel X < 0
Trigger1 = Anim != 21
Value = 21

[State 20, ChangeAnim]
Type = ChangeAnim
Trigger1 = Vel X = 0
Trigger1 = Anim != 0
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ジャンプ（準備）
;--------------------------------------------------
[StateDef 40]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = 0

[State 40, VarSet]
Type = VarSet
Trigger1 = Command = "holdfwd"
sysvar(1) = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = Command = "holdback"
sysvar(1) = -1

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ジャンプ（上昇）
;--------------------------------------------------
[StateDef 50]
Type    = A
Physics = A

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
y = -10

[State 50, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = 0

[State 50, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = IfElse((Vel X)=0, 41, IfElse((Vel X)>0, 42, 43))

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ジャンプ（下降）
;--------------------------------------------------
[StateDef 51]
Type    = A
Physics = A

[State 51, Null]
Type = Null
Trigger1 = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]着地
;--------------------------------------------------
[StateDef 52]
Type = S
Physics = S
Ctrl = 0
Anim = 47
VelSet = 0, 0

[State 52, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 52, Turn]
Type = Turn
Trigger1 = Time = 1
Trigger1 = P2Dist X < -5

[State 52, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100,19
Channel = 6

[State 52, CtrlSet]
Type = CtrlSet
Trigger1 = Time = 1
Value = 1

[State 52, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ガード（開始）
;--------------------------------------------------
[StateDef 120]
Type = U
Physics = U

[State 120, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 120 + (StateType = C) + (StateType = A)*2

[State 120, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = S
Physics = S

[State 120, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = C
Physics = C

[State 120, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = A
Physics = A

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 120, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 120, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 120, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 1
Trigger1 = StateType != A
StateType = C
Physics = C

[State 120, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 0
Trigger1 = StateType != A
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 120, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 130 + (StateType = C) + (StateType = A)*2

[State 120, ChangeState]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ちガード（ガード中）
;--------------------------------------------------
[StateDef 130]
Type = S
Physics = S

[State 130, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 130
Value = 130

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

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 130, Hi to Lo]
Type = ChangeState
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = Command = "holddown"
Value = 131

[State 130, Hi to Lo]
Type = ChangeState
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 1
Value = 131
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 130, ChangeState]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみガード（ガード中）
;--------------------------------------------------
[StateDef 131]
Type = C
Physics = C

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

[State 131, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 131
Value = 131

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 131, Lo to Hi]
Type = ChangeState
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = Command != "holddown"
Value = 130

[State 131, Lo to Hi]
Type = ChangeState
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 0
Value = 130
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 131, ChangeState]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中ガード（ガード中）
;--------------------------------------------------
[StateDef 132]
Type = A
Physics = N

[State 132, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 132
Value = 132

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

[State 132, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 132, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(0) = (Pos Y >= 0) && (Vel Y > 0)

[State 132, VelSet]
Type = VelSet
Trigger1 = SysVar(0)
Y = 0

[State 132, PosSet]
Type = PosSet
Trigger1 = SysVar(0)
Y = 0

[State 132, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Trigger1 = Command = "holdback"
Trigger1 = InGuardDist
Value = 130

[State 132, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Value = 52

[State 132, Stop Guarding]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ガード（終了）
;--------------------------------------------------
[StateDef 140]
Type = U
Physics = U
Ctrl = 1

[State 140, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 140 + (StateType = C) + (StateType = A)*2

[State 140, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = S
Physics = S

[State 140, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = C
Physics = C

[State 140, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = A
Physics = A

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 140, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 140, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 140, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 1
Trigger1 = StateType != A
StateType = C
Physics = C

[State 140, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 0
Trigger1 = StateType != A
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

;--------------------ガード後に空中で再行動可能にする処理
[State 140, ChangeAnim]
Type = ChangeAnim
Trigger1 = StateType = A
Trigger1 = Anim = 142
Trigger1 = AnimTime = 0
Value = 41
Elem = 11

[State 140, ChangeState]
Type = ChangeState
Trigger1 = Anim = 41
Value = 51
Ctrl = 1
;--------------------

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ちガード（ヒット硬直中）
;--------------------------------------------------
[StateDef 150]
Type = S
MoveType= H
Physics = N
VelSet = 0,0

[State 150, ChangeAnim]
Type = ChangeAnim
Trigger1 = 1
Value = 150

[State 150, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 151 + 2*(Command = "holddown")

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 150, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 150, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 150, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 1
StateType = C
Physics = C

[State 150, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 0
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ちガード（仰け反り）
;--------------------------------------------------
[StateDef 151]
Type = S
MoveType= H
Physics = S
Anim = 150

[State 151, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1

[State 151, VelSet]
Type = VelSet
Trigger1 = Time = GetHitVar(SlideTime)
Trigger2 = HitOver
X = 0

[State 151, 3]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 151, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 151, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 151, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 1
StateType = C
Physics = C

[State 151, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 0
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 151, ChangeState]
Type = ChangeState
Trigger1 = HitOver
Value = 130
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみガード（ヒット硬直中）
;--------------------------------------------------
[StateDef 152]
Type = C
MoveType= H
Physics = N
VelSet = 0,0

[State 152, ChangeAnim]
Type = ChangeAnim
Trigger1 = 1
Value = 151

[State 152, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 151 + 2*(Command = "holddown")

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 152, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 152, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 152, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 1
StateType = C
Physics = C

[State 152, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 0
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみガード（仰け反り）
;--------------------------------------------------
[StateDef 153]
Type = C
MoveType= H
Physics = C
Anim = 151

[State 153, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1

[State 153, VelSet]
Type = VelSet
Trigger1 = Time = GetHitVar(SlideTime)
Trigger2 = HitOver
X = 0

[State 153, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 153, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 153, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 153, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 1
StateType = C
Physics = C

[State 153, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		AIスイッチON
Trigger1 = Var(28) = 0
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 153, ChangeState]
Type = ChangeState
Trigger1 = HitOver
Value = 131
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中ガード（ヒット硬直中）
;--------------------------------------------------
[StateDef 154]
Type = A
MoveType= H
Physics = N
VelSet = 0,0

[State 154, ChangeAnim]
Type = ChangeAnim
Trigger1 = 1
Value = 152

[State 154, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 155

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中ガード（仰け反り）
;--------------------------------------------------
[StateDef 155]
Type = A
MoveType= H
Physics = N
Anim = 152

[State 155, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 155, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 155, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

;--------------------ガード後に空中で再行動可能にする処理
[State 155, ChangeAnim]
Type =ChangeAnim
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 41
Elem = 11

[State 155, ChangeState]
Type = ChangeState
Trigger1 = Anim = 41
Value = 51
Ctrl = 1
;--------------------

[State 155, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(0) = (Pos Y >= 0) && (Vel Y > 0)

[State 155, VelSet]
Type = VelSet
Trigger1 = SysVar(0)
Y = 0

[State 155, PosSet]
Type = PosSet
Trigger1 = SysVar(0)
Y = 0

[State 155, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Trigger1 = Command = "holdback"
Trigger1 = InGuardDist
Value = 130

[State 155, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Value = 52

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]タイムオーバー負け
;--------------------------------------------------
[StateDef 170]
Type = S
MoveType = I
Physics = S
Ctrl = 0
VelSet = 0, 0

[State 170, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(170)
Value = 170

[State 170, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 0
Trigger1 = Anim != 170
Value = 0

[State 170, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 170, VarSet];敗北判定フラグ
Type = VarSet
Trigger1 = Lose
V = 51
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]タイムオーバー引き分け
;--------------------------------------------------
[StateDef 175]
Type = S
MoveType = I
Physics = S
Ctrl = 0
VelSet = 0, 0

[State 175, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 0
Value = 0

[State 175, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]勝利
;--------------------------------------------------
[StateDef 180]
Type = S
MoveType = I
Physics = S
Ctrl = 0
VelSet = 0, 0

[State 180, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 0
Value = 0

[State 180, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = MatchOver
Trigger1 = Var(45) > 0
Value = 181

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]勝利（勝ち台詞表示）
;--------------------------------------------------
[StateDef 181]
Type = S
MoveType = I
Physics = S
Ctrl = 0
VelSet = 0, 0

[State 181, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 181, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time < 240
Flag = RoundNotOver

[State 181, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time >= 10
Flag = NoBarDisplay
Flag2 = NoFG

[State 181, Explod];立ち絵（サブ）１Ｐ側
Type = Explod
Trigger1 = Time = 10
Trigger1 = TeamSide = 1
Anim = 20010
ID = 20010
Pos = 5, 160
PosType = Left
SprPriority = 996
Facing = 1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（サブ）２Ｐ側
Type = Explod
Trigger1 = Time = 10
Trigger1 = TeamSide = 2
Anim = 20010
ID = 20010
Pos = 315, 160
PosType = Left
SprPriority = 996
Facing = -1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）１Ｐ側（嘲笑）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 1
Trigger1 = Var(45) = 3
Trigger2 = Var(45) = 11
Anim = 20000
ID = 20000
Pos = 5, 160
PosType = Left
SprPriority = 997
Facing = 1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）１Ｐ側（尖口）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 1
Trigger1 = Var(45) = 2
Trigger2 = Var(45) = 12
Trigger3 = Var(45) = 20
Anim = 20001
ID = 20000
Pos = 5, 160
PosType = Left
SprPriority = 997
Facing = 1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）１Ｐ側（笑み）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 1
Trigger1 = Var(45) = 1
Trigger2 = Var(45) = 10
Trigger3 = Var(45) = 14
Anim = 20002
ID = 20000
Pos = 5, 160
PosType = Left
SprPriority = 997
Facing = 1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）１Ｐ側（困惑）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 1
Trigger1 = Var(45) = 30
Anim = 20003
ID = 20000
Pos = 5, 160
PosType = Left
SprPriority = 997
Facing = 1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）２Ｐ側（嘲笑）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 2
Trigger1 = Var(45) = 3
Trigger2 = Var(45) = 11
Anim = 20000
ID = 20000
Pos = 315, 160
PosType = Left
SprPriority = 997
Facing = -1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）２Ｐ側（尖口）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 2
Trigger1 = Var(45) = 2
Trigger2 = Var(45) = 12
Trigger3 = Var(45) = 20
Anim = 20001
ID = 20000
Pos = 315, 160
PosType = Left
SprPriority = 997
Facing = -1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）２Ｐ側（笑み）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 2
Trigger1 = Var(45) = 1
Trigger2 = Var(45) = 10
Trigger3 = Var(45) = 14
Anim = 20002
ID = 20000
Pos = 315, 160
PosType = Left
SprPriority = 997
Facing = -1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];立ち絵（メイン）２Ｐ側（困惑）
Type = Explod
TriggerAll = Time = 10
TriggerAll = TeamSide = 2
Trigger1 = Var(45) = 30
Anim = 20003
ID = 20000
Pos = 315, 160
PosType = Left
SprPriority = 997
Facing = -1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

[State 181, Explod];メッセージウィンドウ
Type = Explod
Trigger1 = Time = 10
Anim = 20100
ID = 20100
Pos = 18, 199
PosType = Left
SprPriority = 998
Facing = 1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5*571/50, 0.0

[State 181, ModifyExplod];ウィンドウ大きさ変化
type = ModifyExplod
Trigger1 = NumExplod(20100) > 0
Trigger1 = Time = [10,30]
ID = 20100
Scale = 0.5*571/50, 0.5*((Time-10)*0.05)

[State 181, Explod];メッセージ
Type = Explod
Trigger1 = Time = 30
Anim = 20200+Var(45)
ID = 20200
Pos = 18, 180
PosType = Left
SprPriority = 999
Facing = 1
BindTime = -1
OnTop = 0
OwnPal = 1
RemoveTime = -1
Scale = 0.5, 0.5

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]イントロ選択
;--------------------------------------------------
[StateDef 190]
Type = S
Ctrl = 0
VelSet = 0, 0

[State 190, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 190, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6900

[State 190, VarRandom]
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 1,100

[State 190, VarRandom]
Type = VarRandom
Trigger1 = Time = 0
V = 21
Range = 1,20

[State 190, ChangeState]
Type = ChangeState
Trigger1 = Var(20) = [1,60]
Trigger1 = Time = 0
Value = 191

[State 190, ChangeState]
Type = ChangeState
Trigger1 = Var(20) = [61,100]
Trigger1 = Time >= Var(21)
Value = 192

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]イントロ１　立ちのみ
;--------------------------------------------------
[StateDef 191]
Type = S
Ctrl = 0
Anim = 0

[State 191, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 191, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 191, ChangeState] 
Type = ChangeState
Trigger1 = Time = 60
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]イントロ２　参入　表示無し
;--------------------------------------------------
[StateDef 192]
Type = S
Ctrl = 0
VelSet = 0, 0

[State 192, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 192, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 192, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 6900

[State 192, Helper]
Type = Helper
Trigger1 = Time = 1
OwnPal = 1
PosType = P1
Pos = -130, -60
ID = 193
StateNo = 193
Name = "Intro2"

[State 192, PlaySnd]
Type = PlaySnd
TriggerAll = Anim = 6900
TriggerAll = Time > 1
Trigger1 = (Helper(193),Pos Y) >= 0
Trigger2 = Time = 38
Value = S100,19
Channel = 6

[State 192, ChangeAnim]
Type = ChangeAnim
TriggerAll = Anim = 6900
TriggerAll = Time > 1
Trigger1 = (Helper(193),Pos Y) >= 0
Trigger2 = Time = 38
Value = 47

[State 192, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 47
Trigger1 = AnimTime = 0
Value = 0

[State 192, ChangeState] 
Type = ChangeState
Trigger1 = Anim = 0
Trigger1 = AnimTime = 0
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]イントロ２　参入
;--------------------------------------------------
[StateDef 193]
Type = S
MoveType = I
Physics = N
VelSet = 0,0

[State 193, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 41
Elem = 11

[State 193, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 193, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 3.5
Y = -6.3

[State 193, Gravity]
Type = Gravity
Trigger1 = 1

[State 193, DestroySelf] 
Type = DestroySelf
Trigger1 = Pos Y >= 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中やられ　落下
;--------------------------------------------------
[StateDef 5050]
Type = A
MoveType= H
Physics = N

[State 5050, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Trigger2 = Anim != 5035
Trigger2 = Time = 0
Value = 5050

[State 5050, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

[State 5050, NotHitBy];復帰可能な時は追撃不可
Type = Null;NotHitBy
Trigger1 = CanRecover
Value = SCA
Time = 1


[State 5050, ChangeState];復帰へ
Type = ChangeState
TriggerAll = Alive
TriggerAll = CanRecover
TriggerAll = Var(49) = 0
Trigger1 = (Command = "holdfwd") || (Command = "holdback")
Trigger1 = (Command = "a") || (Command = "b") || (Command = "c")
Value = 5210

[State 5050, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]地面に衝突
;--------------------------------------------------
[StateDef 5100]
Type = L
MoveType= H
Physics = N

[State 5100, VelSet]
Type = VelSet
Trigger1 = Time = 0
Trigger1 = GetHitVar(Fall.YVel) = 0
Trigger1 = Vel X > 1
X = 1

[State 5100, FallEnvShake]
Type = FallEnvShake
Trigger1 = Time = 0

[State 5100, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = Floor(Vel Y)

[State 5100, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 5100

[State 5100, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 5100, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 5100, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.3

[State 5100, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = GetHitVar(Fall.YVel) = 0
Value = 5110

[State 5100, 9]
Type = HitFallDamage
Trigger1 = Time = 3

[State 5100, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 11
Channel = 6

[State 5100, EnvShake]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 100
Ampl = 3

[State 5100, PosFreeze]
Type = PosFreeze
Trigger1 = 1

[State 5100, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 5101

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]衝突後の跳ね上がり
;--------------------------------------------------
[StateDef 5101]
Type = L
MoveType= H
Physics = N

[State 5101, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 5160

[State 5101, HitFallVel]
Type = HitFallVel
Trigger1 = Time = 0

[State 5101, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 5101, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = -2.94

[State 5101, VelAdd]
Type = VelAdd
Trigger1 = Time > 0
Y = .42

[State 5101, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5110

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]横たわる
;--------------------------------------------------
[StateDef 5110]
Type = L
MoveType= H
Physics = N

[State 400, 1]
type = VelSet
trigger1 = command = "holdfwd"
x = 100

[State 400, 1]
type = VelSet
trigger1 = command = "holdback"
x = -100

[State 5110, FallEnvShake]
Type = FallEnvShake
Trigger1 = Time = 0

[State 5110, ChangeAnim]
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim != 5110
Value = 5170

[State 5110, HitFallDamage]
Type = HitFallDamage
Trigger1 = Time = 0

[State 5110, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 5110, VarSet]
Type = VarSet
Trigger1 = Time = 0
Trigger1 = GetHitVar(Fall.YVel) != 0
sysvar(1) = Floor(Vel Y)

[State 5110, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 5110, ChangeAnim]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0)
Value = 5110
Persistent = 0

[State 5110, ChangeState]
Type = ChangeState
TriggerAll = !Alive
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0)
Trigger3 = Anim = 5110
Value = 5150

[State 5110, VarSet]
Type = VarSet
Trigger1 = SysVar(0)
Trigger1 = Time = 0
sysvar(0) = 0

[State 5110, VelSet]
Type = VelSet
Trigger1 = 1
X = 0

[State 5110, ChangeState];横たわりその２へ
Type = ChangeState
Trigger1 = Time = 0
Value = 5111

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]横たわる（起き上がりまで）
;--------------------------------------------------
[StateDef 5111]
Type = L
MoveType= H
Physics = N

[State 5111, ChangeAnim]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0)
Value = 5110
Persistent = 0

[State 5111, ChangeState]
Type = ChangeState
TriggerAll = !Alive
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0)
Trigger3 = Anim = 5110
Value = 5150

[State 5111, VarAdd];起き上がり遅延時間の減少
Type = VarAdd
Trigger1 = 1
V = 9
Value = -1

[State 5111, VarAdd];起き上がり遅延時間の短縮
Type = VarAdd
Trigger1 = Command = "a"
Trigger2 = Command = "b"
Trigger3 = Command = "c"
V = 9
Value = -10

[State 5111, ChangeState];起き上がりへ
Type = ChangeState
Trigger1 = Var(9) <= 0
Value = 5120

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]起き上がり
;--------------------------------------------------
[StateDef 5120]
Type = L
MoveType= I
Physics = N
Anim = 5120

[State 5120, ChangeState]
Type = ChangeState
TriggerAll = Time = 0
Trigger1 = (Command = "holdfwd") || (Command = "holdback")
Trigger1 = (Command = "holda") || (Command = "holdb") || (Command = "holdc")
Trigger2 = Var(49) = 1
Value = 5125

[State 5120, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0

[State 5120, HitFallSet]
Type = HitFallSet
Trigger1 = AnimTime = 0
Value = 1

[State 5120, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 5120, NotHitBy]
Type = NotHitBy
Trigger1 = AnimTime = 0
Value = , NT,ST,HT
Time = 12

[State 5120, NotHitBy]
Type = NotHitBy
Trigger1 = AnimTime = 0
Value = SCA
Time = 3

[State 5120, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]移動起き上がり（跳躍）
;--------------------------------------------------
[StateDef 5125]
Type = L
MoveType= I
Physics = N
Anim = 5125
VelSet = 0, 0

[State 5125, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
Y = -4

;--------------------プレイヤー操作での移動方向決定
[State 5125, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
Trigger1 = Var(49) = 0
X = IfElse((Command = "holdfwd"), 8, -8)

;--------------------CPU操作での移動方向決定
[State 5125, VelSet]
Type = VelSet
TriggerAll = AnimElem = 4
TriggerAll = Var(49) = 1
TriggerAll = Vel X = 0
Trigger1 = P2Dist X = [0,60]
X = IfElse((BackEdgeDist>100), -8, 8)

[State 5125, VelSet]
Type = VelSet
TriggerAll = AnimElem = 4
TriggerAll = Var(49) = 1
TriggerAll = Vel X = 0
Trigger1 = P2Dist X > 0
X = -8

[State 5125, VelSet]
Type = VelSet
TriggerAll = AnimElem = 4
TriggerAll = Var(49) = 1
TriggerAll = Vel X = 0
Trigger1 = P2Dist X <= 0
X = 8
;--------------------

[State 5125, VelAdd]
Type = VelAdd
Trigger1 = Pos Y < 0
Y = 0.38

[State 5125, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 5125, PlayerPush]
Type = PlayerPush
Trigger1 = Pos Y < 0
Value = 0

[State 5125, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5126
Ctrl = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]移動起き上がり（着地）
;--------------------------------------------------
[StateDef 5126]
Type = L
MoveType= I
Physics = N
Anim = 5126
VelSet = 0, 0

[State 5126, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 5126, HitFallSet]
Type = HitFallSet
Trigger1 = AnimTime = 0
Value = 1

[State 5126, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 5126, NotHitBy]
Type = NotHitBy
Trigger1 = AnimTime = 0
Value = , NT,ST,HT
Time = 12

[State 5126, NotHitBy]
Type = NotHitBy
Trigger1 = AnimTime = 0
Value2 = SCA
Time = 3

[State 5126, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]横たわる（敗北）
;--------------------------------------------------
[StateDef 5150]
Type = L
MoveType= H
Physics = N
SprPriority = -3

[State 5150, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5140)
Value = 5140

[State 5150, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = Anim != [5140,5159]
Trigger1 = Anim != [5110,5119]
Value = 5110

[State 5150, VelSet]
Type = VelSet
Trigger1 = 1
X = 0

[State 5150, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 5150, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 0
Movecamera = 0, 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中復帰（低高度）
;--------------------------------------------------
[StateDef 5201]
Type = A
MoveType= H
Physics = A

[State 5201, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 5210

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中復帰（中高度）
;--------------------------------------------------
[StateDef 5210]
Type = A
MoveType= I
Physics = A
Ctrl = 0

[State 5210, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = IfElse((Command = "holdfwd"), 4, -4 )
Y = -5

[State 5210, Turn]
Type = Turn
Trigger1 = Time = 0
Trigger1 = P2Dist X < -5

[State 5210, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = IfElse((Vel X >=0), 42, 43 )

[State 5210, PalFX]
Type = PalFX
Trigger1 = Time = 0
Time = 3
Add = 128,128,128

[State 5210, Helper];高速ジャンプエフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30000
StateNo = 30000
Name = " "

[State 5210, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value = , AA, AT
Time = 13

[State 5210, PlayerPush]
Type = PlayerPush
Trigger1 = Time < 14
Value = 0

[State 5210, CtrlSet]
Type = CtrlSet
Trigger1 = Time = 15
Value = 1

[State 5210, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ラウンド開始前
;--------------------------------------------------
[StateDef 5900]
Type = S

[State 5900, VarRangeSet]
Type = VarRangeSet
Trigger1 = RoundSexisted = 0
Value = 0

[State 5900, VarRangeSet]
Type = VarRangeSet
Trigger1 = RoundSexisted = 0
FValue = 0

;--------------------初期化項目
[State 5900, VarSet];霊力残量初期化
Type = VarSet
Trigger1 = Time = 0
V = 40
Value = 1000

[State 5900, VarSet];霊力フラグ初期化
Type = VarSet
Trigger1 = Time = 0
V = 41
Value = 0

[State 5900, VarSet];霊力回復待機時間初期化
Type = VarSet
Trigger1 = Time = 0
V = 42
Value = 0

[State 5900, VarSet];ボムストック数初期化
Type = VarSet
Trigger1 = Time = 0
V = 43
Value = 2

[State 5900, VarSet];敗北判定フラグリセット
Type = VarSet
Trigger1 = RoundsExisted = 0;初出場時
Trigger1 = Time = 0
V = 51
Value = 0
;--------------------

[State 5900, PowerSet]
Type = PowerSet
Trigger1 = RoundNo = 1      ;ラウンド１で
Trigger1 = RoundsExisted = 0;初出場時
Trigger1 = Power < 1000
Value = 1000

[State 5900, ChangeState]
Type = ChangeState
Trigger1 = RoundNo = 1      ;ラウンド１で
Trigger1 = RoundsExisted = 0;初出場時
Value = 190

[State 5900, ChangeState]
Type = ChangeState
Trigger1 = RoundNo > 1      ;ラウンド２以降で
Trigger1 = RoundsExisted = 0;初出場時
Value = 192

;--------------------CPUスペル宣言関係
[State 5900, ChangeState];CPUスペル開始宣言
Type = ChangeState
Trigger1 = TeamMode = Single
Trigger1 = PalNo = [7,8]
Trigger1 = Var(50) = 1;		サブAIオン
Trigger1 = Var(51) = 1;		敗北済
Trigger1 = Var(52) = 0;		スペカ未宣言
Trigger1 = Var(54) = 0;		合戦準備
Value = 3501

[State 5900, ChangeState];CPUスペル開始再宣言
Type = ChangeState
Trigger1 = TeamMode = Single
Trigger1 = PalNo = [7,8]
Trigger1 = Var(50) = 1;		サブAIオン
Trigger1 = Var(51) = 1;		敗北済
Trigger1 = Var(52) > 0;		スペカ宣言済
Value = 3502

[Statedef 6498]
type = S
movetype = I
physics = N
velset = 0,0
ctrl = 1
anim = 6498

[State 6498]
type = explodbindtime
trigger1 = 1
time = -1
id = 6498

[State 105, Turn]
type = Turn
Trigger1 = 1

[State 6498]
type = velset
Trigger1 = Random = [0,300]
trigger1 = RoundState = 2
x=10

[State 6498]
type = velset
Trigger1 = Random = [600,900]
trigger1 = RoundState = 2
x=-10

[Statedef 6499]
type = S
movetype = I
physics = N
velset = 0,0
ctrl = 1
anim = 6499

[State 6499]
type = explodbindtime
trigger1 = 1
time = -1
id = 6499

[State 6498]
type = velset
Trigger1 = Random = [0,300]
trigger1 = RoundState = 2
x=10

[State 6498]
type = velset
Trigger1 = Random = [600,900]
trigger1 = RoundState = 2
x=-10

[State 105, Turn]
type = Turn
Trigger1 = 1

[Statedef 6500]
type = S
movetype = I
physics = N
velset = 0,0
ctrl = 1
anim = 6500

[State 6498]
type = velset
Trigger1 = Random = [0,300]
trigger1 = RoundState = 2
x=10

[State 6498]
type = velset
Trigger1 = Random = [600,900]
trigger1 = RoundState = 2
x=-10

[State 6500]
type = explodbindtime
trigger1 = 1
time = -1
id = 6500

[State 105, Turn]
type = Turn
Trigger1 = 1

[Statedef 6501]
type = S
movetype = H
physics = N
velset = 0,0
ctrl = 1
anim = 5110
sprpriority = 3

[State 6501]
type = changeanim2
trigger1 = Life = 0
value = 6501

[State 6501]
type = VelSet
trigger1 = time > 841
y = -10

[State 6501]
type = PlaySnd
trigger1 = time = 841
value = 11, 0

[State 6501]
type = PalFX
trigger1 = gametime%7 = 0
add = (random%126),(random%256),(random%256) 
mul = (random%256),(random%126),(random%256) 
sinadd = (random%256),(random%256),(random%126),6 
time = 6
ignorehitpause = 1

[State 6501]
type = lifeset
trigger1 = 1
value = 0

[Statedef 6502]
type = S
movetype = I
physics = N
velset = 0,0
ctrl = 1
anim = 6502
sprpriority = 5

[State 6502]
type = Explod
trigger1 = time = 0
anim = 6503
postype = front
sprpriority = 5
pos = 0, 0
velocity = 0, 0
accel = 0
removetime = 50
supermove = 1
persistent = 0

;---------------------------------------------------------------------------
;
[Statedef 9999]
type    = S
physics = S
ctrl = 0
anim = 47

[State 52, 1]
type = VelSet
trigger1 = Time = 0
y = 0

[State 52, 2]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 3]
type = CtrlSet
trigger1 = Time = 3
value = 1

[State 52, 4]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1
