;===============================================================================================
;---| ヘルパーステート |------------------------------------------------------------------------
;===============================================================================================
;エフェクト、システム
;
;===============================================================================================
; - エフェクトヘルパー -
;===============================================================================================
;
;===========================================================================
;-| ハイジャンプ・衝撃軌道 |------------------------------------------------
[StateDef 7050]
Type = S
MoveType = I
Physics = N
Anim = 7050
VelSet = 0,0
SprPriority = 3
Ctrl = 0

[State 7050, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7050, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| エフェクト・サウンド |------------------------
[State 7050, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6102
ID = 6102
PosType = P1
Pos = -9, 5
BindTime = -1
RemoveTime = 15
Scale = 0.75, 0.3
Facing = -1
OwnPal = 1
SprPriority = 3

[State 7050, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6102
ID = 6102
PosType = P1
Pos = 9, 5
BindTime = -1
RemoveTime = 15
Scale = 0.75, 0.3
Facing = 1
OwnPal = 1
SprPriority = 3

[State 7050, Explod]
Type = Explod
Trigger1 = Time%2 = 0
Anim = IfElse(Random<750,7405,8405)
ID = 7405
PosType = P1
Pos = 0, 0
Vel = 0, -1.0+(-1*Random%3)
Random = 20, 5
;BindTime = -1
RemoveTime = 12
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 2

[State 7050, Helper]; バースト
Type = Helper
TriggerAll = NumHelper(7205) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "JumpBEff"
StateNo = 7205
ID = 7205
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 2
Persistent = 0

[State 7050, Helper]; ダッシュ塵
Type = Null;Helper
TriggerAll = NumHelper(7051) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "JumpEff2"
StateNo = 7051
ID = 7051
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 2
Persistent = 0

;-| 透明化・角度 |--------------------------------
[State 7050, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7050, PalFx]
Type = PalFx
Trigger1 = Time > 5
Time = 1
Add = 0, 0, 0
Mul = 250-(2*Time-5), 250-(2*Time-5), 250-(2*Time-5)

[State 7050, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [0,10]
Scale = 0.5, 0.6

[State 7050, AngleDraw]; 集束
Type = AngleDraw
Trigger1 = Time > 10
Scale = 0.5-(0.04*Time-0.4), 0.6-(0.05*Time-0.5)

[State 7050, AngleSet]
Type = AngleSet
TriggerAll = Root,sysvar(1) = 0
Trigger1 = 1
Value = 0

[State 7050, AngleSet]
Type = AngleSet
TriggerAll = Root,Anim = 42
;TriggerAll = Root,sysvar(1) = 1
Trigger1 = 1
Value = -20

[State 7050, AngleSet]
Type = AngleSet
TriggerAll = Root,Anim = 43
;TriggerAll = Root,sysvar(1) = -1
Trigger1 = 1
Value = 20

;-| 消滅条件 |------------------------------------
[State 7050, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 13
Trigger2 = AnimTime = 0

;===========================================================================
;-| ハイジャンプ・バースト塵 |----------------------------------------------
; 未使用ステート
[StateDef 7051]
Type = S
MoveType = I
Physics = N
Anim = 7105
VelSet = 0,0
SprPriority = 3
Ctrl = 0

[State 7051, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7051, BindToRoot]
Type = BindToRoot
Trigger1 = Time = 0
Pos = 0, -80

[State 7051, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7051, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7051, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = 1
Scale = 0.4, 0.3

[State 7051, AngleSet]
Type = AngleSet
TriggerAll = Root,sysvar(1) = 0
Trigger1 = 1
Value = 90

[State 7051, AngleSet]
Type = AngleSet
Trigger1 = Root,Anim = 42
Trigger2 = Root,sysvar(1) = 1
Value = 60

[State 7051, AngleSet]
Type = AngleSet
Trigger1 = Root,Anim = 43
Trigger2 = Root,sysvar(1) = -1
Value = 120

;-| 消滅条件 |------------------------------------
[State 7051, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 19
Trigger2 = AnimTime = 0

;===========================================================================
;-| 魔法陣・ガードエフェクト |----------------------------------------------
[StateDef 7120]
Type = A
MoveType = I
Physics = N
Anim = 7120
SprPriority = 2

[State 7120, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7120, BindToRoot]
Type = BindToRoot
TriggerAll = (Root,StateType != C)
Trigger1 = 1
Pos = 20, -46

[State 7120, BindToRoot]
Type = BindToRoot
TriggerAll = (Root,StateType = C)
Trigger1 = 1
Pos = 20, -26

[State 7120, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| 透過 |----------------------------------------
[State 7120, Trans]
Type = Trans
Trigger1 = 1
Trans = AddAlpha; Add
AddAlpha = 196, 256

;-| 位置・角度 |----------------------------------
[State 7120, AngleDraw]
Type = AngleDraw
TriggerAll = (Root,StateType != C)
Trigger1 = 1
Scale = 0.4 , 0.32

[State 7120, AngleDraw]
Type = AngleDraw
TriggerAll = (Root,StateType = C)
Trigger1 = 1
Scale = 0.35 , 0.22

[State 7120, AngleSet]
Type = AngleSet
TriggerAll = (Root,StateType != C)
Trigger1 = 1
Value = -90

[State 7120, AngleSet]
Type = AngleSet
TriggerAll = (Root,StateType = C)
Trigger1 = 1
Value = -86

;-| 消滅条件 |------------------------------------
[State 7120, DestroySelf]
Type = DestroySelf
Trigger1 = (Root,StateNo != [120,159])

;===========================================================================
;-| 見切り・成功時 |--------------------------------------------------------
[StateDef 7130]
Type = A
MoveType = I
Physics = N
Anim = 157
VelSet = 0,0
Ctrl = 0
SprPriority = 3

[State 7130, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
IgnoreHitPause = 0

[State 7130, BindToParent]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

[State 7130, CAnim_C]
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Root,StateNo = 606
Value = 158
IgnoreHitPause = 0

[State 7130, CAnim_A]
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Root,StateNo = 607
Value = 159
IgnoreHitPause = 0

[State 7130, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7130, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub
IgnoreHitPause = 0

[State 7130, AngleDraw]; 拡大
Type = AngleDraw
Trigger1 = 1
Scale = 1.0+(0.05*Time), 1.0+(0.02*Time)
IgnoreHitPause = 0

;-| 消滅条件 |------------------------------------
[State 7130, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 9
IgnoreHitPause = 0

;===========================================================================
;-| 超必用・始動スパーク |--------------------------------------------------
[StateDef 7140]
Type = A
MoveType = I
Physics = N
Anim = 7140
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7140, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7140, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7140, Explod]; 光珠
Type = Explod
TriggerAll = Time = 0
Trigger1 = 1
Anim = 7145
ID = 7145
PosType = P1
Pos = 0, 0
;BindTime = -1
ReMoveTime = 28
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

[State 7140, Explod]; 光珠, 本体裏
Type = Explod
TriggerAll = Time = 5
Trigger1 = 1
Anim = 7146
ID = 7146
PosType = P1
Pos = 0, 0
;BindTime = -1
ReMoveTime = 16
Scale = 0.75, 0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 0
IgnoreHitPause = 0

[State 7140, Helper]; 
Type = Helper
TriggerAll = (NumHelper(7141) = 0)
Trigger1 = Time = 0
HelperType = Normal
Name = "Hsidou1"
StateNo = 7141
ID = 7141
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1

[State 7140, Helper]; 
Type = Helper
TriggerAll = (NumHelper(7142) = 0)
Trigger1 = Time = 0
HelperType = Normal
Name = "Hsidou2"
StateNo = 7142
ID = 7142
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7140, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7140, AngleDraw]; 拡大1
Type = AngleDraw
Trigger1 = Time = [0,6]
Scale = 0.1+(0.15*Time), 0.1+(0.1*Time)

[State 7140, AngleDraw]; 拡大2
Type = AngleDraw
Trigger1 = Time = [7,12]
Scale = 1.0+(0.04*Time-0.28), 0.75-(0.07*Time-0.5)

[State 7140, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [13,16]
Scale = 1.5, 0.2

[State 7140, AngleDraw]; 終了
Type = AngleDraw
Trigger1 = Time > 16
Scale = 1.5, 0.1

[State 7140, AngleSet]
Type = AngleSet
;TriggerAll = Time = 0
Trigger1 = Time = 0
Value = 55

[State 7140, AngleSet]
Type = AngleAdd
Trigger1 = 1
Value = -var(7)

;-| 変数セット |----------------------------------
[State 7140, VS(7)]; リセット
Type = VarSet
Trigger1 = Time = 0
var(7) = 0
IgnoreHitPause = 1
Persistent = 0

[State 7140, VS(7)]
Type = Null
Trigger1 = Time = [0,8]
Trigger1 = var(7) := 4
Trigger2 = Time = [9,13]
Trigger2 = var(7) := 2
Trigger3 = Time > 14
Trigger3 = var(7) := 0
IgnoreHitPause = 1

;-| 消滅条件 |------------------------------------
[State 7140, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;===========================================================================
;-| 超必用・始動スパーク 補助線 |-------------------------------------------
[StateDef 7141]
Type = A
MoveType = I
Physics = N
Anim = 7141
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7141, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7141, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7141, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7141, AngleDraw]; 拡大
Type = AngleDraw
Trigger1 = Time = [0,5]
Scale = 0.1+(0.1*Time), 0.1+(0.1*Time)

[State 7141, AngleDraw]; 横に広がる
Type = AngleDraw
Trigger1 = Time = [6,12]
Scale = 0.5-(0.05*Time-0.3), 0.75

[State 7141, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time > 12
Scale = 0.3, 0.5

[State 7141, AngleSet]
Type = AngleSet
TriggerAll = Time = 0
Trigger1 = 1
Value = -35

[State 7141, AngleSet]
Type = AngleAdd
Trigger1 = 1
Value = -var(7)

;-| 変数セット |----------------------------------
[State 7141, VS(7)]; リセット
Type = VarSet
Trigger1 = Time = 0
var(7) = 0
IgnoreHitPause = 1
Persistent = 0

[State 7141, VS(7)]
Type = Null
Trigger1 = Time = [0,13]
Trigger1 = var(7) := 3
Trigger2 = Time > 14
Trigger2 = var(7) := 0
IgnoreHitPause = 1

;-| 消滅条件 |------------------------------------
[State 7141, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;===========================================================================
;-| 超必用・始動スパーク 波紋 |---------------------------------------------
[StateDef 7142]
Type = A
MoveType = I
Physics = N
Anim = 7142
VelSet = 0,0
Ctrl = 0
SprPriority = 3

[State 7142, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7142, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7142, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7142, PalFx]
Type = Null;PalFx
Trigger1 = Time > 13
Time = 1
Add = 0, 0, 0
Mul = 250-(2*Time-13), 250-(2*Time-13), 250-(2*Time-13)

[State 7142, AngleDraw]; 拡大
Type = AngleDraw
Trigger1 = Time = [0,13]
Scale = 0.1+(0.03*Time), 0.1+(0.03*Time)

[State 7142, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time > 13
Scale = 0.5, 0.5

;-| 消滅条件 |------------------------------------
[State 7142, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;===========================================================================
;-| 超必用・始動スパークver.S |----------------------------------------------
; 1ゲージ用の短縮版
[StateDef 7145]
Type = A
MoveType = I
Physics = N
Anim = 7140
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7145, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7145, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7140, Explod]; 光珠
Type = Explod
TriggerAll = Time = 0
Trigger1 = 1
Anim = 7146
ID = 7146
PosType = P1
Pos = 0, 0
;BindTime = -1
ReMoveTime = 17
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

[State 7145, Helper]; 
Type = Helper
TriggerAll = (NumHelper(7146) = 0)
Trigger1 = Time = 0
HelperType = Normal
Name = "Hsidou1S"
StateNo = 7146
ID = 7146
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1

[State 7145, Helper]; 
Type = Helper
TriggerAll = (NumHelper(7147) = 0)
Trigger1 = Time = 0
HelperType = Normal
Name = "Hsidou2S"
StateNo = 7147
ID = 7147
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7145, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7145, AngleDraw]; 拡大1
Type = AngleDraw
Trigger1 = Time = [0,4]
Scale = 0.1+(0.15*Time), 0.1+(0.1*Time)

[State 7145, AngleDraw]; 拡大2
Type = AngleDraw
Trigger1 = Time = [5,8]
Scale = 0.7+(0.05*Time-0.25), 0.75-(0.07*Time-0.5)

[State 7145, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [9,10]
Scale = 1.0, 0.2

[State 7140, AngleDraw]; 終了
Type = AngleDraw
Trigger1 = Time > 10
Scale = 1.0, 0.1

[State 7145, AngleSet]
Type = AngleSet
;TriggerAll = Time = 0
Trigger1 = Time = 0
Value = 55

[State 7145, AngleSet]
Type = AngleAdd
Trigger1 = 1
Value = -var(7)

;-| 変数セット |----------------------------------
[State 7145, VS(7)]; リセット
Type = VarSet
Trigger1 = Time = 0
var(7) = 0
IgnoreHitPause = 1
Persistent = 0

[State 7145, VS(7)]
Type = Null
Trigger1 = Time = [0,4]
Trigger1 = var(7) := 6
Trigger2 = Time = [5,9]
Trigger2 = var(7) := 3
Trigger3 = Time > 9
Trigger3 = var(7) := 0
IgnoreHitPause = 1

;-| 消滅条件 |------------------------------------
[State 7145, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 12

;===========================================================================
;-| 超必用・始動スパーク 補助線S |------------------------------------------
[StateDef 7146]
Type = A
MoveType = I
Physics = N
Anim = 7141
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7146, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7146, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7146, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7146, AngleDraw]; 拡大
Type = AngleDraw
Trigger1 = Time = [0,3]
Scale = 0.1+(0.05*Time), 0.1+(0.1*Time)

[State 7146, AngleDraw]; 横に広がる
Type = AngleDraw
Trigger1 = Time = [4,9]
Scale = 0.2-(0.01*Time-0.4), 0.5

[State 7146, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time > 9
Scale = 0.15, 0.4

[State 7146, AngleSet]
Type = AngleSet
TriggerAll = Time = 0
Trigger1 = 1
Value = -35

[State 7146, AngleSet]
Type = AngleAdd
Trigger1 = 1
Value = -var(7)

;-| 変数セット |----------------------------------
[State 7146, VS(7)]; リセット
Type = VarSet
Trigger1 = Time = 0
var(7) = 0
IgnoreHitPause = 1
Persistent = 0

[State 7146, VS(7)]
Type = Null
Trigger1 = Time = [0,6]
Trigger1 = var(7) := 5
Trigger2 = Time > 6
Trigger2 = var(7) := 0
IgnoreHitPause = 1

;-| 消滅条件 |------------------------------------
[State 7146, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 12

;===========================================================================
;-| 超必用・始動スパーク 波紋S |--------------------------------------------
[StateDef 7147]
Type = A
MoveType = I
Physics = N
Anim = 7142
VelSet = 0,0
Ctrl = 0
SprPriority = 3

[State 7147, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7147, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7147, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7147, AngleDraw]; 拡大
Type = AngleDraw
Trigger1 = Time = [0,6]
Scale = 0.1+(0.02*Time), 0.1+(0.02*Time)

[State 7147, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time > 6
Scale = 0.35, 0.35

;-| 消滅条件 |------------------------------------
[State 7147, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 12

;===========================================================================
;-| 魔法陣・開始前イントロ |------------------------------------------------
[StateDef 7191]
Type = A
MoveType = I
Physics = N
Anim = 7121
SprPriority = 0

[State 7191, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7191, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = -5, 0

[State 7191, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| サウンド・エフェクト |------------------------
[State 7191, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = s1500, 21

[State 7191, Explod]; 光珠・前
Type = Explod
TriggerAll = Time > 10
TriggerAll = Time < 55
Trigger1 = GameTime%1 = 0
Anim = 7400
ID = 7400
PosType = P1
Pos = 0, 7
Random = 80, 10
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 3

[State 7191, Explod]; 光珠・奥
Type = Explod
TriggerAll = Time > 10
TriggerAll = Time < 55
Trigger1 = GameTime%1 = 0
Anim = 7400
ID = 7400
PosType = P1
Pos = 0, -5
Random = 70, 12
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 1

;-| 透過 |----------------------------------------
[State 7191, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
;AddAlpha = 196, 256

[State 7514, PalFx]
Type = PalFx
TriggerAll = Time = [0,56]
Trigger1 = Time = 0
Trigger2 = Time%21 = 0
Time = 15
Add = 15, 15, 15
SinAdd = 20,20,20,30

[State 7191, PalFx]
Type = PalFx
Trigger1 = Time > 56
Time = 1
Add = 0, 0, 0
Mul = 240-(4*Time-50), 240-(4*Time-50), 240-(4*Time-50)

;-| 位置・角度 |----------------------------------
[State 7191, AngleDraw]; 集束
Type = AngleDraw
Trigger1 = Time = [0,10]
Scale = 0.1+(0.03*Time), 0.05+(0.02*Time)

[State 7191, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [11,52]
Scale = 0.5, 0.25

[State 7191, AngleDraw]; 再集束
Type = AngleDraw
Trigger1 = Time = [53,58]
Scale = 0.5-(0.02*Time-1.06), 0.25-(0.01*Time-0.53)

[State 7191, AngleDraw]; 拡散
Type = AngleDraw
Trigger1 = Time > 58
Scale = 0.3+(0.02*Time-1.16), 0.15+(0.01*Time-0.58)

;-| 消滅条件 |------------------------------------
[State 7191, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 70
Trigger2 = (Root,StateNo != 191)


;===========================================================================
;-| 衝撃破・ダッシュ |------------------------------------------------------
[StateDef 7200]
Type = S
MoveType = I
Physics = N
Anim = 7204
VelSet = 0,0
SprPriority = 5
Ctrl = 0

[State 7200, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7200, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| サウンド・エフェクト |------------------------
[State 7200, Explod]; 光珠・Fwd
Type = Explod
TriggerAll = (Root,StateNo = 100) || (Root,StateNo = 110)
Trigger1 = Time%3 = 0
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Vel = -6+(Random%3),-6+(Random%12)
Random = 20, 5
;BindTime = -1
RemoveTime = 12
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 2

[State 7200, Explod]; 光珠・Back
Type = Explod
TriggerAll = (Root,StateNo = 105) || (Root,StateNo = 115)
Trigger1 = Time%3 = 0
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Vel = 3+(Random%3),-3+(Random%6)
Random = 20, 5
;BindTime = -1
RemoveTime = 12
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 2

[State 7200, Explod]; ブースト・Fwd
Type = Explod
TriggerAll = (Root,StateNo = 100) || (Root,StateNo = 110)
Trigger1 = Time = 0
Anim = 7100
ID = 7100
PosType = P1
Pos = -3, 0
;BindTime = -1
RemoveTime = 13
Scale = 0.6, 0.75
OwnPal = 1
Facing = 1
SprPriority = 3
Persistent = 0

[State 7200, Explod]; ブースト・Fwd2
Type = Explod
TriggerAll = (Root,StateNo = 100) || (Root,StateNo = 110)
Trigger1 = Time = 0
Anim = 7105
ID = 7105
PosType = P1
Pos = 15, 0
;BindTime = -1
RemoveTime = 19
Scale = 0.3, 0.5
Trans = Add
OwnPal = 1
SprPriority = 3

[State 7200, Explod]; ブースト・Back
Type = Explod
TriggerAll = (Root,StateNo = 105) || (Root,StateNo = 115)
Trigger1 = Time = 0
Anim = 7100
ID = 7100
PosType = P1
Pos = 5, 0
;BindTime = -1
RemoveTime = 13
Scale = 0.5, 0.75
OwnPal = 1
Facing = -1
SprPriority = 3
Persistent = 0

[State 7200, Explod]; ブースト・Back2
Type = Explod
TriggerAll = (Root,StateNo = 105) || (Root,StateNo = 115)
Trigger1 = Time = 0
Anim = 7106
ID = 7106
PosType = P1
Pos = -5, 0
;BindTime = -1
RemoveTime = 19
Scale = 0.3, 0.5
Trans = Add
OwnPal = 1
SprPriority = 3

[State 7200, Explod]; 衝撃・楕円Fwd
Type = Explod
TriggerAll = (Root,StateNo = 100) || (Root,StateNo = 110)
Trigger1 = Time = 0
Anim = 7301
ID = 7301
PosType = P1
Pos = 3, 0
;BindTime = -1
RemoveTime = 14
Scale = 0.7, 0.85
OwnPal = 1
Facing = 1
SprPriority = 4
Persistent = 0

[State 7200, Explod]; 衝撃・楕円Back
Type = Explod
TriggerAll = (Root,StateNo = 105) || (Root,StateNo = 115)
Trigger1 = Time = 0
Anim = 7301
ID = 7301
PosType = P1
Pos = -2, 0
;BindTime = -1
RemoveTime = 14
Scale = 0.7, 0.85
OwnPal = 1
Facing = -1
SprPriority = 4
Persistent = 0

;-| 透明化・角度 |--------------------------------
[State 7200, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7200, PalFx]
Type = PalFx
Trigger1 = Time > 8
Time = 1
Add = 0, 0, 0
Mul = 250-(2*Time-8), 250-(2*Time-8), 250-(2*Time-8)

[State 7200, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = 0
Scale = 0.4, 0.3

[State 7200, AngleDraw]; 拡散
Type = AngleDraw
Trigger1 = Time > 0
Scale = 0.4+(0.02*Time), 0.3+(0.01*Time)

[State 7200, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = -90

;-| 消滅条件 |------------------------------------
[State 7200, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 14
Trigger2 = AnimTime = 0

;===========================================================================
;-| 衝撃破・ジャンプ |------------------------------------------------------
[StateDef 7205]
Type = S
MoveType = I
Physics = N
Anim = 7204
VelSet = 0,0
SprPriority = 8
Ctrl = 0

[State 7205, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7205, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7205, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7205, PalFx]
Type = PalFx
Trigger1 = Time > 8
Time = 1
Add = 0, 0, 0
Mul = 250-(2*Time-8), 250-(2*Time-8), 250-(2*Time-8)

[State 7205, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = 0
Scale = 0.2, 0.2

[State 7205, AngleDraw]; 拡散
Type = AngleDraw
Trigger1 = Time > 0
Scale = 0.2+(0.05*Time), 0.2+(0.02*Time)

;-| 消滅条件 |------------------------------------
[State 7205, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 13
Trigger2 = AnimTime = 0

;===========================================================================
;-| 緊急回避・軌道線 |------------------------------------------------------
[StateDef 7210]
Type = S
MoveType = I
Physics = N
Anim = 7141
VelSet = 0,0
SprPriority = 5
Ctrl = 0

[State 7210, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7210, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 変数セット |----------------------------------
[State 7210, Null]
Type = Null
TriggerAll = (Time = 0)
Trigger1 = Root,var(20) = 0
Trigger1 = var(20) := 0
Trigger2 = Root,var(20) = 1
Trigger2 = var(20) := 1
Trigger3 = Root,var(20) = 2
Trigger3 = var(20) := 2
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 7210, VelAdd]
Type = VelAdd
Trigger1 = Time = 0
Y = -12.0+Random%6

[State 7210, VelAdd]
Type = VelAdd
TriggerAll = var(20) = 1
Trigger1 = Time = 0
X = 1.0+Random%2

[State 7210, VelAdd]
Type = VelAdd
TriggerAll = var(20) = 2
Trigger1 = Time = 0
X = -2.0+Random%1

;-| 透明化・角度 |--------------------------------
[State 7210, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7210, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.4, 0.4

[State 7210, AngleSet]
Type = AngleSet
TriggerAll = var(20) = 0
Trigger1 = 1
Value = 90

[State 7210, AngleSet]
Type = AngleSet
TriggerAll = var(20) = 1
Trigger1 = 1
Value = 75

[State 7210, AngleSet]
Type = AngleSet
TriggerAll = var(20) = 2
Trigger1 = 1
Value = 115

;-| 消滅条件 |------------------------------------
[State 7210, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 8
Trigger2 = AnimTime = 0

;===========================================================================
;-| 魔力解放・衝撃破1 |-----------------------------------------------------
[StateDef 7220]
Type = A
MoveType = I
Physics = N
Anim = 7206
SprPriority = 4

[State 7220, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7220, AfterImage]
Type = AfterImage
Trigger1 = 0
Time = 10
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 7220, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 0, -50

[State 7220, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| サウンド・エフェクト |------------------------
[State 7220, Helper]
Type = Helper
TriggerAll = NumHelper(7221) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "KaihouBU02"
StateNo = 7221
ID = 7221
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7220, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7220, PalFx]
Type = PalFx
Trigger1 = Time > 19
Time = 1
Add = 0, 0, 0
Mul = 255-(3*Time-19), 255-(3*Time-19), 255-(3*Time-19)

[State 7220, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.1-(0.1*Time), 0.1-(0.1*Time)

[State 7220, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = -40

;-| 消滅条件 |------------------------------------
[State 7220, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;===========================================================================
;-| 魔力解放・衝撃破2 |-----------------------------------------------------
[StateDef 7221]
Type = A
MoveType = I
Physics = N
Anim = 7206
SprPriority = 4

[State 7221, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7221, AfterImage]
Type = AfterImage
Trigger1 = 0
Time = 10
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 7221, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0, 0

[State 7221, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| 位置・角度 |----------------------------------
[State 7221, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7391, PalFx]
Type = PalFx
Trigger1 = Time > 19
Time = 1
Add = 0, 0, 0
Mul = 255-(3*Time-19), 255-(3*Time-19), 255-(3*Time-19)

[State 7221, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.1-(0.1*Time), 0.1-(0.1*Time)

[State 7221, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 40

;-| 消滅条件 |------------------------------------
[State 7221, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;===========================================================================
;-| ヒットスパーク・閃光 |--------------------------------------------------
[StateDef 7260]
Type = A
MoveType = I
Physics = N
Anim = 8262
VelSet = 0,0
Ctrl = 0
SprPriority = 7

[State 7260, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7260, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7260, Explod]; 光珠
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7260, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7260, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = 1
Scale = 1.5, 0.3

[State 7260, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 25+Random%120

;-| 消滅条件 |------------------------------------
[State 7260, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 14
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0

;===========================================================================
;-| ヒットスパーク・閃光2 |-------------------------------------------------
[StateDef 7261]
Type = A
MoveType = I
Physics = N
Anim = 7260
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7261, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7261, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7261, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 6
Persistent = 0

[State 7261, Explod]; スパーク・裏
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.75, 0.75
Trans = Sub
OwnPal = 1
SprPriority = 5
Persistent = 0

[State 7261, Explod]; 光珠
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7261, Trans]
Type = Null;Trans
Trigger1 = 1
Trans = Add

[State 7261, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7261, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = 1
Scale = 5.0, 0.5

[State 7261, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 25+Random%120

[State 7261, PosAdd]
Type = Null;PosAdd
TriggerAll = Time = 0
Trigger1 = (Root,StateNo = [1500,1501])
Trigger2 = (Root,StateNo = 2600) || (Root,StateNo = 4000) 
Y = Enemy,Const(Size.Mid.Pos.Y)+35+Random%12

;-| 消滅条件 |------------------------------------
[State 7261, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 14
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0

;===========================================================================
;-| ヒットスパーク・汎用 必殺技 |-------------------------------------------
[StateDef 7262]
Type = A
MoveType = I
Physics = N
Anim = 8262;7262
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7262, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7262, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7262, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 6
Persistent = 0

[State 7262, Explod]; スパーク・サブカラー
Type = Explod
Trigger1 = Time = 0
Anim = 8250
ID = 8250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 5
Persistent = 0

[State 7262, Explod]; スパーク・裏
Type = Explod
Trigger1 = Time = 0
Anim = 8251
ID = 8251
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.75, 0.75
Trans = Sub
OwnPal = 1
SprPriority = 5
Persistent = 0

[State 7262, Explod]; 光珠1
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.75,0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

[State 7262, Explod]; 光珠2
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.75,0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

[State 7262, Explod]; 
Type = Explod
TriggerAll = Time = 0
Trigger1 = Root,StateNo = [3500,3502]
Anim = 7146
ID = 7146
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 16
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7262, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7262, AngleDraw]; 等倍
Type = AngleDraw
TriggerAll = Time = [0,8]
Trigger1 = 1
Scale = 0.5, 0.4

[State 7262, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 8
Trigger1 = 1
Scale = 0.5, 0.4-(0.04*Time-0.32)

[State 7262, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 25+Random%120

[State 7262, PosAdd]
Type = Null;PosAdd
TriggerAll = Time = 0
Trigger1 = (Root,StateNo = [1500,1501])
Trigger2 = (Root,StateNo = 2600) || (Root,StateNo = 4000) 
Y = Enemy,Const(Size.Mid.Pos.Y)+35+Random%12

;-| 消滅条件 |------------------------------------
[State 7262, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 12
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0

;===========================================================================
;-| ヒットスパーク・汎用 通常弱 |-------------------------------------------
[StateDef 7263]
Type = A
MoveType = I
Physics = N
Anim = 7262
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7263, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
Flag2 = Invisible

[State 7263, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7263, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 6
Persistent = 0

[State 7263, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8251
ID = 8251
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 5
Persistent = 0

[State 7263, Explod]; 光珠
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.5,0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7263, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7263, AngleDraw]; 等倍
Type = AngleDraw
TriggerAll = Time = [0,8]
Trigger1 = 1
Scale = 0.5, 0.4

[State 7263, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 8
Trigger1 = 1
Scale = 0.5, 0.4-(0.04*Time-0.32)

[State 7263, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 25+Random%120

[State 7263, PosAdd]
Type = Null;PosAdd
TriggerAll = Time = 0
Trigger1 = (Root,StateNo = [1500,1501])
Trigger2 = (Root,StateNo = 2600) || (Root,StateNo = 4000) 
Y = Enemy,Const(Size.Mid.Pos.Y)+35+Random%12

;-| 消滅条件 |------------------------------------
[State 7263, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 12
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0

;===========================================================================
;-| ヒットスパーク・汎用 通常中 |-------------------------------------------
[StateDef 7264]
Type = A
MoveType = I
Physics = N
Anim = 7262
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7264, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
Flag2 = Invisible

[State 7264, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7264, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 6
Persistent = 0

[State 7264, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 1.0, 1.0
OwnPal = 1
SprPriority = 6
Persistent = 0

[State 7264, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8251
ID = 8251
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 5
Persistent = 0

[State 7264, Explod]; 光珠
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.5,0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7264, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7264, AngleDraw]; 等倍
Type = AngleDraw
TriggerAll = Time = [0,8]
Trigger1 = 1
Scale = 0.5, 0.4

[State 7264, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 8
Trigger1 = 1
Scale = 0.5, 0.4-(0.04*Time-0.32)

[State 7264, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 25+Random%120

;-| 消滅条件 |------------------------------------
[State 7264, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 12
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0


;===========================================================================
;-| ヒットスパーク・汎用 通常強 |-------------------------------------------
[StateDef 7265]
Type = A
MoveType = I
Physics = N
Anim = 8262
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7265, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7265, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7265, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 6
Persistent = 0

[State 7265, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7250
ID = 7250
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 1.0, 1.0
OwnPal = 1
SprPriority = 6
Persistent = 0

[State 7265, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8251
ID = 8251
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 10
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 5
Persistent = 0

[State 7265, Explod]; 光珠
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.5,0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7265, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7265, AngleDraw]; 等倍
Type = AngleDraw
TriggerAll = Time = [0,8]
Trigger1 = 1
Scale = 0.28, 0.25

[State 7265, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 8
Trigger1 = 1
Scale = 0.28, 0.25-(0.03*Time-0.24)

[State 7265, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 25+Random%120

;-| 消滅条件 |------------------------------------
[State 7265, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 12
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0

;===========================================================================
;-| ヒットスパーク・閃光中 |------------------------------------------------
[StateDef 7266]
Type = A
MoveType = I
Physics = N
Anim = 8262
VelSet = 0,0
Ctrl = 0
SprPriority = 7

[State 7266, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7266, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7266, Explod]; 光珠
Type = Explod
TriggerAll = Time = [0,7]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7266, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7266, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = 1
Scale = 0.8, 0.25

[State 7260, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 25+Random%120

;-| 消滅条件 |------------------------------------
[State 7266, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 14
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0

;===========================================================================
;-| ねこつめ・打撃Add |-----------------------------------------------------
[StateDef 7300]
Type = S
MoveType = I
Physics = N
Anim = 7450
VelSet = 0,0
SprPriority = 4
Ctrl = 0

[State 7300, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7300, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7300, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7300, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.8, 1.0

[State 7300, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 1000
Trigger1 = 1
Value = -8

[State 7300, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 1005
Trigger1 = 1
Value = -18

[State 7300, AngleSet]
Type = AngleSet
Trigger1 = Root,StateNo = [2100,2105]
Trigger2 = Root,StateNo = [3600,3605]
Value = 15

[State 7300, BindToRoot]
Type = BindToRoot
Trigger1 = Root,StateNo = [2100,2105]
Trigger2 = Root,StateNo = [3600,3605]
Pos = -20,-69

;-| 消滅条件 |------------------------------------
[State 7300, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,StateNo != 2300

;===========================================================================
;-| ねこつめ・打撃Sub |-----------------------------------------------------
[StateDef 7301]
Type = S
MoveType = I
Physics = N
Anim = 7522
VelSet = 0,0
SprPriority = 5
Ctrl = 0

[State 7301, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7301, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

[State 7301, Helper]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "HitEf7302"
StateNo = 7302
ID = 7302
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| 透明化・角度 |--------------------------------
[State 7301, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7301, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.4, 0.6

[State 7301, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 14

;-| 消滅条件 |------------------------------------
[State 7301, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,StateNo != 2300

;===========================================================================
;-| ねこついき・打撃2 |-----------------------------------------------------
[StateDef 7302]
Type = S
MoveType = I
Physics = N
Anim = 8524
VelSet = 0,0
SprPriority = 4
Ctrl = 0

[State 7302, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7302, BindToParent]
Type = BindToParent
Trigger1 = 1
Pos = 0, 0

[State 7302, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7301, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7301, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.4, 0.6

[State 7301, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 14

;-| 消滅条件 |------------------------------------
[State 7302, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,StateNo != 2300

;===========================================================================
;-| ねこついき・打撃Add |---------------------------------------------------
[StateDef 7305]
Type = S
MoveType = I
Physics = N
Anim = 7504
VelSet = 0,0
SprPriority = 6
Ctrl = 0

[State 7305, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7305, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = -36, -42

[State 7305, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

[State 7305, Helper]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "HitEf7306"
StateNo = 7306
ID = 7306
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| 透明化・角度 |--------------------------------
[State 7305, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7305, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.62, 0.78

[State 7305, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = -115

;-| 消滅条件 |------------------------------------
[State 7305, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,StateNo != 2611

;===========================================================================
;-| ねこついき・打撃Sub |---------------------------------------------------
[StateDef 7306]
Type = S
MoveType = I
Physics = N
Anim = 6504
VelSet = 0,0
SprPriority = 8
Ctrl = 0

[State 7306, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7306, BindToParent]
Type = BindToParent
Trigger1 = 1
Pos = 0, 0

[State 7306, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7306, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7306, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.6, 0.75

[State 7306, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = -115

;-| 消滅条件 |------------------------------------
[State 7306, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,StateNo != 2611

;===========================================================================
;-| 火炎弾・Add |-----------------------------------------------------------
[StateDef 7350]
Type = A
MoveType = A
Physics = N
Anim = 20011
VelSet = 0,0
Ctrl = 0
SprPriority = 10

[State 7350, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7397, AssertSpecial]
Type = AssertSpecial
Trigger1 = MoveContact
Flag = Invisible

[State 7397, ChangeAnim]
Type = ChangeAnim
Trigger1 = MoveContact
Trigger1 = Anim = 20011
Value = 20012
IgnoreHitPause = 0
Persistent = 0

[State 7350, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AP
Slot = 1
StateNo = 7352
Time = 1
Forceair = 0

[State 7350, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = ,AA,AT

[State 7350, StateTypeSet]
Type = StateTypeSet
TriggerA = MoveType = A
Trigger1 = Time = 55
Trigger2 = MoveContact
MoveType = I
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 7350, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.2+fvar(2)
IgnoreHitPause = 1

[State 7350, Null]
Type = Null
Trigger1 = fvar(2) > 0.08
Trigger1 = fvar(2) := 0
Trigger2 = Time = 0
Trigger2 = fvar(5) := 5.5
Trigger3 = Time = 30
Trigger3 = fvar(5) := 4.0
Trigger4 = Time = 35
Trigger4 = fvar(5) := 3.0
Trigger5 = Time = 40
Trigger5 = fvar(5) := 2.0
Trigger6 = Time = 43
Trigger6 = fvar(5) := 1.5
Trigger7 = Time = 46
Trigger7 = fvar(5) := 1.0
Trigger8 = (Time = 55) || (MoveContact) || (Anim = 20012)
Trigger8 = fvar(5) := 0
IgnoreHitPause = 1

[State 7350, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%2 = 0
fvar(2) = 0.01
IgnoreHitPause = 1

;-| エフェクト・サウンド |------------------------
[State 7350, PlaySnd]
Type = PlaySnd
Trigger1 = MoveHit
Value = s1500, 0
Persistent = 0

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
Trigger1 = Time = 0
Trigger2 = Time = 12
Trigger3 = Time = 24
Trigger4 = Time = 36
Anim = 8404
ID = 8404
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 12
Scale = 0.17, 0.17
SuperMoveTime = 0
PauseMoveTime = 0
OwnPal = 1
SprPriority = 2
IgnoreHitPause = 0

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
Trigger1 = Time = 0
Trigger2 = Time = 12
Trigger3 = Time = 24
Trigger4 = Time = 36
Anim = 20010
ID = 20010
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.16, 0.16
OwnPal = 1
SprPriority = 11

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
Trigger1 = Time = 0
Trigger2 = Time = 12
Trigger3 = Time = 24
Trigger4 = Time = 36
Anim = 8811
ID = 8810
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.2, 0.2
OwnPal = 1
SprPriority = 3

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
Trigger1 = Time = 0
Trigger2 = Time = 10
Trigger3 = Time = 20
Trigger4 = Time = 30
Trigger5 = Time = 40
Anim = 20024
ID = 20024
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 8
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.6, 0.6
OwnPal = 1
SprPriority = 5

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
Trigger1 = Time = 0
Trigger2 = Time = 12
Trigger3 = Time = 24
Trigger4 = Time = 36
Trigger5 = Time = 50
Anim = 19001
ID = 19001
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 20
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.2, 0.15
OwnPal = 1
SprPriority = 12

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
Trigger1 = Time = 0
Trigger2 = Time = 12
Trigger3 = Time = 24
Trigger4 = Time = 36
Trigger5 = Time = 50
Anim = 16001
ID = 16001
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 20
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.22, 0.22
OwnPal = 1
SprPriority = 0

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
Trigger1 = Time = 34
Anim = 14002
ID = 14002
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 18
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.17, 0.17
OwnPal = 1
SprPriority = 5

[State 7350, Explod]
Type = Explod
Trigger1 = MoveContact
Anim = 19000
ID = 19000
PosType = P1
Pos = 10, 0
BindTime = -1
RemoveTime = 38
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.35, 0.35
OwnPal = 1
SprPriority = 12
Persistent = 0

[State 7350, Explod]
Type = Explod
Trigger1 =  MoveContact
Anim = 16000
ID = 16000
PosType = P1
Pos = 10, 0
BindTime = -1
RemoveTime = 38
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.3, 0.3
Trans = Sub
OwnPal = 1
SprPriority = 10
Persistent = 0

[State 7350, Explod]
Type = Explod
Trigger1 = MoveContact
Anim = 19006
ID = 19006
PosType = P2
Pos = 0, -20
BindTime = -1
RemoveTime = 33
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 12
Persistent = 0

[State 7350, Explod]
Type = Explod
TriggerAll = MoveContact = 0
TriggerAll = Time < 50
Trigger1 = Time = 0
Trigger2 = Time%4 = 0
Anim = 20008
ID = 20008
PosType = P1
Pos = 0, 0
;BindTime = -1
RemoveTime = 11
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 4

[State 7350, Helper]
Type = Helper
TriggerAll = NumHelper(7351) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "SP_Fb02"
StateNo = 7351
ID = 7351
PosType = P1
Pos = 0,0
SuperMoveTime = 0
PauseMoveTime = 0
OwnPal = 1
KeyCtrl = 0 
SprPriority = 9
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7350, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7350, VelSet]
Type = VelSet
Trigger1 = 1
X = 0.0+fvar(5)

[State 7350, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,5]
Trigger1 = 1
Scale = 0.01+(0.02*Time), 0.01+(0.02*Time)

[State 7350, AngleD]; 等倍
Type = AngleDraw
TriggerAll = Time = [6,50]
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 7350, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 50
Trigger1 = 1
Scale = 0.13-(0.02*Time-1.0), 0.13-(0.02*Time-1.0)

[State 7350, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| ヒット定義 |----------------------------------
[State 7350, HitDef]
Type = HitDef
Trigger1 = Time = 1
Trigger2 = Time = 20
ID = 7350
Attr = ,SP
Damage = 80, 1
GuardFlag = MA
HitFlag = MAFP
AnimType = Hard
AffectTeam = E
Priority = 5, Hit
PauseTime = 0, 4
GetPower = 0, 0
GivePower = 0, 0
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = 0, 0
HitSound = s1500, 1
GuardSound = s2000, 0
Ground.Type = High
Air.Type = High
Ground.SlideTime = 15
Guard.SlideTime = 15
Ground.HitTime = 20
Guard.HitTime = 20
Air.HitTime = 10
Guard.CtrlTime = 20
AirGuard.CtrlTime = 20
Ground.Velocity = -3.0, -3.5
Guard.Velocity = -3.0
Air.Velocity = -4.0, -3
AirGuard.Velocity = -1.5, -1.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
PalFX.Time = 50
;PalFX.Color = 128
;PalFX.InvertAll = 1
PalFX.SinAdd = -150,-150,-150,100

;-| 消滅条件 |------------------------------------
[State 7350, DestroySelf]
Type = DestroySelf
Trigger1 = Anim = 20011
Trigger1 = Time > 70; 55
Trigger2 = Anim = 20012
Trigger2 = AnimTime = 0

;===========================================================================
;-| 火炎弾・Sub |-----------------------------------------------------------
[StateDef 7351]
Type = A
MoveType = A
Physics = N
Anim = 8811
VelSet = 0,0
Ctrl = 0
SprPriority = 6

[State 7351, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7351, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

[State 7351, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 変数セット |----------------------------------
[State 7351, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.15+fvar(2)
IgnoreHitPause = 1

[State 7351, Null]
Type = Null
Trigger1 = fvar(2) > 0.08
Trigger1 = fvar(2) := 0
IgnoreHitPause = 1

[State 7351, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%2 = 0
fvar(2) = 0.01
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7351, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7351, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,5]
Trigger1 = 1
Scale = 0.02+(0.02*Time), 0.02+(0.02*Time)

[State 7351, AngleD]; 等倍
Type = AngleDraw
TriggerAll = Time = [6,50]
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 7351, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 50
Trigger1 = 1
Scale = 0.13-(0.02*Time-1.0), 0.13-(0.02*Time-1.0)

[State 7351, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| 消滅条件 |------------------------------------
[State 7351, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 55
Trigger2 = NumHelper(7350) = 0
Trigger3 = Parent,Anim != 20011

;===========================================================================
;-| 火炎弾・相殺消滅 |------------------------------------------------------
[StateDef 7352]
Type = A
MoveType = I
Physics = N
Anim = 99999
VelSet = 0,0
Ctrl = 0
SprPriority = 6

[State 7352, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
Flag2 = Invisible

[State 7352, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7352, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7352, VelSet]
Type = VelSet
Trigger1 = 1
X = 0
Y = 0

;-| 消滅条件 |------------------------------------
[State 7352, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 15

;===========================================================================
;-| 暗黒弾・Sub |-----------------------------------------------------------
[StateDef 7360]
Type = A
MoveType = A
Physics = N
Anim = 8812
VelSet = 0,0
Ctrl = 0
SprPriority = 10

[State 7360, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7360, HitOverride1]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AT,AP
Slot = 1
StateNo = 7360
Time = 1
Forceair = 0

[State 7360, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 7360, StateTypeSet]
Type = StateTypeSet
TriggerAll = MoveType = A
Trigger1 = Time = 34
MoveType = I
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 7360, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.3+fvar(2)
IgnoreHitPause = 1

[State 7360, Null]
Type = Null
Trigger1 = fvar(2) > 0.1
Trigger1 = fvar(2) := 0
Trigger2 = Time = 0
Trigger2 = fvar(5) := 3.5
Trigger3 = Time = 15
Trigger3 = fvar(5) := 3.0
Trigger4 = Time = 20
Trigger4 = fvar(5) := 2.5
Trigger5 = Time = 22
Trigger5 = fvar(5) := 2.0
Trigger6 = Time = 25
Trigger6 = fvar(5) := 1.5
Trigger7 = Time = 29
Trigger7 = fvar(5) := 1.0
Trigger8 = Time = 34
Trigger8 = fvar(5) := 0
IgnoreHitPause = 1

[State 7360, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%2 = 0
fvar(2) = 0.02
IgnoreHitPause = 1

;-| エフェクト・サウンド |------------------------
[State 7360, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8404
ID = 8404
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 45
Scale = 0.3, 0.3
SuperMoveTime = 0
PauseMoveTime = 0
OwnPal = 1
SprPriority = 8
IgnoreHitPause = 0

[State 7360, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7404
ID = 7404
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 45
Scale = 0.3, 0.3
SuperMoveTime = 0
PauseMoveTime = 0
OwnPal = 1
SprPriority = 8
IgnoreHitPause = 0

[State 7360, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7811
ID = 7811
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 40
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.25, 0.25
OwnPal = 1
SprPriority = 11

[State 7360, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8811
ID = 8811
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 40
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.35, 0.35
OwnPal = 1
SprPriority = 11

[State 7360, Explod]
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time = 10
Trigger3 = Time = 19
Trigger4 = Time = 29
Anim = 16000
ID = 16000
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 18
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.38, 0.38
OwnPal = 1
SprPriority = 12

[State 7360, Explod]
Type = Explod
Trigger1 = Time = 29
Anim = 14002
ID = 14002
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 18
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.3, 0.3
OwnPal = 1
SprPriority = 5

[State 7360, Explod]
Type = Explod
Trigger1 = Time < 34
Trigger1 = Time%5 = 0
Anim = 8400
ID = 8400
PosType = P1
Pos = 0, 0
;BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 4

[State 7360, Explod]
Type = Explod
Trigger1 = MoveHit
Anim = 16005
ID = 16005
PosType = P2
Pos = 0, -30
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 12

[State 7360, Helper]
Type = Helper
TriggerAll = NumHelper(7361) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "SP_Db02"
StateNo = 7361
ID = 7361
PosType = P1
Pos = 0,0
SuperMoveTime = 0
PauseMoveTime = 0
OwnPal = 1
KeyCtrl = 0 
SprPriority = 9
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7360, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7360, VelSet]
Type = VelSet
Trigger1 = 1
X = 0.0+fvar(5)

[State 7360, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,5]
Trigger1 = 1
Scale = 0.1+(0.03*Time), 0.1+(0.03*Time)

[State 7360, AngleD]; 等倍
Type = AngleDraw
TriggerAll = Time = [6,29]
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 7360, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 29
Trigger1 = 1
Scale = 0.3-(0.04*Time-1.16), 0.3-(0.04*Time-1.16)

[State 7360, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| ヒット定義 |----------------------------------
[State 7360, HitDef]
Type = HitDef
Trigger1 = Time = 1
Trigger2 = Time = 16
Trigger3 = Time = 22
Trigger4 = Time = 28
ID = 7360
Attr = ,SP
Damage = 20, 0
GuardFlag = MA
HitFlag = MAFP
AnimType = Hard
AffectTeam = E
Priority = 7, Hit
PauseTime = 0, 0
GetPower = 0, 0
GivePower = 0, 0
;SparkNo = s7250
Guard.SparkNo = s7300
;SparkXY = 0, 0
HitSound = s510, 1
GuardSound = s110, 0
Ground.Type = High
Air.Type = High
Ground.SlideTime = 15
Guard.SlideTime = 6
Ground.HitTime = 34
Guard.HitTime = 12
Air.HitTime = 34
Guard.CtrlTime = 20
AirGuard.CtrlTime = 12
Ground.Velocity = -2.0, 0
Guard.Velocity = -2.0
Air.Velocity = -4.0, -2
AirGuard.Velocity = -1.5, 0
Fall = 0
Air.Fall = 1
Fall.Recover = 0
PalFX.Time = 8
;PalFX.Color = 128
;PalFX.InvertAll = 1
PalFX.SinAdd = -150,-150,-150,16

;-| 消滅条件 |------------------------------------
[State 7360, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 48; 34
;Trigger2 = MoveContact

;===========================================================================
;-| 暗黒弾・Add |-----------------------------------------------------------
[StateDef 7361]
Type = A
MoveType = A
Physics = N
Anim = 7810
VelSet = 0,0
Ctrl = 0
SprPriority = 9

[State 7361, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7361, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

[State 7361, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 変数セット |----------------------------------
[State 7361, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.35+fvar(2)
IgnoreHitPause = 1

[State 7361, Null]
Type = Null
Trigger1 = fvar(2) > 0.1
Trigger1 = fvar(2) := 0
IgnoreHitPause = 1

[State 7361, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%2 = 0
fvar(2) = 0.02
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7361, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7361, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,5]
Trigger1 = 1
Scale = 0.1+(0.05*Time), 0.1+(0.05*Time)

[State 7361, AngleD]; 等倍
Type = AngleDraw
TriggerAll = Time = [6,29]
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 7361, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 29
Trigger1 = 1
Scale = 0.35-(0.04*Time-1.16), 0.35-(0.04*Time-1.16)

[State 7361, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| 消滅条件 |------------------------------------
[State 7361, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 34
Trigger2 = NumHelper(7360) = 0

;===========================================================================
;-| ケシェスの聖炎・魔法陣 |------------------------------------------------
[StateDef 7390]
Type = A
MoveType = I
Physics = N
Anim = 7121
SprPriority = 4

[State 7390, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7390, BindToRoot]
Type = BindToRoot
Trigger1 = Time < 40
Pos = 30, -45

[State 7390, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| サウンド・エフェクト |------------------------
[State 7390, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s1000, 5

[State 7390 Explod]
Type = Explod
Trigger1 = Time = [42,48]
Anim = 7405
ID = 7405
PosType = P1
Pos = -2, 0
Vel = 3+Random%3, 0
Random = 2, 12
;BindTime = -1
RemoveTime = 12
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 4

[State 7390, Explod]
Type = Explod
TriggerAll = Time = [42,49]
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = 0, 0
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 9
Scale = 0.6,0.6
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

[State 7390, Helper]
Type = Helper
Trigger1 = Time = 5
Trigger2 = Time = 12
Trigger3 = Time = 19
Trigger4 = Time = 25
HelperType = Normal
Name = "SP_Magic02"
StateNo = 7391
ID = 7391
PosType = P1
Pos = 0,0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 7
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7390, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7390, PalFx]
Type = PalFx
Trigger1 = Time = [0,10]
Time = 1
Add = 0, 0, 0
Mul = 128+(2*Time), 128+(2*Time), 128+(2*Time)

[State 7390, PalFx]
Type = PalFx
Trigger1 = Time = 15
Trigger2 = Time = 25
Trigger3 = Time = 35
Time = 3
Add = 128, 128, 128

[State 7390, PalFx]
Type = PalFx
Trigger1 = Time > 38
Time = 1
Add = 0, 0, 0
Mul = 255-(3*Time-38), 255-(3*Time-38), 255-(3*Time-38)

[State 7390, AngleDraw]; 拡大
Type = AngleDraw
Trigger1 = Time = [0,9]
Scale = 0.03-(0.03*Time), 0.01-(0.02*Time)

[State 7390, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [10,35]
Scale = 0.42, 0.35

[State 7390, AngleDraw]; 集束
Type = AngleDraw
Trigger1 = Time = [36,39]
Scale = 0.4-(0.02*Time-0.72), 0.3-(0.02*Time-0.72)

[State 7390, AngleDraw]; 拡大
Type = AngleDraw
Trigger1 = Time > 39
Scale = 0.35+(0.05*Time-1.95), 0.25+(0.04*Time-1.56)

[State 7390, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = -125

;-| 消滅条件 |------------------------------------
[State 7390, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 46
Trigger2 = (Root,StateNo != [3300,3301])

;===========================================================================
;-| 聖炎・魔法陣波紋 |------------------------------------------------------
[StateDef 7391]
Type = A
MoveType = I
Physics = N
Anim = 7173
SprPriority = 5

[State 7391, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7391, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0, 0

[State 7391, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| 位置・角度 |----------------------------------
[State 7391, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7391, PalFx]
Type = PalFx
Trigger1 = Time = [0,3]
Time = 1
Add = 0, 0, 0
Mul = 128+(5*Time), 128+(5*Time), 128+(5*Time)

[State 7391, PalFx]
Type = PalFx
Trigger1 = Time > 5
Time = 1
Add = 128, 128, 128

[State 7391, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = 1
Scale = 0.5, 0.5

[State 7391, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = -125

;-| 消滅条件 |------------------------------------
[State 7391, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo != [3300,3301])

;===========================================================================
;-| 聖炎・中心部 |----------------------------------------------------------
[StateDef 7394]
Type = A
MoveType = I
Physics = N
Anim = 20009
SprPriority = 12

[State 7394, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7394, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 50, -30

[State 7394, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| 変数セット |----------------------------------
[State 7394, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.2+fvar(2)
IgnoreHitPause = 1

[State 7394, Null]
Type = Null
Trigger1 = fvar(2) > 0.1
Trigger1 = fvar(2) := 0
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 7394, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 10
Value = s2000, 3

[State 7394, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 29
Value = s1000, 1

[State 7394, Explod]
Type = Explod
Trigger1 = Time = 5
Trigger2 = Time = 11
Trigger3 = Time = 22
Anim = 8404
ID = 8404
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 12
Scale = 0.3, 0.3
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 1
IgnoreHitPause = 0

[State 7394, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 20020
ID = 20020
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 36
Scale = 0.75,0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 5
IgnoreHitPause = 0

[State 7394, Explod]
Type = Explod
Trigger1 = Time = 10
Anim = 19002
ID = 19002
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 15
Scale = 0.15,0.15
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 5
IgnoreHitPause = 0

[State 7394, Explod]
Type = Explod
Trigger1 = Time = 15
Anim = 19002
ID = 19002
PosType = P1
Pos = 50, 50
BindTime = -1
ReMoveTime = 15
Scale = 0.08,0.08
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 5
IgnoreHitPause = 0

[State 7394, Explod]
Type = Explod
Trigger1 = Time = 15
Anim = 20021
ID = 20021
PosType = P1
Pos = 50, 50
BindTime = -1
ReMoveTime = 18
Scale = 0.3,0.3
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 5
IgnoreHitPause = 0

[State 7394, Explod]
Type = Explod
Trigger1 = Time = 27
Anim = 25030
ID = 25030
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = 9
Scale = 0.75,0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 0

[State 7394, Explod]
Type = Explod
Trigger1 = Time = 15
Anim = 14009
ID = 14009
PosType = P1
Pos = 50, 50
BindTime = -1
ReMoveTime = 15
Scale = 0.6,0.6
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 5
IgnoreHitPause = 0

[State 7394, Helper]; 光珠・外輪
Type = Helper
TriggerAll = NumHelper(7395) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "H_F01"
StateNo = 7395
ID = 7395
PosType = P1
Pos = 0, 0
;BindTime = -1
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal= 1
IgnoreHitPause = 1

[State 7394, Helper]; 聖炎・発火
Type = Helper
TriggerAll = NumHelper(7397) = 0
Trigger1 = Time = 30
HelperType = Normal
Name = "H_F05"
StateNo = 7397
ID = 7397
PosType = P1
Pos = 0, 0
;BindTime = -1
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal= 1
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7394, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7394, AngleDraw]; 拡散
Type = AngleDraw
Trigger1 = Time = [0,24]
Scale = 0.12+(0.01*Time), 0.12+(0.01*Time)

[State 7394, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [25,32]
Scale = 0.4, 0.4

[State 7394, AngleDraw]; 集束
Type = AngleDraw
Trigger1 = Time > 32
Scale = 0.39-(0.045*Time-1.44), 0.39-(0.045*Time-1.44)

;-| ヒット定義 |----------------------------------
[State 7394, Projectile1]
Type = Projectile
Trigger1 = Time = 0
ProjID = 3303
ProjAnim = 3303
ProjScale = 1, 1
ProjRemove = 0
ProjreMoveTime = 30
ProjHits = 1
ProjMissTime = 1
ProjPriority = 99
ProjEdgeBound = 80
ProjStageBound = 80
ProjHeightBound = -240, 60
PosType = P1
OFFSet = -5,-22
PauseTime = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
Attr = A, AP
Damage = 1,0
GetPower = 0, 0
GivePower = 0, 0
HitFlag = MAFLP
GuardFlag = MA
HitSound = s2000, 0
Priority = 7, Hit
OwnPal = 1
;SparkNo = s6450
;SparkXY = -7, -46
Ground.Type = High
Ground.SlideTime = 10
Ground.HitTime  = 20
Ground.Velocity = -4.0,2
Guard.SlideTime = 10
Guard.HitTime = 20
AirGuard.Velocity = -3.0,2
Air.Type = High
Air.Velocity = -4.0,3.0
Air.HitTime = 20
Kill = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 0
P2Facing = 1
PalFX.Time = 70
PalFX.SinAdd = -150,-150,-150,140

;-| 消滅条件 |------------------------------------
[State 7394, DestroySelf]
Type = DestroySelf
Trigger1 = (Root,StateNo != [3300,3301])
Trigger2 = Time > 39
Trigger3 = (Pos Y >= 0) && (Vel Y >= 0)
Trigger4 = MoveContact

;===========================================================================
;-| 聖炎・外輪Add |---------------------------------------------------------
[StateDef 7395]
Type = A
MoveType = A
Physics = N
Anim = 20010
VelSet = 0,0
Ctrl = 0
SprPriority = 10

[State 7395, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7395, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0, 0

[State 7395, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 変数セット |----------------------------------
[State 7395, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.4+fvar(2)
IgnoreHitPause = 1

[State 7395, Null]
Type = Null
Trigger1 = fvar(2) > 0.1
Trigger1 = fvar(2) := 0
IgnoreHitPause = 1

[State 7395, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%2 = 0
fvar(2) = 0.01
IgnoreHitPause = 1

;-| エフェクト・サウンド |------------------------
[State 7395, PlaySnd]
Type = PlaySnd
Trigger1 = MoveHit
Value = s1500, 0

[State 7395, Explod]
Type = Explod
Trigger1 = Time = 10
Anim = 20010
ID = 20010
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 20
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
OwnPal = 1
SprPriority = 11

[State 7395, Explod]
Type = Explod
Trigger1 = Time = 10
Anim = 8811
ID = 8810
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 20
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.35, 0.35
OwnPal = 1
SprPriority = 3

[State 7395, Explod]
Type = Explod
Trigger1 = Time = 12
Trigger2 = Time = 24
Anim = 19001
ID = 19001
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 20
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
OwnPal = 1
SprPriority = 12

[State 7395, Explod]
Type = Explod
Trigger1 = Time = 12
Trigger2 = Time = 24
Anim = 16001
ID = 16001
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 20
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.35, 0.35
OwnPal = 1
SprPriority = 1

[State 7395, Explod]
Type = Explod
Trigger1 = Time = 10
Anim = 14002
ID = 14002
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 18
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
OwnPal = 1
SprPriority = 5

[State 7395, Helper]
Type = Helper
TriggerAll = NumHelper(7396) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "SP_Fb02"
StateNo = 7396
ID = 7396
PosType = P1
Pos = 0,0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 7
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7395, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7395, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,15]
Trigger1 = 1
Scale = 0.01+(0.02*Time), 0.01+(0.02*Time)

[State 7395, AngleD]; 等倍
Type = AngleDraw
TriggerAll = Time = [16,32]
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 7395, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 32
Trigger1 = 1
Scale = 0.35-(0.03*Time-0.96), 0.35-(0.03*Time-0.96)

[State 7395, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| 消滅条件 |------------------------------------
[State 7395, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 39
Trigger2 = NumHelper(7394) = 0

;===========================================================================
;-| 聖炎・外輪Sub |---------------------------------------------------------
[StateDef 7396]
Type = A
MoveType = A
Physics = N
Anim = 8811
VelSet = 0,0
Ctrl = 0
SprPriority = 6

[State 7396, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7396, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

[State 7396, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 7396, SprPriority]
Type = Null;SprPriority
Trigger1 = Time > 32
Value = 13

;-| 変数セット |----------------------------------
[State 7396, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.42+fvar(2)
IgnoreHitPause = 1

[State 7396, Null]
Type = Null
Trigger1 = fvar(2) > 0.1
Trigger1 = fvar(2) := 0
IgnoreHitPause = 1

[State 7396, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%2 = 0
fvar(2) = 0.01
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7396, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7396, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,15]
Trigger1 = 1
Scale = 0.01+(0.02*Time), 0.01+(0.02*Time)

[State 7396, AngleD]; 等倍
Type = AngleDraw
TriggerAll = Time = [16,32]
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 7396, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Time > 32
Trigger1 = 1
Scale = 0.35-(0.03*Time-0.96), 0.35-(0.03*Time-0.96)

[State 7396, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| 消滅条件 |------------------------------------
[State 7396, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 39
Trigger2 = NumHelper(7394) = 0

;===========================================================================
;-| 聖炎・発火 |------------------------------------------------------------
[StateDef 7397]
Type = A
MoveType = A
Physics = N
Anim = 20010
VelSet = 0,0
Ctrl = 0
SprPriority = 10

[State 7397, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7397, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time > 19
Flag = Invisible

[State 7397, BindToRoot]
Type = BindToParent
Trigger1 = Time = [0,1]
Pos = 50-var(5), 50;+var(6)

[State 7397, EnvColor]
Type = EnvColor
Trigger1 = Time = 5
Value = 255,255,255
Time = 2
Under = 1
IgnoreHitPause = 1

[State 7397, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 7397, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0

;-| 変数セット |----------------------------------
[State 7397, Null]; X軸
Type = Null
TriggerAll= Time = 0
Trigger1 = Root,FrontEdgeBodyDist > 59
Trigger1 = var(5) := 0
Trigger2 = Root,FrontEdgeBodyDist = [40,59]
Trigger2 = var(5) := 19
Trigger3 = Root,FrontEdgeBodyDist = [20,39]
Trigger3 = var(5) := 38
Trigger4 = Root,FrontEdgeBodyDist = [-10,19]
Trigger4 = var(5) := 50
IgnoreHitPause = 1

[State 7397, Null]; Y軸
Type = Null
TriggerAll= Time = 0
Trigger1 = Root,Pos Y < -89
Trigger1 = var(6) := 0
Trigger2 = Root,Pos Y = [-89,-69]
Trigger2 = var(6) := 8
Trigger3 = Root,Pos Y = [-69,-49]
Trigger3 = var(6) := 16
Trigger4 = Root,Pos Y > -48
Trigger4 = var(6) := 35
IgnoreHitPause = 1

;-| エフェクト・サウンド |------------------------
[State 7397, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s1500, 0

[State 7397, Explod]
Type = Explod
Trigger1 = Time = 5
Anim = 19000
ID = 19000
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 38
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 12

[State 7397, Explod]
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time = 2
Trigger3 = Time = 4
Trigger4 = Time = 6
Trigger5 = Time = 8
Trigger6 = Time = 10
Anim = 19000
ID = 19000
PosType = P1
Pos = 0, 0
Random = 80,80
BindTime = -1
RemoveTime = 38
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.25, 0.25
OwnPal = 1
SprPriority = 12

[State 7397, Explod]
Type = Explod
Trigger1 = Time = 5
Anim = 16000
ID = 16000
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 38
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
OwnPal = 1
SprPriority = 1

[State 7397, Explod]
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time = 2
Trigger3 = Time = 4
Trigger4 = Time = 6
Trigger5 = Time = 7
Trigger6 = Time = 8
Anim = 16000
ID = 16000
PosType = P1
Pos = 0, 0
Random = 70,70
BindTime = -1
RemoveTime = 38
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
OwnPal = 1
SprPriority = 1

[State 7397, Explod]
Type = Explod
Trigger1 = Time = 5
Anim = 14002
ID = 14002
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 18
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
OwnPal = 1
SprPriority = 1

[State 7397, Explod]; 相手1-1
Type = Explod
Trigger1 = Root,ProjContactTime(3304) = 1
Anim = 19005
ID = 19005
PosType = P2
Pos = 0, -20
BindTime = -1
RemoveTime = 33
Scale = 1.0, 1.0
Trans = Add
OwnPal = 1
SprPriority = 3

[State 7397, Explod]; 相手1-2
Type = Explod
Trigger1 = Root,ProjContactTime(3304) = 1
Anim = 19005
ID = 19005
PosType = P2
Pos = 0, -20
BindTime = -1
RemoveTime = 33
Scale = 1.1, 1.1
Trans = Add
OwnPal = 1
SprPriority = 2

[State 7397, Helper]
Type = Helper
TriggerAll = NumHelper(7398) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "SP_Fb06"
StateNo = 7398
ID = 7398
PosType = P1
Pos = 0,0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7397, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7397, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,15]
Trigger1 = 1
Scale = 0.01+(0.1*Time), 0.01+(0.1*Time)

[State 7397, AngleDraw]; 等倍
Type = AngleDraw
TriggerAll = Time > 15
Trigger1 = 1
Scale = 1.5, 1.5

[State 7397, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| ヒット定義 |----------------------------------
[State 7397, Projectile1]
Type = Projectile
Trigger1 = Time = 0
ProjID = 3304
ProjAnim = 3304
ProjScale = 1, 1
ProjRemove = 0
ProjreMoveTime = 30
ProjHits = 1
ProjMissTime = 1
ProjPriority = 99
ProjEdgeBound = 80
ProjStageBound = 80
ProjHeightBound = -240, 60
PosType = P1
OFFSet = 48,54
PauseTime = 5, 5
SuperMoveTime = 999999
PauseMoveTime = 999999
Attr = A, HP
Damage = Ceil(((Enemy,Const(Data.Defence)*0.01)*Enemy,LifeMax*(IfElse(Root,var(10)=0,0.145,0.16)))),10
GetPower = 0, 0
GivePower = 0, 0
HitFlag = MAFLP
GuardFlag = MA
;HitSound = s20, 2
Priority = 7, Hit
OwnPal = 1
;SparkNo = s6450
;SparkXY = -7, -46
Ground.Type = High
Ground.SlideTime = 10
Ground.HitTime  = 20
Ground.Velocity = -4.0,-8.0
Guard.SlideTime = 10
Guard.HitTime = 20
AirGuard.Velocity = -3.0,0
Air.Type = High
Air.Velocity = -4.0,-8.0
Air.HitTime = 20
Kill = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 0
PalFX.Time = 70
PalFX.SinAdd = -150,-150,-150,140
EnvShake.Ampl = -2
EnvShake.Time = 4
EnvShake.Phase = 20
EnvShake.Freq = 20

;-| 消滅条件 |------------------------------------
[State 7397, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 31; 20

;===========================================================================
;-| 聖炎・発火Sub |---------------------------------------------------------
[StateDef 7398]
Type = A
MoveType = A
Physics = N
Anim = 8811
VelSet = 0,0
Ctrl = 0
SprPriority = 4

[State 7398, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7398, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0, 0

[State 7398, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 7398, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 16000
ID = 16000
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 38
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.7, 0.7
OwnPal = 1
SprPriority = 1

;-| 位置・角度 |----------------------------------
[State 7398, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7398, AngleDraw]; 始動
Type = AngleDraw
TriggerAll = Time = [0,15]
Trigger1 = 1
Scale = 0.01+(0.1*Time), 0.01+(0.1*Time)

[State 7398, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| 消滅条件 |------------------------------------
[State 7398, DestroySelf]
Type = DestroySelf
Trigger1 = Time  > 14
Trigger2 = NumHelper(7397) = 0

;===========================================================================
;-| 汎用打撃・Add |---------------------------------------------------------
[StateDef 7450]
Type = S
MoveType = I
Physics = N
Anim = 7450
VelSet = 0,0
SprPriority = 4
Ctrl = 0

[State 7450, Helper]
Type = Helper
TriggerAll = NumHelper(7451) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "DagekiEf2"
StateNo = 7451
ID = 7451
PosType = P1
Pos = 0,5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 7450, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7450, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7450, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7450, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.8, 1.0

[State 7450, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 1000
Trigger1 = 1
Value = -8

[State 7450, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 1005
Trigger1 = 1
Value = -18

[State 7450, AngleSet]
Type = AngleSet
Trigger1 = Root,StateNo = [2100,2105]
Trigger2 = Root,StateNo = [3600,3605]
Value = 15

[State 7450, BindToRoot]
Type = BindToRoot
Trigger1 = Root,StateNo = [2100,2105]
Trigger2 = Root,StateNo = [3600,3605]
Pos = -20,-69

;-| 消滅条件 |------------------------------------
[State 7450, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;===========================================================================
;-| 汎用打撃・Sub |---------------------------------------------------------
[StateDef 7451]
Type = S
MoveType = I
Physics = N
Anim = 6200
VelSet = 0,0
SprPriority = 3
Ctrl = 0

[State 7451, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7451, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7451, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7451, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.8, 1.0

[State 7451, AngleSet]
Type = AngleSet
Trigger1 = Root,StateNo = 1000
Value = -8

[State 7451, AngleSet]
Type = AngleSet
Trigger1 = Root,StateNo = 1005
Value = -18

[State 7451, AngleSet]; 轟炎
Type = AngleSet
Trigger1 = Root,StateNo = [2100,2105]
Trigger2 = Root,StateNo = [3600,3605]
Value = 15

[State 7451, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

;-| 消滅条件 |------------------------------------
[State 7451, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H
Trigger3 = NumHelper(7450) = 0

;===========================================================================
;-| 汎用裏打撃・Add |-------------------------------------------------------
[StateDef 7452]
Type = S
MoveType = I
Physics = N
Anim = 7450
VelSet = 0,0
SprPriority = 1
Ctrl = 0

[State 7452, Helper]
Type = Helper
TriggerAll = NumHelper(7453) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "RDagekiEf2"
StateNo = 7453
ID = 7453
PosType = P1
Pos = 0,5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 7452, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7452, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

[State 7452, SprPriority]
Type = SprPriority
TriggerAll = Root,StateNo = 2400
Trigger1 = 1
Value = 6

;-| 透明化・角度 |--------------------------------
[State 7452, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7452, AngleDraw]
Type = AngleDraw
TriggerAll = Root,StateNo = 1020
Trigger1 = 1
Scale = 1.0, 1.25

[State 7452, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 1020
Trigger1 = 1
Value = -15

[State 7452, BindToRoot]
Type = BindToRoot
Trigger1 = Root,StateNo = 1020
Pos = -20,-83

[State 7452, AngleDraw]
Type = AngleDraw
TriggerAll = Root,StateNo = 2400
Trigger1 = 1
Scale = 0.5, 1.2

[State 7452, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 2400
Trigger1 = 1
Value = 2

[State 7452, BindToRoot]
Type = BindToRoot
Trigger1 = Root,StateNo = 2400
Pos = 30,-32

;-| 消滅条件 |------------------------------------
[State 7452, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;===========================================================================
;-| 汎用裏打撃・Sub |-------------------------------------------------------
[StateDef 7453]
Type = S
MoveType = I
Physics = N
Anim = 6200
VelSet = 0,0
SprPriority = 0
Ctrl = 0

[State 7453, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7453, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

[State 7453, SprPriority]
Type = SprPriority
TriggerAll = Root,StateNo = 2400
Trigger1 = 1
Value = 5

;-| 透明化・角度 |--------------------------------
[State 7453, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7453, AngleDraw]
Type = AngleDraw
TriggerAll = Root,StateNo = 1020
Trigger1 = 1
Scale = 1.0, 1.25

[State 7453, AngleSet]
Type = AngleSet
Trigger1 = Root,StateNo = 1020
Value = -15

[State 7453, AngleDraw]
Type = AngleDraw
TriggerAll = Root,StateNo = 2400
Trigger1 = 1
Scale = 0.5, 1.2

[State 7453, AngleSet]
Type = AngleSet
Trigger1 = Root,StateNo = 2400
Value = 2

[State 7453, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

;-| 消滅条件 |------------------------------------
[State 7453, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H
Trigger3 = NumHelper(7452) = 0

;===========================================================================
;-| 汎用逆打撃・Add |-------------------------------------------------------
[StateDef 7454]
Type = S
MoveType = I
Physics = N
Anim = 7450
VelSet = 0,0
SprPriority = 4
Ctrl = 0

[State 7454, Helper]
Type = Helper
TriggerAll = NumHelper(7455) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "DagekiEf2"
StateNo = 7455
ID = 7455
PosType = P1
Pos = 0,5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 7454, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7454, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7454, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7454, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.8, 1.25

[State 7454, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 1010
Trigger1 = 1
Value = 175

[State 7454, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = 1010
Trigger1 = 1
Pos = 70,-63

;-| 消滅条件 |------------------------------------
[State 7454, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;===========================================================================
;-| 汎用逆打撃・Sub |-------------------------------------------------------
[StateDef 7455]
Type = S
MoveType = I
Physics = N
Anim = 6200
VelSet = 0,0
SprPriority = 3
Ctrl = 0

[State 7455, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7455, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SAC, AA,AT,AP

;-| 透明化・角度 |--------------------------------
[State 7455, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7455, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.8, 1.25

[State 7455, AngleSet]
Type = AngleSet
TriggerAll = Root,StateNo = 1010
Trigger1 = 1
Value = 175

[State 7455, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

;-| 消滅条件 |------------------------------------
[State 7455, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H
Trigger3 = NumHelper(7454) = 0

;===========================================================================
;-| 緊急回避 |--------------------------------------------------------------
[StateDef 7480]
Type = A
MoveType = I
Physics = N
Anim = 1
VelSet = 0,0
Ctrl = 0
SprPriority = 8

[State 7480, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7480, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 32, -61

[State 7480, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7480, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7480, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.0, 0.8

[State 7480, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 350

;-| 消滅条件 |------------------------------------
[State 7480, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)


;===========================================================================
;-| 超ねこ・爪 |------------------------------------------------------------
[StateDef 7500]
Type = A
MoveType = I
Physics = N
Anim = 7455
VelSet = 0,0
Ctrl = 0
SprPriority = 8

[State 7500, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7500, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 45, -40

[State 7500, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7500, Helper]; 爪・Sub
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "HitEf"
StateNo = 7501
ID = 7501
PosType = P1
Pos = 30, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 7500, Helper]; 一閃
Type = Null;Helper
Trigger1 = Time = 0
;Trigger1 = AnimElem = 6
HelperType = Normal
Name = "HitEf"
StateNo = 7502
ID = 7502
PosType = P1
Pos = 30, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| 位置・角度 |----------------------------------
[State 7500, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7500, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [0,4]
Scale = 1.0, 0.5+(0.05*Time)

[State 7500, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [5,14]
Scale = 1.0, 0.75

[State 7500, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 14
Scale = 1.0, 0.75-(0.1*Time-1.4)

[State 7500, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 345

;-| 消滅条件 |------------------------------------
[State 7500, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)

;===========================================================================
;-| 超ねこ・爪Sub |---------------------------------------------------------
[StateDef 7501]
Type = A
MoveType = I
Physics = N
Anim = 8455
VelSet = 0,0
Ctrl = 0
SprPriority = 7

[State 7500, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7451, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = -4,-1

[State 7500, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------

;-| 位置・角度 |----------------------------------
[State 7500, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7500, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [0,4]
Scale = 1.2, 0.1+(0.1*Time)

[State 7500, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [5,10]
Scale = 1.2, 0.5

[State 7500, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 10
Scale = 1.0-(0.05*Time-0.55), 0.5-(0.07*Time-0.77)

[State 7500, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 345

;-| 消滅条件 |------------------------------------
[State 7501, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 15
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)

;===========================================================================
;-| 超ねこ・一閃 |----------------------------------------------------------
[StateDef 7502]
Type = A
MoveType = I
Physics = N
Anim = 8881
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7502, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7451, BindToRoot]
Type = BindToParent
Trigger1 = 1
Pos = 0,-45

[State 7502, BindToRoot]
Type = Null;indToRoot
Trigger1 = Root,AnimElem = 5
Trigger2 = Root,AnimElem = 6
Pos = 30, -45

[State 7502, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7502, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s510, 5
Volume = -250

;-| 位置・角度 |----------------------------------
[State 7502, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7502, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 5.0, 0.5

[State 7502, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 345

;-| 消滅条件 |------------------------------------
[State 7502, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)

;===========================================================================
;-| ねこぱんち・爪 |--------------------------------------------------------
[StateDef 7505]
Type = A
MoveType = I
Physics = N
Anim = 7454
VelSet = 0,0
Ctrl = 0
SprPriority = 8

[State 7505, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7505, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 32, -61

[State 7505, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7506, Helper]; 爪・Sub
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "ClawEf7506"
StateNo = 7506
ID = 7506
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| 位置・角度 |----------------------------------
[State 7505, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7505, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.0, 0.8

[State 7505, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 350

;-| 消滅条件 |------------------------------------
[State 7505, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)

;===========================================================================
;-| ねこ・爪Sub |-----------------------------------------------------------
[StateDef 7506]
Type = A
MoveType = I
Physics = N
Anim = 7454
VelSet = 0,0
Ctrl = 0
SprPriority = 8

[State 7506, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7506, BindToParent]
Type = BindToParent
Trigger1 = 1
Pos = -4,-1

[State 7506, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7506, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7506, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.0, 0.8

[State 7506, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 350

;-| 消滅条件 |------------------------------------
[State 7506, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)

;===========================================================================
;-| ねこ・爪 二段目 |-------------------------------------------------------
[StateDef 7507]
Type = A
MoveType = I
Physics = N
Anim = 7454
VelSet = 0,0
Ctrl = 0
SprPriority = 8

[State 7507, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7507, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 6, -110

[State 7507, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7507, Helper]; 爪・Sub
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "ClawEf7508"
StateNo = 7508
ID = 7508
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| 位置・角度 |----------------------------------
[State 7507, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7507, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.25, 1.0

[State 7507, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 105

;-| 消滅条件 |------------------------------------
[State 7507, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)

;===========================================================================
;-| ねこ・爪 二段目Sub |----------------------------------------------------
[StateDef 7508]
Type = A
MoveType = I
Physics = N
Anim = 7454
VelSet = 0,0
Ctrl = 0
SprPriority = 8

[State 7508, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7508, BindToParent]
Type = BindToParent
Trigger1 = 1
Pos = 0,0

[State 7508, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7508, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7508, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.25, 1.0

[State 7508, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 105

;-| 消滅条件 |------------------------------------
[State 7508, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)

;===========================================================================
;-| 滅びの暗礁壁・障壁 |----------------------------------------------------
[StateDef 7510]
Type = A
MoveType = A
Physics = N
Anim = 8891
VelSet = 0,0
Ctrl = 0
SprPriority = 8

[State 7510, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7510, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time > 36
Flag = Invisible

[State 7510, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = [3400,3402]
Trigger1 = 1
Pos = 30, 0

[State 7510, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7510, PlaySnd]; 
Type = PlaySnd
Trigger1 = Time = 37
Value = s1200, 0

[State 7510, Explod]; 光珠
Type = Explod
TriggerAll = Time < 40
Trigger1 = Time%2 = 0
Anim = 8400
ID = 7400
PosType = P1
Pos = 0, 0
Random = 40, 10
Vel = 0, -4.0+(-1*Random%4)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 7510, Explod]; 光珠オーラ
Type = Explod
TriggerAll = Time < 21
Trigger1 = Time%2 = 0
Anim = 8420
ID = 8420
PosType = P1
Pos = 0, 0
Random = 40, 10
Vel = 0, -1.0+(-1*Random%5)
;BindTime = -1
RemoveTime = 30
Scale = 0.3, 0.3
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 7510, Explod]; 背景用
Type = Explod
Trigger1 = Time = 0
Anim = 6891
ID = 6891
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 38
Scale = 0.8, 2.25
;Trans = Add1
OwnPal = 1
SprPriority = 3

[State 7510, Explod]; 障壁
Type = Explod
Trigger1 = Time = 12
Trigger2 = Time = 22
Trigger3 = Time = 32
Anim = 8891
ID = 8891
PosType = P1
Pos = 0, 0
;BindTime = -1
RemoveTime = 17
Scale = 0.8, 2.2
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 7510, Explod]; 光柱
Type = Explod
Trigger1 = Time = 35
Anim = 8904
ID = 8904
PosType = P1
Pos = 0, -7
BindTime = -1
RemoveTime = 18
Scale = 1.2, 2.0
Trans = Sub
OwnPal = 1
SprPriority = 12

;-| 位置・角度 |----------------------------------
[State 7510, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7510, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [0,35]
Scale = 0.8, 2.25

[State 7510, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [36,45]
Scale = 0.8-(0.07*Time-2.52), 2.25

[State 7510, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 45
Scale = 0.01, 2.25

;-| エフェクト消去 |------------------------------
[State 7510, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 36
ID = 6891

[State 7510, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 36
ID = 8891

;-| 消滅条件 |------------------------------------
[State 7510, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 54

;===========================================================================
;-| 滅びの暗礁壁・障壁その2 |-----------------------------------------------
;未使用ステート 消してもok
[StateDef 7511]
Type = A
MoveType = I
Physics = N
Anim = 6891
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7511, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7511, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = [3400,3402]
Trigger1 = 1
Pos = 30, 0

[State 7511, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7511, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7511, PalFx]
Type = PalFx
Trigger1 = 1
Time = 1
Add = -128, -128, -128

[State 7511, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [0,35]
Scale = 0.8, 1.5

[State 7511, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [36,45]
Scale = 0.8-(0.07*Time-2.52), 1.5

[State 7511, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 45
Scale = 0.01, 1.5

;-| 消滅条件 |------------------------------------
[State 7511, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 40

;===========================================================================
;-| 滅びの暗礁壁・地面 |----------------------------------------------------
[StateDef 7512]
Type = A
MoveType = I
Physics = N
Anim = 8893
VelSet = 0,0
Ctrl = 0
SprPriority = 10

[State 7512, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7512, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = [3400,3402]
Trigger1 = 1
Pos = 30, 10

[State 7512, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| サウンド・エフェクト |------------------------
[State 7512, Explod]
Type = Explod
Trigger1 = Time = 4
Anim = 8892
ID = 8892
PosType = P1
Pos = 0, -5
BindTime = -1
RemoveTime = -1
Scale = 1.2, 0.75
Trans = Sub
OwnPal = 1
SprPriority = 1

;-| 位置・角度 |----------------------------------
[State 7512, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7512, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [0,5]
Scale = 1.2, 0.5+(0.08*Time)

[State 7512, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [6,45]
Scale = 1.2, 1.0

[State 7512, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [46,52]
Scale = 1.2-(0.1*Time-4.6), 1.0-(0.1*Time-4.6)

[State 7512, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 52
Scale = 0.5, 0.05

;-| エフェクト消去 |------------------------------
[State 7512, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 49
ID = 8892

;-| 消滅条件 |------------------------------------
[State 7512, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 52

;===========================================================================
;-| 暗礁壁・魔法陣 |--------------------------------------------------------
[StateDef 7514]
Type = A
MoveType = I
Physics = N
Anim = 7121
SprPriority = 0

[State 7514, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7514, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 60
Length = 2
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0,128,80
PalContrast = 100,100,100
PalPostBright = 100,100,100

[State 7514, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = [3400,3402]
Trigger1 = 1
Pos = 22, 5

[State 7514, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| サウンド・エフェクト |------------------------
[State 7514, Explod]; 光珠・前
Type = Explod
TriggerAll = Time > 10
TriggerAll = Time < 55
Trigger1 = GameTime%1 = 0
Anim = IfElse(Random<750,7400,8400)
ID = 7400
PosType = P1
Pos = 0, 7
Random = 140, 10
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7514, Explod]; 光珠・奥
Type = Explod
TriggerAll = Time > 10
TriggerAll = Time < 55
Trigger1 = GameTime%1 = 0
Anim = IfElse(Random<750,7400,8400)
ID = 7400
PosType = P1
Pos = 0, -5
Random = 140, 12
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 1

[State 7514, Explod]; 波紋
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time = 25
Anim = 7170
ID = 7170
PosType = P1
Pos = 0, 3
BindTime = -1
RemoveTime = 20
Scale = 1.0, 0.5
OwnPal = 1
SprPriority = 1

;-| 透過 |----------------------------------------
[State 7514, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
;AddAlpha = 196, 256

[State 7514, PalFx]
Type = PalFx
TriggerAll = Time < 52
Trigger1 = Time = 0
Trigger2 = Time%21 = 0
Time = 15
Add = 15, 15, 15
SinAdd = 20,20,20,30

[State 7514, PalFx]
Type = PalFx
Trigger1 = Time > 52
Time = 1
Add = 0, 0, 0
Mul = 128-(5*(Time-52)), 128-(5*(Time-52)), 128-(5*(Time-52))

;-| 位置・角度 |----------------------------------
[State 7514, AngleDraw]; 始動
Type = AngleDraw
Trigger1 = Time = [0,5]
Scale = 0.1+(0.1*Time), 0.1+(0.04*Time)

[State 7514, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [6,51]
Scale = 0.75, 0.35

[State 7514, AngleDraw]; 収縮
Type = AngleDraw
Trigger1 = Time = [52,61]
Scale = 0.75-(0.06*Time-3.12), 0.35-(0.03*Time-1.56)

[State 7514, AngleDraw]; 終了
Type = AngleDraw
Trigger1 = Time > 61
Scale = 0.03, 0.01

;-| 消滅条件 |------------------------------------
[State 7514, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != [3400,3402]
Trigger2 = Time > 62

;===========================================================================
;-| ティルワンの闇界・中心部 |----------------------------------------------
[StateDef 7520]
Type = A
MoveType = I
Physics = N
Anim = 8403
VelSet = 0,0
Ctrl = 0
SprPriority = 12

[State 7520, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7520, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| エフェクト・サウンド |------------------------
[State 7520, Explod]; 始動1-1
Type = Explod
TriggerAll = (Root,StateNo != 3502) && (Root,Time < 121)
Trigger1 = Time = 0
Trigger2 = Root,Time%20 = 0
Anim = 7802
ID = 7802
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 17
Scale = 0.75, 0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
;Trans = Add
OwnPal = 1
SprPriority = 4

[State 7520, Explod]; 始動1-2
Type = Explod
Trigger1 = Time = 0
Anim = 14001
ID = 14001
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = 28
Scale = 0.25, 0.25
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 1

[State 7520, Helper]; 衝撃破1
Type = Helper
Trigger1 = (Root,StateNo = 3500) && (Root,AnimElem = 4,= 3)
Trigger2 = (Root,StateNo = 3501)
Trigger2 = (Root,Time = 0) || (Root,Time%20 = 0)
Trigger3 = (Root,StateNo = 3502) && (Root,Time = 0)
HelperType = Normal
Name = "Tyrone_Bu1"
StateNo = 7522
ID = 7522
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

[State 7520, Helper]; 衝撃破2
Type = Helper
Trigger1 = (Root,StateNo = 3500) && (Root,AnimElem = 4,= 3)
Trigger2 = (Root,StateNo = 3501)
Trigger2 = (Root,Time = 0) || (Root,Time%20 = 0)
Trigger3 = (Root,StateNo = 3502) && (Root,Time = 0)
HelperType = Normal
Name = "Tyrone_B2"
StateNo = 7523
ID = 7523
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

;-| 位置・角度 |----------------------------------
[State 7520, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7520, AngleDraw]; 拡大
Type = AngleDraw
TriggerAll = Root,StateNo = 3500
Trigger1 = Time = [0,10]
Scale = 0.05+(0.02*Time), 0.05-(0.02*Time)

[State 7520, AngleDraw]; 等倍
Type = AngleDraw
TriggerAll = Root,StateNo = 3500
Trigger1 = Time > 10
Scale = 0.25, 0.25

[State 7520, AngleDraw]; 等倍・変化
Type = AngleDraw
TriggerAll = Root,StateNo = 3501
Trigger1 = 1
Scale = 0.25+fvar(5), 0.25+fvar(5)

[State 7520, AngleDraw]; 集束
Type = AngleDraw
TriggerAll = Root,StateNo = 3502
Trigger1 = Root,Time = [0,8]
Scale = 0.3-(0.02*Root,Time), 0.3-(0.02*Root,Time)

[State 7520, AngleDraw]; 終了時・念のため
Type = AngleDraw
TriggerAll = Root,StateNo = 3502
Trigger1 = Root,Time > 8
Scale = 0.01, 0.01

[State 7520, AngleSet]
Type = AngleAdd
Trigger1 = 1
Value = 10

;-| 変数セット |----------------------------------
[State 7520, VS(f5)]
Type = Null
Trigger1 = Time = 0
Trigger1 = fvar(5) := 0
Trigger2 = fvar(5) > 0.15
Trigger2 = fvar(5) := 0
IgnoreHitPause = 1

[State 7520, VS(f5)]
Type = VarAdd
Trigger1 = 1
fvar(5) = 0.01
IgnoreHitPause = 1

;-| エフェクト消去 |------------------------------
[State 7502, ReExplod]
Type = RemoveExplod
Trigger1 = (Root,StateNo != [3500,3502])
Trigger2 = (Root,StateNo = 3502) && (Root,Time = 5)
ID = 7802

;-| 消滅条件 |------------------------------------
[State 7520, DestroySelf]
Type = DestroySelf
Trigger1 = (Root,StateNo != [3500,3502])
Trigger2 = (Root,StateNo = 3502) && (Root,Time = 7)

;===========================================================================
;-| ティルワンの闇界・光珠拡散 |--------------------------------------------
[StateDef 7521]
Type = A
MoveType = I
Physics = N
Anim = 7411
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7521, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7521, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7521, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7521, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.0, 1.0

[State 7521, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 0+Random%320

;-| 消滅条件 |------------------------------------
[State 7521, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = (Root,StateNo != [3500,3502]) && (Time > 0)

;===========================================================================
;-| ティルワンの闇界・衝撃破1 |---------------------------------------------
[StateDef 7522]
Type = A
MoveType = I
Physics = N
Anim = 14010
VelSet = 0,0
Ctrl = 0
SprPriority = 6

[State 7522, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7522, AfterImage]
Type = AfterImage
Trigger1 = Time = 1
Time = -1
Length = 1;8
TimeGap = 1
FrameGap = 1
Trans = Sub
PalColor = 10
;PalInvertall = 0;ネガ反転
PalBright = 0, 256, 128;加算処理-Win番ではR要素が機能しない
PalContrast = 80, 140, 80;乗算処理
PalPostBright = 100, 50, 100;2つ目以降の残像に加算

[State 7522, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7522, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 7522, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.05+(0.3*Time), 0.05+(0.3*Time)

[State 7522, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 0+Random%180

;-| 消滅条件 |------------------------------------
[State 7522, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;===========================================================================
;-| ティルワンの闇界・衝撃破2 |---------------------------------------------
[StateDef 7523]
Type = A
MoveType = I
Physics = N
Anim = 14011
VelSet = 0,0
Ctrl = 0
SprPriority = 7

[State 7523, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7523, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 7523, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7523, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.05+(0.25*Time), 0.05+(0.25*Time)

[State 7523, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 0+Random%180

;-| 消滅条件 |------------------------------------
[State 7523, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;===========================================================================
;-| 闇界・魔法陣 |----------------------------------------------------------
[StateDef 7524]
Type = A
MoveType = I
Physics = N
Anim = 7121
SprPriority = 0

[State 7524, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7524, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = [3500,3502]
Trigger1 = 1
Pos = -8, 0

[State 7524, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| サウンド・エフェクト |------------------------
[State 7524, Explod]; 光珠・前
Type = Explod
TriggerAll = Time > 5
TriggerAll = Time < 125
Trigger1 = GameTime%1 = 0
Anim = IfElse(Random<750,7400,8400)
ID = 7400
PosType = P1
Pos = 0, 7
Random = 140, 10
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7524, Explod]; 光珠・奥
Type = Explod
TriggerAll = Time > 5
TriggerAll = Time < 125
Trigger1 = GameTime%1 = 0
Anim = IfElse(Random<750,7400,8400)
ID = 7400
PosType = P1
Pos = 0, -5
Random = 140, 12
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 1

[State 7524, Explod]; 波紋
Type = Explod
TriggerAll = Time < 120
Trigger1 = Time = 0
Trigger2 = GameTime%22 = 0
Anim = 7170
ID = 7170
PosType = P1
Pos = 0, 3
BindTime = -1
RemoveTime = 20
Scale = 0.8, 0.45
OwnPal = 1
SprPriority = 1

;-| 透過 |----------------------------------------
[State 7524, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
;AddAlpha = 196, 256

[State 7524, PalFx]
Type = PalFx
TriggerAll = Time < 120
Trigger1 = Time = 0
Trigger2 = Time%21 = 0
Time = 15
Add = 15, 15, 15
SinAdd = 20,20,20,30

;-| 位置・角度 |----------------------------------
[State 7524, AngleDraw]; 始動
Type = AngleDraw
Trigger1 = Time = [0,5]
Scale = 0.02+(0.09*Time), 0.01+(0.05*Time)

[State 7524, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time > 5
Scale = 0.6, 0.3


;-| 消滅条件 |------------------------------------
[State 7524, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != [3500,3501]
Trigger2 = Time > 150


;===========================================================================
;-| ティルワンの死磔・地面 |------------------------------------------------
[StateDef 7530]
Type = A
MoveType = I
Physics = N
Anim = 8894;8892
VelSet = 0,0
Ctrl = 0
SprPriority = 6

[State 7530, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7530, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = [3600,3605]
Trigger1 = 1
Pos = 30, 3

[State 7530, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| サウンド・エフェクト |------------------------
[State 7530, PlaySnd]
Type = PlaySnd
Trigger1 = Time = [0,70]
Trigger1 = Time%20 = 0
Trigger2 = Time = [71,130]
Trigger2 = Time%10 = 0
Value = s1200, 1

[State 7530, Explod]; 背景用
Type = Explod
Trigger1 = Time = 6
Anim = 8894
ID = 8892
PosType = P1
Pos = 0, 0
BindTime = -1
RemoveTime = -1
Scale = 0.9, 0.7
Trans = Sub
OwnPal = 1
SprPriority = 1

[State 7530, Explod]; 誘い1
Type = Explod
Trigger1 = Time = 10
Trigger2 = Time = 80
Anim = 8871
ID = 8871
PosType = P1
Pos = 30, 6
BindTime = -1
RemoveTime = 27
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 7530, Explod]; 誘い2
Type = Explod
Trigger1 = Time = 20
Trigger2 = Time = 90
Anim = 8874
ID = 8874
PosType = P1
Pos = -30, -8
BindTime = -1
RemoveTime = 25
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7530, Explod]; 誘い3
Type = Explod
Trigger1 = Time = 30
Trigger2 = Time = 100
Anim = 8872
ID = 8872
PosType = P1
Pos = 28, 8
BindTime = -1
RemoveTime = 25
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = -1

[State 7530, Explod]; 誘い4
Type = Explod
Trigger1 = Time =40
Trigger2 = Time = 100
Anim = 8875
ID = 8875
PosType = P1
Pos = -28, 2
BindTime = -1
RemoveTime = 23
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 1

[State 7530, Explod]; 誘い5
Type = Explod
Trigger1 = Time = 50
Trigger2 = Time = 120
Anim = 8873
ID = 8873
PosType = P1
Pos = -50, 0
BindTime = -1
RemoveTime = 23
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 7530, Explod]; 誘い6
Type = Explod
Trigger1 = Time = 6
Trigger2 = Time = 60
Anim = 8876
ID = 8876
PosType = P1
Pos = 2, 6
BindTime = -1
RemoveTime = 25
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7530, Explod]; 誘い7
Type = Explod
Trigger1 = Time = 55
Trigger2 = Time = 120
Anim = 8877
ID = 8877
PosType = P1
Pos = -55, 6
BindTime = -1
RemoveTime = 21
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7530, Explod]; 誘い8
Type = Explod
Trigger1 = Time = 70
Trigger2 = Time = 110
Anim = 8874
ID = 8874
PosType = P1
Pos = 15, 6
BindTime = -1
RemoveTime = 25;16
Scale = 0.5, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7530, Explod]; 誘い9
Type = Explod
Trigger1 = Time = 85
Trigger2 = Time = 122
Anim = 8876
ID = 8876
PosType = P1
Pos = 5, 0
BindTime = -1
RemoveTime = 25;16
Scale = 2.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7530, Explod]; 誘い10
Type = Explod
Trigger1 = Time = 35
Trigger2 = Time = 105
Anim = 8877
ID = 8877
PosType = P1
Pos = 0, 6
BindTime = -1
RemoveTime = 21;20
Scale = 0.3, 1.0
Trans = Sub
OwnPal = 1
SprPriority = -1

[State 7530, Explod]; 誘い11
Type = Explod
Trigger1 = Time = 8
Trigger2 = Time = 65
Anim = 8878
ID = 8878
PosType = P1
Pos = -35, 6
BindTime = -1
RemoveTime = 19
Scale = 0.8, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 1

[State 7530, Explod]
Type = Explod
TriggerAll = Time < 150
Trigger1 = Time%1 = 0
Anim = 8420
ID = 8420
PosType = P1
Pos = 0, 0
Random = 100, 10
Vel = 0, -1.0+(-1*Random%5)
;BindTime = -1
RemoveTime = 30
Scale = 0.3, 0.3
Trans = Sub
OwnPal = 1
SprPriority = 6

[State 7530, Explod]; 光柱
Type = Explod
Trigger1 = Time = 140
Anim = 8904
ID = 8904
PosType = P1
Pos = 25, -8
BindTime = -1
RemoveTime = 19
Scale = 1.0, 2.0
Trans = Sub
OwnPal = 1
SprPriority = 5

[State 7530, Explod]; 光柱
Type = Explod
Trigger1 = Time = 140
Anim = 7904
ID = 7904
PosType = P1
Pos = 25, -8
BindTime = -1
RemoveTime = 19
Scale = 0.75, 2.0
Trans = Add
OwnPal = 1
SprPriority = 4

;-| 位置・角度 |----------------------------------
[State 7530, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7530, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [0,5]
Scale = 0.1+(0.12*Time), 0.1+(0.12*Time)

[State 7530, AngleDraw]
Type = AngleDraw
Trigger1 = Time = [6,150]
Scale = 1.0, 0.95

[State 7530, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 150
Scale = 1.0-(0.08*Time-12.0), 0.95-(0.08*Time-12.0)

;-| エフェクト消去 |------------------------------
[State 7530, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 150
ID = 8892

;-| 消滅条件 |------------------------------------
[State 7530, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 160

;===========================================================================
;-| 死磔・閃光 |------------------------------------------------------------
[StateDef 7531]
Type = A
MoveType = I
Physics = N
Anim = 8263
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7531, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7531, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 54, -90

[State 7531, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 変数セット |----------------------------------
[State 7531, VS(f5)]
Type = VarSet
Trigger1 = 1
fvar(5) = Root,Time*0.01
IgnoreHitPause = 1

;-| エフェクト・サウンド |------------------------
[State 7531, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s510, 5
Volume = -250

[State 7531, Explod]
Type = Explod
TriggerAll = Time = 0
Trigger1 = 1
Anim = 7251+Random%2
ID = 7251
PosType = P1
Pos = 0, 0
Random = 5, 5
;BindTime = -1
ReMoveTime = 10
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 6
IgnoreHitPause = 0

[State 7531, Explod]
Type = Explod
TriggerAll = Time = 0
Trigger1 = 1
Anim = 8251+Random%2
ID = 8251
PosType = P1
Pos = 0, 0
Random = 5, 5
;BindTime = -1
ReMoveTime = 10
Scale = 0.75, 0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 12
IgnoreHitPause = 0

;-| 位置・角度 |----------------------------------
[State 7531, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7531, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 4.0, 0.3; 2.0*fvar(5), 0.3

[State 7531, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 100+Random%160

;-| 消滅条件 |------------------------------------
[State 7531, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 10
Trigger2 = (Root,StateNo = [5000,5900]) && (Time > 0)
Trigger3 = AnimTime = 0

;===========================================================================
;-| 死磔・ティルワンの誘い |------------------------------------------------
; 未使用ステート・消してok
[StateDef 7532]
Type = A
MoveType = I
Physics = N
Anim = 8403
VelSet = 0,0
Ctrl = 0
SprPriority = 5

[State 7532, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 7532, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 変数セット |----------------------------------
[State 7532, VS(f5)]
Type = VarSet
Trigger1 = 1
fvar(5) = Root,Time*0.01
IgnoreHitPause = 1

;-| エフェクト・サウンド |------------------------
[State 7532, Explod]
Type = Explod
TriggerAll = Time = 0
Trigger1 = 1
Anim = 7403
ID = 7402
PosType = P1
Pos = 0, 0
BindTime = -1
ReMoveTime = -1
Scale = 0.25, 0.25
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 2
IgnoreHitPause = 0

[State 7532, Explod]
Type = Explod
TriggerAll = Time = 0
Trigger1 = 1
Anim = 7400
ID = 7400
PosType = P1
Pos = 0, 0
;BindTime = -1
ReMoveTime = 16
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 4
IgnoreHitPause = 0

;-| 位置・速度 |----------------------------------
[State 7532, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = -3+Random%6
Y = -2

[State 7532, VelSet]
Type = VelSet
TriggerAll = Time > 10
Trigger1 = P2BodyDist X = [-2,2]
Trigger1 = P2BodyDist Y = [-2,2]
X = 0
Y = 0

[State 7532, VelAdd]
Type = VelAdd
TriggerAll = Time > 3
Trigger1 = P2BodyDist X > 0
X = 0.4

[State 7532, VelAddt]
Type = VelAdd
TriggerAll = Time > 3
Trigger1 = P2BodyDist X < 0
X = -0.4

[State 7532, VelAdd]
Type = VelAdd
TriggerAll = Time > 3
Trigger1 = P2BodyDist Y > 0
Y = 0.4

[State 7532, VelAdd]
Type = VelAdd
TriggerAll = Time > 3
Trigger1 = P2BodyDist Y < 0
Y = -0.4

[State 7532, PosAdd]
Type = PosAdd
Trigger1 = P2BodyDist Y > 0
Y = -1

;-| 位置・角度 |----------------------------------
[State 7532, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 7532, AngleD]
Type = AngleDraw
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 7532, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 0.2+fvar(2)
IgnoreHitPause = 1

[State 7532, Null]
Type = Null
Trigger1 = fvar(2) > 0.05
Trigger1 = fvar(2) := 0
IgnoreHitPause = 1

[State 7532, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%3 = 0
fvar(2) = 0.01
IgnoreHitPause = 1

;-| エフェクト消去 |------------------------------
[State 7532, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 39
Trigger2 = P2BodyDist X = [-2,2]
Trigger2 = P2BodyDist Y = [-2,2]
ID = 7402

;-| 消滅条件 |------------------------------------
[State 7532, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 40
Trigger2 = P2BodyDist X = [-2,2]
Trigger2 = P2BodyDist Y = [-2,2]

;===========================================================================
;-| 死磔・魔法陣 |----------------------------------------------------------
[StateDef 7535]
Type = A
MoveType = I
Physics = N
Anim = 7121
SprPriority = 0

[State 7535, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

[State 7535, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 60
Length = 2
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0;ネガ反転
PalBright = 0, 128, 80
PalContrast = 100, 100, 100
PalPostBright = 100, 100, 100

[State 7535, BindToRoot]
Type = BindToRoot
TriggerAll = Root,StateNo = [3600,3605]
Trigger1 = 1
Pos = 29, 2

[State 7535, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;-| サウンド・エフェクト |------------------------
[State 7535, Explod]; 光珠・前
Type = Explod
TriggerAll = Time > 10
TriggerAll = Time < 150
Trigger1 = GameTime%1 = 0
Anim = 7400
ID = 7400
PosType = P1
Pos = 0, 7
Random = 140, 10
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 3

[State 7535, Explod]; 光珠・奥
Type = Explod
TriggerAll = Time > 10
TriggerAll = Time < 55
Trigger1 = GameTime%1 = 0
Anim = 7400
ID = 7400
PosType = P1
Pos = 0, -5
Random = 140, 12
Vel = 0, -1.0+(-1*Random%3)
;BindTime = -1
RemoveTime = 14
Scale = 0.5, 0.5
;Trans = Sub
OwnPal = 1
SprPriority = 1

;-| 透過 |----------------------------------------
[State 7535, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
;AddAlpha = 196, 256

[State 7535, PalFx]
Type = PalFx
TriggerAll = Time < 151
Trigger1 = Time = 0
Trigger2 = Time%21 = 0
Time = 15
Add = 0,0,0
SinAdd = -40,-40,-40,30

[State 7535, PalFx]
Type = PalFx
Trigger1 = Time > 150
Time = 1
Add = 0,0,0
Mul = 128-(11*(Time-151)), 128-(11*(Time-151)), 128-(11*(Time-151))

;-| 位置・角度 |----------------------------------
[State 7535, AngleDraw]; 始動
Type = AngleDraw
Trigger1 = Time = [0,5]
Scale = 0.1+(0.1*Time), 0.1+(0.04*Time)

[State 7535, AngleDraw]; 等倍
Type = AngleDraw
Trigger1 = Time = [6,150]
Scale = 0.75, 0.35

[State 7535, AngleDraw]; 集束
Type = AngleDraw
Trigger1 = Time = [151,156]
Scale = 0.75-(0.02*Time-3.02), 0.35-(0.01*Time-1.56)

[State 7535, AngleDraw]; 拡散
Type = AngleDraw
Trigger1 = Time > 156
Scale = 0.65+(0.05*Time-7.8), 0.25+(0.01*Time-1.56)

;-| 消滅条件 |------------------------------------
[State 7535, DestroySelf]
Type = DestroySelf
Trigger1 = Root,StateNo != [3600,3605]
Trigger2 = Time > 160


;===============================================================================================
; - システムヘルパー -
;===============================================================================================
;
;===========================================================================
;-| ダミー |----------------------------------------------------------------
;
;-| 自身を強制削除するステート |--------------------------------------------
[StateDef 9998]
MoveType = A
Physics = A

[State 9998, SelfState]; 本体が紛れ込んだら
Type = SelfState
TriggerAll = !IsHelper
Trigger1 = 1
Value = 5050
Ctrl = 0
IgnoreHitPause = 1

[State 9998, DestroySelf]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = 1
IgnoreHitPause = 1

;-| 未完成のヘルパー用の穴埋めステート |------------------------------------
[StateDef 9999]
Type = A
Physics = A

[State 9999, NoState]
Type = Null
Trigger1 = 1
IgnoreHitPause = 1

;===========================================================================
;-| 超必・汎用After Image |-------------------------------------------------
[StateDef 14500]
Physics = N

[State 14500, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = -1
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0;ネガ反転
PalBright = 0, 128, 80;加算処理-Win番ではR要素が機能しない
PalContrast = 50, 100, 128;乗算処理
PalPostBright = 100, 100, 10;2つ目以降の残像に加算

[State 14500, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible

[State 14500, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 0, var(6)

[State 14500, ChangeAnim]
Type = ChangeAnim
Trigger1 = 1
Value = Root,Anim
Elem = Root,AnimElemNo(0)

[State 14500, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP
Time = -1

[State 14500, Turn]
Type = Turn
Trigger1 = Facing != Root,Facing

[State 14500, SelfState]
Type = SelfState
Trigger1 = !IsHelper
Value = 0

[State 14500, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveHit >= 1
StateType = S
MoveType = I
Physics = N
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 14500, Null]
Type = Null
Trigger1 = Time = 0
Trigger1 = var(6) := 0
Tirgger2 = Root,StateNo = [500,501]
Trigger2 = var(6) := 2
Tirgger3 = Root,StateNo = [3400,3402]
Trigger3 = var(6) := 0
IgnoreHitPause = 1

;-| 残像サイズ |----------------------------------
[State 14500, AngleD]; サイズ変更
Type = AngleDraw
Trigger1 = 1
Scale = fvar(1),fvar(1)

[State 14500, VS(f1)]
Type = VarSet
Trigger1 = 1
fvar(1) = 1.0+fvar(2)
IgnoreHitPause = 1

[State 14500, Null]
Type = Null
Trigger1 = fvar(2) > 0.05
Trigger1 = fvar(2) := 0
IgnoreHitPause = 1

[State 14500, VAdd(f2)]
Type = VarAdd
Trigger1 = Time%3 = 0
fvar(2) = 0.01
IgnoreHitPause = 1

;-| 消滅条件 |------------------------------------
[State 14500, DestroySelf]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = RoundState != 2
Trigger2 = (Root,StateNo != [500,501])
Trigger2 = (Root,StateNo != [700,701])
Trigger2 = (Root,StateNo != [3000,3002])
Trigger2 = (Root,StateNo != [3300,3301])
Trigger2 = (Root,StateNo != [3400,3402])
Trigger2 = (Root,StateNo != [3500,3502])
Trigger2 = (Root,StateNo != [3600,3605])
;個別条件
Trigger3 = (Root,StateNo = 700) && (Root,Time > 15)
Trigger4 = (Root,StateNo = 3002) && (Root,Time > 4)
Trigger5 = (Root,StateNo = 3301) && (Root,Time > 4)
Trigger6 = (Root,StateNo = 3402) && (Root,Time > 6)
Trigger7 = (Root,StateNo = 3502) && (Root,Time > 6)
Trigger8 = (Root,StateNo = 3605) && (Root,Time > 6)

;===============================================================================================
;===============================================================================================