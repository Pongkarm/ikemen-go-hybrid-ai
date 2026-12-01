;===============================================================================================
;---| 必殺技ステート |--------------------------------------------------------------------------
;===============================================================================================
;
;===============================================================================================
; - 殺戮迅脚 -
;===============================================================================================
[StateDef 2000]
Type = A
MoveType = A
Physics = S
Anim = IfElse(var(17)=0,2000,2010)
VelSet = 0, 0
Ctrl = 0
PowerAdd = 5
Juggle = 65
Facep2 = 0
SprPriority = 2

[State 2000, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 3
Time = 9
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2000, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 6
Value = ,AA

[State 2000, StateTypeSet]
Type = StateTypeSet
TriggerAll = Time = 32
Trigger1 = 1
StateTyp = S
MoveType = I
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 2000, Null]
Type = Null
TriggerAll = (NumEnemy) && (Time = 0)
Trigger1 = Enemy(0),MoveType != H
Trigger1 = var(7) := 0
Trigger2 = Enemy(0),MoveType = H
Trigger2 = var(7) := 1
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
X = 5.0
Y = -14.0

[State 2000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 3.0
Y = -5.0

[State 2000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 5
X = 2.5
Y = -2.5

[State 2000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 6
X = 1.5
Y = -1.0

[State 2000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 7
X = 1.0
Y = 0

[State 2000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 8
X = 1.0
Y = 2.0

[State 2000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 9
X = 0.5
Y = 5.0

[State 2000, VelSet]
Type = VelSet
Trigger1 = Time > 32
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 2000, PosSet]
Type = PosSet
Trigger1 = Time > 32
Trigger1 = Pos Y >= 0
Y = 0

;-| サウンド・エフェクト |------------------------
[State 2000, PlaySnd]
Type = Null;PlaySnd
Trigger1 = AnimElem = 2
Value = s56, 1

[State 2000, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 9

[State 2000, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s510, 5

[State 2000, Explod]; 土煙1
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6102
ID = 6000
PosType = P1
Pos = -2, 0
;BindTime = -1
RemoveTime = 15
Scale = 0.75, 0.75
;Facing = -1
OwnPal = 1
SprPriority = 3

[State 2000, Explod]; 土煙2
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6102
ID = 6000
PosType = P1
Pos = -9, 0
;BindTime = -1
RemoveTime = 15
Scale = 0.5, 0.5
;Facing = -1
OwnPal = 1
SprPriority = 3

[State 2000, Explod]; AEF1-1
Type = Explod
Trigger1 = AnimElem = 3,= 2
Anim = 7502
ID = 6000
PosType = P1
Pos = 5, -38
BindTime = -1
RemoveTime = 23
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
Scale = 0.9, 1.1
;Facing = -1
OwnPal = 1
SprPriority = 3

[State 2000, Explod]; AEF1-2
Type = Explod
Trigger1 = AnimElem = 3,= 2
Anim = 6502
ID = 6000
PosType = P1
Pos = 5, -37
BindTime = -1
RemoveTime = 23
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
Scale = 0.9, 1.1
;Facing = -1
OwnPal = 1
SprPriority = 0

[State 2000, Explod]; AEF1-3
Type = Explod
Trigger1 = AnimElem = 3,= 2
Anim = 6502
ID = 6000
PosType = P1
Pos = 5, -39
BindTime = -1
RemoveTime = 23
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
Scale = 0.9, 1.1
;Facing = -1
OwnPal = 1
SprPriority = 0

[State 2000, Helper]; ヒットエフェクト
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7262
PosType = P2
Pos = -3,-75
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2000, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3,= 2
ID = 2000
Attr = S, NA
Damage = Ceil(((Enemy,Const(Data.Defence)*0.01)*Enemy,LifeMax*(IfElse(var(7)=0,0.06,0.1)))),10
;Damage = Ceil(((Enemy,Const(Data.Defence)*0.01)*Enemy,LifeMax*0.06)),10
;Damage = Ceil(fvar(2)*70), 0
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 5, Hit
PauseTime = 5,5
GetPower = Ceil(fvar(10)*70), Ceil(fvar(10)*35)
GivePower = 20, 5
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 9;s510, 0
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 15
Guard.SlideTime = 12
Ground.HitTime = 15
Guard.HitTime = 12
Air.HitTime = 18
Guard.CtrlTime = 18
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -7.2,-6.5
Guard.Velocity = -5
Air.Velocity = -7.2, -6.8
AirGuard.Velocity = -5.0, -2.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Kill = 1
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50

;-| ステート変更 |--------------------------------
[State 2000, ChangeState]
Type = ChangeState
Trigger1 = Time > 22
Trigger1 = (Pos Y >= 0) && (Vel Y >= 0)
Value = 2001
Ctrl = 0

;===========================================================================
;-| 迅脚・着地 |------------------------------------------------------------
[StateDef 2001]
Type = A
MoveType = I
Physics = S
Anim = 2001
VelSet = 0, 0
Ctrl = 0
Juggle = 0
SprPriority = 2

;-| 位置・速度 |----------------------------------
[State 2001, VelSet]
Type = VelSet
Trigger1 = 1
X = 0
Y = 0

[State 2001, PosSet]
Type = PosSet
Trigger1 = 1
Y = 0

;-| サウンド・エフェクト |------------------------
[State 2001, MakeDust]
Type = MakeDust
Trigger1 = Time = 0
Trigger2 = Time = 1
Pos = -2+Random%5, 0
Spacing = 1

;-| ステート変更 |--------------------------------
[State 2001, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - 殺戮連脚 -
;===============================================================================================
[StateDef 2050]
Type = A
MoveType = A
Physics = S
Anim = IfElse(var(17)=0,2005,2015)
VelSet = 0, 0
Ctrl = 0
PowerAdd = 5
Juggle = 65;50
Facep2 = 0
SprPriority = 2

[State 2050, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 4,= 1
Time = 9
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0;ネガ反転
PalBright = 0, 128, 80;加算処理-Win番ではR要素が機能しない
PalContrast = 50, 100, 128;乗算処理
PalPostBright = 100, 100, 10;2つ目以降の残像に加算

[State 2050, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 6
Value = ,AA

[State 2050, StateTypeSet]
Type = StateTypeSet
TriggerAll = Time = 30
Trigger1 = 1
StateTyp = S
MoveType = I
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 2050, Null]
Type = Null
Trigger1 = AnimElem = 1
Trigger1 = var(7) := 0
Trigger1 = var(8) := 0
Trigger2 = AnimElem = 5
Trigger2 = var(7) := 7
Trigger2 = var(8) := 1
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2050, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
X = 1.4
Y = -6.0

[State 2050, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0.7
Y = -4.5

[State 2050, VelSet]
Type = VelSet
Trigger1 = AnimElem = 5
X = 0.4
Y = -3.0

[State 2050, VelSet]
Type = VelSet
Trigger1 = AnimElem = 6
X = 0.2
Y = -1.5

[State 2050, VelSet]
Type = VelSet
Trigger1 = AnimElem = 7
X = 0
Y = 0

[State 2050, VelSet]
Type = VelSet
Trigger1 = AnimElem = 8
X = 0
Y = 2.0

[State 2050, VelSet]
Type = VelSet
Trigger1 = AnimElem = 9
X = 0
Y = 5.0

[State 2050, VelSet]
Type = VelSet
Trigger1 = Time > 30
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 2050, PosSet]
Type = PosSet
Trigger1 = Time > 30
Trigger1 = Pos Y >= 0
Y = 0

;-| サウンド・エフェクト |------------------------
[State 2050, PlaySnd]
Type = Null;PlaySnd
Trigger1 = AnimElem = 1
Value = s56, 1

[State 2050, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 8

[State 2050, Explod]; 土煙1
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6102
ID = 6000
PosType = P1
Pos = -7, 0
;BindTime = -1
RemoveTime = 15
Scale = 0.5, 0.75
;Facing = -1
OwnPal = 1
SprPriority = 3

[State 2050, Explod]; 土煙2
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6102
ID = 6000
PosType = P1
Pos = -10, 0
;BindTime = -1
RemoveTime = 15
Scale = 0.3, 0.5
;Facing = -1
OwnPal = 1
SprPriority = 3

[State 2050, Explod]; AEF1-1
Type = Explod
Trigger1 = AnimElem = 3,= 2
Anim = 7502
ID = 6000
PosType = P1
Pos = 5, -38
BindTime = -1
RemoveTime = 23
Scale = 0.9, 1.1
;Facing = -1
OwnPal = 1
SprPriority = 3

[State 2050, Explod]; AEF1-2
Type = Explod
Trigger1 = AnimElem = 3,= 2
Anim = 6502
ID = 6000
PosType = P1
Pos = 5, -37
BindTime = -1
RemoveTime = 23
Scale = 0.9, 1.1
;Facing = -1
OwnPal = 1
SprPriority = 0

[State 2050, Explod]; AEF1-3
Type = Explod
Trigger1 = AnimElem = 3,= 2
Anim = 6502
ID = 6000
PosType = P1
Pos = 5, -39
BindTime = -1
RemoveTime = 23
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
Scale = 0.9, 1.1
;Facing = -1
OwnPal = 1
SprPriority = 0

[State 2050, Helper]; ヒットエフェクト
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7262
PosType = P2
Pos = 0,-65
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2050, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3,= 2
Trigger2 = AnimElem = 5
ID = 2050
Attr = S, NA
Damage = Ceil(fvar(2)*30), 0
GuardFlag = MA
HitFlag = MAF
AnimType = Medium
AffectTeam = E
Priority = 5, Hit
PauseTime = var(7), 7
GetPower = Ceil(fvar(10)*50), Ceil(fvar(10)*30)
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s510, 0
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 15
Guard.SlideTime = 15
Ground.HitTime = 15
Guard.HitTime = 18
Air.HitTime = 18
Guard.CtrlTime = 18
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = 1.4,-6.5
Guard.Velocity = -6
Air.Velocity = 1.4, -6.5
AirGuard.Velocity = -5.0, -2.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0 
Kill = var(8)

;-| ステート変更 |--------------------------------
[State 2050, ChangeState]; 成功
Type = ChangeState
Trigger1 = (MoveHit) && (AnimElem = 7)
;Trigger1 = AnimElem = 7
Value = 2051
Ctrl = 0

[State 2050, ChangeState]; 失敗
Type = ChangeState
Trigger1 = MoveHit = 0
Trigger1 = Time > 20
Trigger1 = (Pos Y >= 0) && (Vel Y >= 0)
Value = 2001
Ctrl = 0

;===========================================================================
;-| 連脚・二段目 |----------------------------------------------------------
[StateDef 2051]
Type = A
MoveType = A
Physics = S
Anim = IfElse(var(17)=0,2006,2016)
VelSet = 0, 0
Ctrl = 0
PowerAdd = 20
Juggle = 0
Facep2 = 0
SprPriority = 2

[State 2051, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoJuggleCheck
IgnoreHitPause = 1

[State 2051, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 4
Time = 10
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0;ネガ反転
PalBright = 0, 128, 80;加算処理-Win番ではR要素が機能しない
PalContrast = 50, 100, 128;乗算処理
PalPostBright = 100, 100, 10;2つ目以降の残像に加算

[State 2051, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP
Time = 1

[State 2051, StateTypeSet]
Type = StateTypeSet
TriggerAll = Time = 30
Trigger1 = 1
StateTyp = S
MoveType = I
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 2051, Null]
Type = Null
Trigger1 = AnimElem = 1
Trigger1 = var(7) := 0
Trigger1 = var(8) := 0
Trigger2 = AnimElem = 5
Trigger2 = var(7) := 7
Trigger2 = var(8) := 1
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2051, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
X = 0.8
Y = -5.0

[State 2051, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0.4
Y = -3.5

[State 2051, VelSet]
Type = VelSet
Trigger1 = AnimElem = 5
X = 0.2
Y = -2.0

[State 2051, VelSet]
Type = VelSet
Trigger1 = AnimElem = 6
X = 0
Y = -0.5

[State 2051, VelSet]
Type = VelSet
Trigger1 = AnimElem = 7
Trigger2 = Time > 30
Trigger2 = Pos Y >= 0
X = 0
Y = 0

[State 2051, VelSet]
Type = VelSet
Trigger1 = AnimElem = 8
X = 0
Y = 2.0

[State 2051, VelSet]
Type = VelSet
Trigger1 = AnimElem = 9
X = 0
Y = 5.0

[State 2051, PosSet]
Type = PosSet
Trigger1 = Time > 30
Trigger1 = Pos Y >= 0
Y = 0

;-| サウンド・エフェクト |------------------------
[State 2051, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s56, 1

[State 2051, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 7

[State 2051, Explod]; AEF1-1
Type = Explod
Trigger1 = AnimElem = 2,= 2
Anim = 7504
ID = 6000
PosType = P1
Pos = 25, -18
BindTime = -1
RemoveTime = 14
Scale = 0.5, 1.2
;Facing = -1
OwnPal = 1
SprPriority = 3

[State 2051, Explod]; AEF1-2
Type = Explod
Trigger1 = AnimElem = 2,= 2
Anim = 6504
ID = 6000
PosType = P1
Pos = 25, -18
BindTime = -1
RemoveTime = 13
Scale = 1.0, 1.2
;Facing = -1
OwnPal = 1
SprPriority = 0

[State 2051, Explod]; AEF1-3
Type = Explod
Trigger1 = AnimElem = 2,= 2
Anim = 6505
ID = 6000
PosType = P1
Pos = 25, -18
BindTime = -1
RemoveTime = 10
Scale = 0.8, 1.0
;Facing = -1
OwnPal = 1
SprPriority = 0

[State 2051, Explod]; 軌道
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6501
ID = 6000
PosType = P1
Pos = 0, -22
BindTime = -1
RemoveTime = 14
Scale = 0.5, 1.0
;Facing = -1
OwnPal = 1
SprPriority = -1

[State 2051, Helper]; ヒットエフェクト
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7262
PosType = P2
Pos = 0,-65
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2051, HitDef]
Type = HitDef
Trigger1 = AnimElem = 4;3
;Trigger2 = AnimElem = 5
ID = 1000
Attr = S, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = MA
HitFlag = MAF
AnimType = UP
AffectTeam = E
Priority = 2, Hit
PauseTime = var(7), 7
GetPower = Ceil(fvar(10)*40), Ceil(fvar(10)*20)
GivePower = 10,5
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s510, 0
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 8
Guard.SlideTime = 8
Ground.HitTime = 15
Guard.HitTime = 18
Air.HitTime = 18
Guard.CtrlTime = 18
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -0.3,-7.0;-(var(8)*3)
Guard.Velocity = -2;-5
Air.Velocity = -0.5, -7.0;-(var(8)*3)
;AirGuard.Velocity = -1.9, -0.8
Fall = 1
Air.Fall = 1
Fall.Recover = 0
;Fall.RecoverTime = 40
Kill = 1

;-| エフェクト消去 |------------------------------
[State 2051, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 2
ID = 6000

;-| ステート変更 |--------------------------------
[State 2051, ChangeState]; 着地
Type = ChangeState
Trigger1 = Time > 20
Trigger1 = (Pos Y >= 0) && (Vel Y >= 0)
Value = 2001
Ctrl = 0

;===============================================================================================
; - メルカーナの轟炎 -
;===============================================================================================
[StateDef 2100]
Type = S
MoveType = A
Physics = N
Anim  = 2100+IfElse(var(1)=0,0,5)
VelSet = 0, 0
PowerAdd = 10
Juggle = 128-IfElse(var(1)=0,0,128)
Ctrl = 0
SprPriority = 2

[State 2100, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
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

[State 2100, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = UnGuardAble
IgnoreHitPause = 1

[State 2100, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 3
Value = ,AA,AP
Time = 1

[State 2100, Width];押し戻し
Type = Width
Trigger1 = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 2101, Width]
Type = Width
TriggerAll = NumTarget > 0
Trigger1 = Time > 0
Edge = 40,0
Persistent = 0

[State 2100, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 2
X = 1

[State 2100, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3,= 3
X = 0

;-| サウンド・エフェクト |------------------------
[State 2100, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 6

[State 2100, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 3
Pos = 20,-2
Spacing = 1

[State 2100, Explod]; 土煙
Type = Explod
Trigger1 = Time = 0
Anim = 6100
ID = 6100
PosType = P1
Pos = 10, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.75, 0.5
OwnPal = 1
SprPriority = 3
Persistent = 0

[State 2100, Helper]
Type = Helper
TriggerAll = NumHelper(7450) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "DagekiEf"
StateNo = 7450
ID = 7450
PosType = P1
Pos = -20,-65
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 2100, Helper]; ヒットエフェクト
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7263
ID = 7263
PosType = P1
Pos = 48,-85
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2100, HitDef通常]
Type = HitDef
TriggerAll = var(1) = 0
Trigger1 = AnimElem = 2
Attr = S, ST
Damage = Ceil(fvar(2)*10), 5
HitFlag = MA;F
;GuardFlag = MA
AnimType = Hard;Medium
Priority = 6, Hit
PauseTime = 4, 4
GetPower = Ceil(fvar(10)*60), Ceil(fvar(10)*30)
GivePower = 10, 5
SparkNo = s19005
Guard.SparkNo = s7146
SparkXY = -20, -70
HitSound = s10,8
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 8
Guard.SlideTime = 8
Ground.HitTime = 18
Guard.HitTime = 21
Air.HitTime = 18
Guard.CtrlTime = 18
AirGuard.CtrlTime = 22
;Guard.Dist = 80
Ground.Velocity = -4, 0
Guard.Velocity = -5
Air.Velocity = -2.2, -3
;AirGuard.Velocity = -1.9, -0.8
NumHits = 0
;P1StateNo = 2105
;P2StateNo = 2110
P2Facing = 1
Kill = 0
Fall = 0
Air.Fall = 0
Fall.Recover = 0
;Fall.RecoverTime = 20

[State 2100, HitDef魔神化]
Type = HitDef
TriggerAll = var(1) != 0
Trigger1 = AnimElem = 2
Attr = S, ST
Damage = Ceil(fvar(2)*10), 5
HitFlag = MAF
;GuardFlag = MA
AnimType = Hard;Medium
Priority = 7, Hit
PauseTime = 4, 4
GetPower = Ceil(fvar(10)*60), Ceil(fvar(10)*30)
GivePower = 5, 0
SparkNo = s19005
Guard.SparkNo = s7146
SparkXY = -20, -70
HitSound = s10,8
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 8
Guard.SlideTime = 8
Ground.HitTime = 18
Guard.HitTime = 21
Air.HitTime = 18
Guard.CtrlTime = 18
AirGuard.CtrlTime = 22
;Guard.Dist = 80
Ground.Velocity = -4, 0
Guard.Velocity = -5
Air.Velocity = -2.2, -3
;AirGuard.Velocity = -1.9, -0.8
NumHits = 0
;P1StateNo = 2105
;P2StateNo = 2110
P2Facing = 1
Kill = 0
Fall = 0
Air.Fall = 0
Fall.Recover = 0
;Fall.RecoverTime = 20

;-| ターゲット |----------------------------------
[State 2100, TargetBind]; 相手の位置指定
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = (Time > 0) && (MoveHit = 1)
Pos = 48, -100
Time = 1

[State 2100, TargetState]; 相手ステート変更
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = (Time > 1) && (MoveHit = 1)
Value = 2110

;-| ステート変更 |--------------------------------
[State 2100, ChangeState成功]
Type = ChangeState
TriggerAll = (NumTarget > 0)
Trigger1 = (Time > 1) && (MoveHit = 1)
Value = 2101
Persistent = 0
Ctrl = 0

[State 2100, ChangeState終了]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 2105
Ctrl = 0

;===========================================================================
;-| 轟炎・成功 |------------------------------------------------------------
[StateDef 2101]
Type = S
MoveType = A
Physics = S
Anim = 2101
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 2101, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 50
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2101, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 2101, EnvColor]
Type = EnvColor
Trigger1 = Time = 13
Value = 255,255,255
Time = 2
Under = 1
IgnoreHitPause = 1

[State 2101, EnvShake]
Type = EnvShake
Trigger1 = Time = 12
Trigger2 = Time = 15
Time = 5
Ampl = -5
Freq = 50
Phase = 50

[State 2101, HitAdd]
Type = HitAdd
Trigger1 = Time = 10
Value = 1

;-| サウンド・エフェクト |------------------------
[State 2101, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 2
Value = s1200, 0

[State 2101, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 10
Value = s2000, 1

[State 2101, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 19005
ID = 19005
PosType = P1
Pos = 58, -85
BindTime = -1
RemoveTime = 11
Scale = 1.0, 1.0
Trans = Add
OwnPal = 1
SprPriority = 5

[State 2101, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 19005
ID = 19005
PosType = P1
Pos = 58, -85
;BindTime = -1
RemoveTime = 11
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 2101, Explod]; 
Type = Explod
Trigger1 = Time = 10
Anim = 19000
ID = 19000
PosType = P1
Pos = 58, -85
;BindTime = -1
RemoveTime = 38
Scale = 0.6, 0.75
Trans = Add
OwnPal = 1
SprPriority = 10

[State 2101, Explod]; 
Type = Explod
Trigger1 = Time = 10
Anim = 19000
ID = 19000
PosType = P1
Pos = 58, -85
;BindTime = -1
RemoveTime = 38
Scale = 0.6, 0.75
Trans = Sub
OwnPal = 1
SprPriority = 1

[State 2101, Explod]; 
Type = Explod
Trigger1 = Time = 20
Anim = 19000
ID = 19000
PosType = P1
Pos = 53, -90
;BindTime = -1
RemoveTime = 38
Scale = 0.3, 0.3
Trans = Add
OwnPal = 1
SprPriority = 3

[State 2101, Explod]; 
Type = Explod
Trigger1 = Time = 25
Anim = 16000
ID = 16000
PosType = P1
Pos = 53, -90
;BindTime = -1
RemoveTime = 29
Scale = 0.35, 0.45
Trans = Sub
OwnPal = 1
SprPriority = 2

[State 2101, Explod]; 相手1-1
Type = Explod
Trigger1 = Time = 20
Anim = 19005
ID = 19005
PosType = P2
Pos = 0, 0
BindTime = -1
RemoveTime = 33
Scale = 1.0, 1.0
Trans = Add
OwnPal = 1
SprPriority = 3

[State 2101, Explod]; 相手1-2
Type = Explod
Trigger1 = Time = 20
Anim = 19005
ID = 19005
PosType = P2
Pos = 0, 0
BindTime = -1
RemoveTime = 33
Scale = 1.1, 1.1
Trans = Add
OwnPal = 1
SprPriority = 2

;-| ターゲット |----------------------------------
[State 2101, TargetBind]
Type = TargetBind
TriggerAll = NumTarget > 0
Trigger1 = Time < 20
Pos = 48, -100
Time = 1

[State 2101, TargetState]
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = Time = 20
Value = 2111

[State 2101, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = Time = 20
Value = -60-IfElse(var(10)=0,0,10)
Kill = 1

;-| ステート変更 |--------------------------------
[State 2101, ChangeState]
Type = ChangeState
Trigger1 = Time > 49
Value = 2105
Ctrl = 0

;===========================================================================
;-| 轟炎・終了 |------------------------------------------------------------
[StateDef 2105]
Type = S
MoveType = I
Physics = S
Anim = 2102
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 2105, NotHitBy]
Type = NotHitBy
TriggerAll = PrevStateNo = 2101
Trigger1 = Time < 14
Value = SCA,AA,AT,AP

;-| 位置・速度 |----------------------------------
[State 2105, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo = 2100
Trigger1 = AnimElem = 2
X = -2

[State 2105, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo = 2100
Trigger1 = AnimElem = 3
X = -3

[State 2105, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo = 2100
Trigger1 = AnimElem = 4
X = -4

;-| ステート変更 |--------------------------------
[State 2105, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 轟炎・相手ステート1 |---------------------------------------------------
[StateDef 2110]
Type = A
MoveType = H
Physics = N
VelSet = 0, 0
Ctrl = 0
SprPriority = 0

[State 2110, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 2110

[State 2110, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1

[State 3100, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0; 相手をすり抜ける

[State 2110, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 2110, PalFX]
Type = PalFX
Trigger1 = Time = 0
Time = 9
Add = 10,10,10
SinAdd = 150,150,150,18

[State 2110, PalFX]
Type = PalFX
Trigger1 = Time = 11
Time = 20
Add = 10,10,10
SinAdd = 200,-128,-128,40

[State 2110, Turn] 
Type = Turn 
TriggerAll = P2BodyDist X < 0
Trigger1 = Time = 0
Value = 1

;-| ステート変更 |--------------------------------
[State 2110, SelfState]; 保険
Type = SelfState
Trigger1 = Time > 100
Value = 5030

;===========================================================================
;-| 轟炎・相手ステート2 |---------------------------------------------------
[StateDef 2111]
Type = A
MoveType = H
Physics = N
VelSet = -3.0, -4.0
Ctrl = 0
SprPriority = 0

[State 2111, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 2111

[State 2111, ScreenBound]
Type = ScreenBound
Trigger1 = Time < 40
Value = 1

[State 2111, VelAdd]
Type = VelAdd
Trigger1 = Time > 2
Y = 0.5

[State 2111, PlayerPush]
Type = PlayerPush
Trigger1 = 1;Time <= 25 
Value = 0; 相手をすり抜ける

[State 2111, PalFX]
Type = PalFX
Trigger1 = Time = 0
Time = 40
Add = 0,0,0
SinAdd = -100,-200,-200,80

;-| ステート変更 |--------------------------------
[State 2111, SelfState]
Type = SelfState
TriggerAll = !IsHelper
Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
Trigger2 = (Alive = 1) && (Time >= 150); 保険
Value = 5100

;===============================================================================================
; - ねこぱんち -
;===============================================================================================
[Statedef 2200]
Type = S
MoveType = A
Physics = S
Anim = 2200
VelSet = 0, 0
Ctrl = 0
PowerAdd = 5
Juggle = 25
Facep2 = 1
SprPriority = 2

[State 2200, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 3
Time = 4
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2200, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 2200, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 4
Value = ,AA,AP

;-| 位置・速度 |----------------------------------
[State 2200, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 20,0

[State 2200, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
X = 10.0

[State 2200, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0
Y = 0

[State 2200, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 3
X = 30

[State 2200, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 5
X = 2

[State 2200, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 6
X = -3

[State 2200, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 7
X = -25

[State 2200, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 8
X = -5


;-| サウンド・エフェクト |------------------------
[State 2200, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 6

[State 2200, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 8
Pos = 0,-2
Spacing = 1

[State 2200, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6100
ID = 6100
PosType = P1
Pos = 10, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.75, 0.5
OwnPal = 1

[State 2200, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 7456
ID = 7456
PosType = P1
Pos = 35, -65
Vel = 0.25, -0.25
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.65, 0.65
OwnPal = 1
SprPriority = 16

[State 2200, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 8456
ID = 8456
PosType = P1
Pos = 35, -65
Vel = 0.25, -0.25
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.7, 0.7
OwnPal = 1
SprPriority = 15

[State 2200, Helper]
Type = Helper
Trigger1 = AnimElem = 3
HelperType = Normal
Name = "ClawEf2200"
StateNo = 7505
ID = 7505
PosType = P1
Pos = 30, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 2200, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 35, -65
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2200, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3
ID = 2200
Attr = S, SA
Damage = Ceil(fvar(2)*40), 10
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 4, Hit
PauseTime = 8,10
GetPower = Ceil(fvar(10)*30), Ceil(fvar(10)*10)
GivePower = 10, 5
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 8
GuardSound = s10, 1
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 20
Guard.SlideTime = 20
Ground.HitTime = 25
Guard.HitTime = 25
Air.HitTime = 25
Guard.CtrlTime = 25
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -6.0, 0
Guard.Velocity = -8.0
Air.Velocity = -9.0, 0
AirGuard.Velocity = -9, -4
;Fall = 1
;Air.Fall = 1
;Fall.Recover = 0
Kill = 1
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50
NoChainID = 2200,2205

;-| ステート変更 |--------------------------------
[State 2200, ChangeState]
Type = ChangeState
Trigger1 = MoveHit = 2
Value = 2205
Ctrl = 0

[State 2200, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| ねこ・二段目 |----------------------------------------------------------
[Statedef 2205]
Type = S
MoveType = A
Physics = S
Anim = 2205
VelSet = 0, 0
Ctrl = 0
PowerAdd = 10
Juggle = 0
;Facep2 = 1
SprPriority = 2

[State 2205, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 15
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10
[State 2205, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 2205, Null]
Type = Null
Trigger1 = Time = 0
Trigger1 = var(7) := 0
Trigger2 = Time > 0
Trigger2 = MoveHit
Trigger2 = var(7) := 1
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2205, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 20,0

[State 2205, VelSet]
Type = VelSet
Trigger1 = AnimElem = 1
X = 10.0

[State 2205, VelSet]
Type = VelSet
Trigger1 = AnimElem = 2
X = 0
Y = 0

;-| サウンド・エフェクト |------------------------
[State 2205, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 6

[State 2205, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 7456
ID = 7456
PosType = P1
Pos = 35, -80
Vel = 0.5, -0.5
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.7, 0.7
OwnPal = 1
SprPriority = 16

[State 2205, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 8456
ID = 8456
PosType = P1
Pos = 35, -80
Vel = 0.5, -0.5
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 15

[State 2205, Helper]
Type = Helper
Trigger1 = AnimElem = 3
HelperType = Normal
Name = "ClawEf2205"
StateNo = 7507
ID = 7507
PosType = P1
Pos = 30, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 2205, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 35, -80
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2205, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3
ID = 2205
Attr = S, SA
Damage = Ceil(fvar(2)*40), 10
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 4, Hit
PauseTime = 6,6
GetPower = Ceil(fvar(10)*50), Ceil(fvar(10)*25)
GivePower = 20, 10
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 8
GuardSound = s10, 2
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 20
Guard.SlideTime = 20
Ground.HitTime = 25
Guard.HitTime = 25
Air.HitTime = 10
Guard.CtrlTime = 25
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = 0.3, -7
Guard.Velocity = -3
Air.Velocity = 0.3, -7
AirGuard.Velocity = 0.3, -4
P2Facing = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Kill = 1
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50
Persistent = 0

;-| ステート変更 |--------------------------------
[State 2205, ChangeState]; 2段目射程外
Type = ChangeState
TriggerAll = P2BodyDIst X > 14
Trigger1 = AnimElem = 2,= 3
Value = 2300
Ctrl = 0

[State 2205, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - ねこつめぱんち -
;===============================================================================================
[Statedef 2300]
Type = S
MoveType = A
Physics = S
Anim = 2300
VelSet = 0, 0
Ctrl = 0
PowerAdd = 20
Juggle = 5
Facep2 = 1
SprPriority = 3

[State 2300, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 19
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2300, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 2300, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 5
Value = ,AA,AP

[State 2300, PlayerPush]
Type = PlayerPush
TriggerAll = MoveHit
Trigger1 = 1
Value = 0; 相手をすり抜ける

[State 2300, SprPriority]
Type = SprPriority
Trigger1 = AnimElem = 5
Value = 1

;-| 位置・速度 |----------------------------------
[State 2300, Width]
Type = Width
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 7
Edge = 15,0

[State 2300, VelAdd]
Type = Null;VelAdd
TriggerAll = PrevStateNo = 2205
Trigger1 = var(7) != 0
Trigger1 = AnimElem = 2
X = -10.0

[State 2300, VelAdd]
Type = VelAdd
TriggerAll = P2BodyDIst X > 4
Trigger1 = AnimElem = 6
X = 10.0

[State 2300, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
Trigger2 = AnimElem = 7
Trigger3 = AnimElem = 9
X = 0
Y = 0

[State 2300, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
X = -4

[State 2300, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 4
Trigger2 = AnimElem = 5
X = 1

;-| サウンド・エフェクト |------------------------
[State 2300, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = s500, 6

[State 2300, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 8
Pos = 0,-2
Spacing = 1

[State 2300, EnvColor]
Type = EnvColor
Trigger1 = MoveHit = 1
Value = 255,255,255
Time = 1
Under = 1
IgnoreHitPause = 1

[State 2300, Explod]
Type = Explod
Trigger1 = AnimElem = 1
Anim = 6109
ID = 6000
PosType = P1
Pos = -5, 4
;BindTime = -1
RemoveTime = 15
Facing = -1
Scale = 0.8, 0.5
OwnPal = 1
SprPriority = 5

[State 2300, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 6100
ID = 6000
PosType = P1
Pos = 25, 4
BindTime = -1
RemoveTime = 12
Scale = 1.0, 0.5
OwnPal = 1
SprPriority = 5

[State 2300, Explod]; 1-1
Type = Explod
Trigger1 = AnimElem = 2
Anim = 7521
ID = 6000
PosType = P1
Pos = 26, -25
;BindTime = -1
RemoveTime = 11
Scale = 1.0, 0.8
OwnPal = 1
SprPriority = 2

[State 2300, Explod]; 1-2
Type = Explod
Trigger1 = AnimElem = 2
Anim = 8521
ID = 6000
PosType = P1
Pos = 27, -25
;BindTime = -1
RemoveTime = 10
Scale = 1.0, 0.8
OwnPal = 1
SprPriority = 0

[State 2300, Explod]; 2-1
Type = Explod
Trigger1 = AnimElem = 5
Anim = 7522
ID = 6000
PosType = P1
Pos = 16, -64
;BindTime = -1
RemoveTime = 8
Scale = 0.75, 0.5
OwnPal = 1
SprPriority = 3

[State 2300, Explod]; 2-2
Type = Explod
Trigger1 = AnimElem = 5
Anim = 8522
ID = 6000
PosType = P1
Pos = 16, -64
;BindTime = -1
RemoveTime = 6
Scale = 0.75, 0.5
OwnPal = 1
SprPriority = 1

[State 2300, Explod]; 3-1
Type = Explod
Trigger1 = AnimElem = 6
Anim = 7523
ID = 6000
PosType = P1
Pos = 18, -55
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 1.0, 1.0
OwnPal = 1
SprPriority = 5

[State 2300, Explod]; 3-2
Type = Explod
Trigger1 = AnimElem = 6
Anim = 8523
ID = 6000
PosType = P1
Pos = 16, -55
BindTime = -1
RemoveTime = 6
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 1.02, 1.0
OwnPal = 1
SprPriority = 4

[State 2300, Explod]; 3-3
Type = Explod
Trigger1 = AnimElem = 6
Anim = 8523
ID = 6000
PosType = P1
Pos = 21, -55
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 1.0, 1.02
OwnPal = 1
SprPriority = 4

[State 2300, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 7456
ID = 7456
PosType = P1
Pos = 65, -55
Vel = 0.25, -0.25
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 16

[State 2300, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 8456
ID = 8456
PosType = P1
Pos = 65, -55
Vel = 0.25, -0.25
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.8, 0.8
OwnPal = 1
SprPriority = 15

[State 2300, Helper]
Type = Helper
Trigger1 = AnimElem = 6
HelperType = Normal
Name = "HitEf7301"
StateNo = 7301
ID = 7301
PosType = P1
Pos = 115, -65
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 2300, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7266
ID = 7266
PosType = P1
Pos = 62, -55
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 2300, Helper]; ヒットエフェクト2
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 62, -55
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2300, HitDef]
Type = HitDef
Trigger1 = AnimElem = 7
ID = 2300
Attr = S, SA
Damage = Ceil(fvar(2)*110), 5
GuardFlag = MA
HitFlag = MAFL
AnimType = Back
AffectTeam = E
Priority = 5, Hit
PauseTime = 6,6
GetPower = Ceil(fvar(10)*30), Ceil(fvar(10)*10)
GivePower = 10, 5
;SparkNo = -1
Guard.SparkNo = s7300
SparkXY = -25, -55
HitSound = s10, 9
GuardSound = s10, 1
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 16
Guard.SlideTime = 16
Ground.HitTime = 16
Guard.HitTime = 20
Air.HitTime = 20
Guard.CtrlTime = 20
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -20.0, -4.0
Guard.Velocity = -10.0
Air.Velocity = -20.0, -4.0
AirGuard.Velocity = -9, -2
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Kill = 1
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50

;-| ステート変更 |--------------------------------
[State 2300, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1


;===============================================================================================
; - ねこきっく -
;===============================================================================================
[Statedef 2400]
Type = C
MoveType = A
Physics = C
Anim = 2400
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 10
Facep2 = 1
SprPriority = 2

[State 2400, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 2
Time = 23
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2400, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 2400, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 4
Value = ,AA

[State 2400, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 2400, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 4
X = 4.5

[State 2400, VelSet]
Type = VelSet
Trigger1 = AnimElem = 7
X = 0
Y = 0

;-| サウンド・エフェクト |------------------------
[State 2400, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 6

[State 2400, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 3
Trigger1 = AnimElem = 8
Pos = -5,-2
Spacing = 1

[State 2400, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6100
ID = 6000
PosType = P1
Pos = 20, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.8, 0.4
OwnPal = 1

[State 2400, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 7456
ID = 7456
PosType = P1
Pos = 70, -35
Vel = 0.25, -0.25
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.8, 0.8
OwnPal = 1
SprPriority = 16

[State 2400, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 8456
ID = 8456
PosType = P1
Pos = 70, -35
Vel = 0.25, -0.25
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.85, 0.85
OwnPal = 1
SprPriority = 15

[State 2400, Helper]
Type = Helper
TriggerAll = NumHelper(7452) = 0
Trigger1 = AnimElem = 3
HelperType = Normal
Name = "NekoCEf"
StateNo = 7452
ID = 7452
PosType = P1
Pos = 0,-35
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 2400, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7266
ID = 7266
PosType = P1
Pos = 72, -35
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 2400, Helper]; ヒットエフェクト2
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 72, -35
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2400, HitDef]
Type = HitDef
Trigger1 = AnimElem = 4
ID = 2400
Attr = C, SA
Damage = Ceil(fvar(2)*100), 5
GuardFlag = MA
HitFlag = MAFL
AnimType = Back
AffectTeam = E
Priority = 5, Hit
PauseTime = 6,6
GetPower = Ceil(fvar(10)*30), Ceil(fvar(10)*10)
GivePower = 10, 5
;SparkNo = -1
Guard.SparkNo = s7300
SparkXY = -25, -55
HitSound = s10, 9
GuardSound = s10, 1
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 16
Guard.SlideTime = 16
Ground.HitTime = 16
Guard.HitTime = 20
Air.HitTime = 20
Guard.CtrlTime = 20
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -20.0, -4.0
Guard.Velocity = -10.0
Air.Velocity = -20.0, -4.0
AirGuard.Velocity = -9, -2
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Kill = 1
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50

;-| ステート変更 |--------------------------------
[State 2400, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;===============================================================================================
; - 射撃・火炎弾 -
;===============================================================================================
[Statedef 2500]
Type = S
MoveType = A
Physics = S
Anim = 2500
VelSet = 0, 0
Ctrl = 0
PowerAdd = 20
Juggle = 5
Facep2 = 1
SprPriority = 3

[State 2500, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 19
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2500, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2500, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 15,0

[State 2500, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 1
X = -4

[State 2500, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 2
X = -2

[State 2500, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 4
X = -2

[State 2500, VelSet]
Type = VelSet
Trigger1 = AnimElem = 6
X = 0

;-| サウンド・エフェクト |------------------------
[State 2500, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 8

[State 2500, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 5
Value = s500, 9

[State 2500, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = s2000, 0

[State 2500, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 8
Pos = 0,-2
Spacing = 1

[State 2500, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Anim = 6109
ID = 6000
PosType = P1
Pos = -5, 4
;BindTime = -1
RemoveTime = 15
Facing = -1
Scale = 0.8, 0.8
OwnPal = 1
SprPriority = 5

[State 2500, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Anim = 6120
ID = 6000
PosType = P1
Pos = 0, -0
;BindTime = -1
RemoveTime = 11
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 1.0, 0.5
OwnPal = 1
SprPriority = 3

[State 2500, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 14002
ID = 6000
PosType = P1
Pos = 8, -55
BindTime = -1
RemoveTime = 18
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.25, 0.3
OwnPal = 1
SprPriority = 4

[State 2500, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 7803
ID = 6000
PosType = P1
Pos = 8, -55
BindTime = -1
RemoveTime = 17
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.6
OwnPal = 1
SprPriority = 7

[State 2500, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 19001
ID = 6000
PosType = P1
Pos = 10, -55
;BindTime = -1
RemoveTime = 19
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
OwnPal = 1
SprPriority = 6

[State 2500, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Trigger2 = AnimElem = 7
Anim = 20001
ID = 6000
PosType = P1
Pos = 0, -55
;BindTime = -1
RemoveTime = 18
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.35, 0.35
OwnPal = 1
SprPriority = 5

;-| ヒット定義 |----------------------------------
[State 2500, Helper]; 火炎弾
Type = Helper
Trigger1 = AnimElem = 7
HelperType = Normal
Name = "SP_Fb01"
StateNo = 7350
ID = 7350
PosType = P1
Pos = 10, -55
SuperMoveTime = 0
PauseMoveTime = 0
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ステート変更 |--------------------------------
[State 2500, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - 射撃・暗黒弾 -
;===============================================================================================
[Statedef 2510]
Type = S
MoveType = A
Physics = S
Anim = 2500
VelSet = 0, 0
Ctrl = 0
PowerAdd = 20
Juggle = 5
Facep2 = 1
SprPriority = 3

[State 2510, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 19
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2510, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2510, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 15,0

[State 2510, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 1
X = -4

[State 2510, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 2
X = -2

[State 2510, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 4
X = -2

[State 2510, VelSet]
Type = VelSet
Trigger1 = AnimElem = 6
X = 0

;-| サウンド・エフェクト |------------------------
[State 2510, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 8

[State 2510, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = s1000, 5

[State 2510, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 5
Value = s1000, 6

[State 2510, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 8
Pos = 0,-2
Spacing = 1

[State 2510, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Anim = 6109
ID = 6000
PosType = P1
Pos = -5, 4
;BindTime = -1
RemoveTime = 15
Facing = -1
Scale = 0.8, 0.8
OwnPal = 1
SprPriority = 5

[State 2510, Explod]
Type = Explod
Trigger1 = AnimElem = 5
Anim = 6120
ID = 6000
PosType = P1
Pos = 0, -0
;BindTime = -1
RemoveTime = 11
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 1.0, 0.5
OwnPal = 1
SprPriority = 3

[State 2510, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 14002
ID = 6000
PosType = P1
Pos = 8, -55
BindTime = -1
RemoveTime = 18
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.25, 0.3
OwnPal = 1
SprPriority = 4

[State 2510, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 7803
ID = 6000
PosType = P1
Pos = 8, -55
BindTime = -1
RemoveTime = 17
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.6
OwnPal = 1
SprPriority = 7

[State 2510, Explod]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 16000
ID = 6000
PosType = P1
Pos = 10, -55
;BindTime = -1
RemoveTime = 18
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.6, 0.6
OwnPal = 1
SprPriority = 6

[State 2510, Explod]
Type = Explod
Trigger1 = AnimElem = 7
Anim = 7106
ID = 6000
PosType = P1
Pos = 0, -55
;BindTime = -1
RemoveTime = 18
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.35, 0.35
OwnPal = 1
SprPriority = 5

;-| ヒット定義 |----------------------------------
[State 2510, Helper]; 暗黒弾
Type = Helper
Trigger1 = AnimElem = 7
HelperType = Normal
Name = "SP_Db01"
StateNo = 7360
ID = 7360
PosType = P1
Pos = 10, -55
SuperMoveTime = 0
PauseMoveTime = 0
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ステート変更 |--------------------------------
[State 2510, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - ねこぱんち(空中版) -
;===============================================================================================
[Statedef 2600]
Type = A
MoveType = A
Physics = A
Anim = 2600
VelSet = 0, 0
Ctrl = 0
PowerAdd = 20
Juggle = 5
Facep2 = 1
SprPriority = 3

[State 2600, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 12
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2600, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 2600, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 4
Value = ,AA

[State 2600, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 8
Physics = A
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2600, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 15,0

[State 2600, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 1
X = 3
Y = -2 

[State 2600, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
X = 0

[State 2600, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 6
X = 18

;-| サウンド・エフェクト |------------------------
[State 2600, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 8

[State 2600, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Anim = 7506
ID = 6000
PosType = P1
Pos = 30, 12
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 1.0
OwnPal = 1
SprPriority = 4

[State 2600, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Anim = 6506
ID = 6000
PosType = P1
Pos = 30, 12
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 1.0
OwnPal = 1
SprPriority = 3

[State 2600, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 44, -22
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2600, HitDef]
Type = HitDef
Trigger1 = AnimElem = 4,= 0
Trigger2 = AnimElem = 4,= 2
ID = 2600
Attr = A, SA
Damage = Ceil(fvar(2)*24), 0
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 5, Hit
PauseTime = 4, 4
GetPower = 50, 25
;SparkNo = s6100
Guard.SparkNo = s7300
SparkXY = -5, -22
HitSound = s510, 0
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 12
Guard.SlideTime = 12
Ground.HitTime = 24
Air.HitTime = 24
Guard.CtrlTime = 24
Guard.HitTime = 24
AirGuard.CtrlTime = 24
Guard.Dist = 80
Ground.Velocity = -1.0, 0
Guard.Velocity = -2.0
Air.Velocity = -1.5, 0
AirGuard.Velocity = -1.0, 0.0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
;Fall.RecoverTime = 24
Kill = 1
Guard.Kill = 0

[State 2600, HitDef]
Type = HitDef
Trigger1 = AnimElem = 5
ID = 2600
Attr = A, SA
Damage = Ceil(fvar(2)*38), 3
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 5, Hit
PauseTime = 6, 6
GetPower = 50, 25
;SparkNo = s6100
Guard.SparkNo = s7300
SparkXY = -5, -22
HitSound = s510, 2
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 12
Guard.SlideTime = 12
Ground.HitTime = 24
Air.HitTime = 24
Guard.CtrlTime = 24
Guard.HitTime = 24
AirGuard.CtrlTime = 24
Guard.Dist = 80
Ground.Velocity = -2.0, 0
Guard.Velocity = -4.0
Air.Velocity = -2.5, 1.0
AirGuard.Velocity = -1.9, 1.0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
;Fall.RecoverTime = 24
Kill = 1
Guard.Kill = 0

;-| ステート変更 |--------------------------------
[State 2600, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 0

;===============================================================================================
; - ねこついきっく -
;===============================================================================================
[Statedef 2610]
Type = A
MoveType = A
Physics = A
Anim = 2600
VelSet = 0, 0
Ctrl = 0
PowerAdd = 20
Juggle = 5
Facep2 = 1
SprPriority = 3

[State 2610, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 12
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2610, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 2611, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0
Trigger1 = Time < 4
Value = ,AA

[State 2610, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 8
Physics = A
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2610, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 15,0

[State 2610, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 1
X = 3
Y = -2 

[State 2610, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
X = 0

[State 2610, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 6
X = 18

;-| サウンド・エフェクト |------------------------
[State 2610, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 8

[State 2610, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Anim = 7506
ID = 6000
PosType = P1
Pos = 30, 12
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 1.0
OwnPal = 1
SprPriority = 4

[State 2610, Explod]
Type = Explod
Trigger1 = AnimElem = 2
Anim = 6506
ID = 6000
PosType = P1
Pos = 30, 12
BindTime = -1
RemoveTime = 12
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 1.0
OwnPal = 1
SprPriority = 3

[State 2610, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 44, -22
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2610, HitDef]
Type = HitDef
Trigger1 = AnimElem = 4,= 0
Trigger2 = AnimElem = 4,= 2
ID = 2610
Attr = A, SA
Damage = Ceil(fvar(2)*24), 0
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 3, Hit
PauseTime = 5,10 
GetPower = 50, 25
;SparkNo = s6100
Guard.SparkNo = s7300
SparkXY = -5, -22
HitSound = s510, 0
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 12
Guard.SlideTime = 12
Ground.HitTime = 24
Air.HitTime = 24
Guard.CtrlTime = 24
Guard.HitTime = 24
AirGuard.CtrlTime = 24
Guard.Dist = 80
Ground.Velocity = 0.5, 0
Guard.Velocity = 0.0
Air.Velocity = 0.8, 0
AirGuard.Velocity = 0.8, -0.8
Fall = 0
Air.Fall = 1
Fall.Recover = 0
;Fall.RecoverTime = 24
;P2StateNo = 2615
Kill = 1
Guard.Kill = 0

;-| ステート変更 |--------------------------------
[State 2610, ChangeState]
Type = ChangeState
Trigger1 = MoveContact = 5
Value = 2611
Ctrl = 0

[State 2610, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 0

;===========================================================================
;-| ねこつい・叩き落とし |--------------------------------------------------
[Statedef 2611]
Type = A
MoveType = A
Physics = A
Anim = IfElse(var(17)=0,2611,2612)
VelSet = 0, 0
Ctrl = 0
PowerAdd = 20
Juggle = 5
Facep2 = 1
SprPriority = 3

[State 2611, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 6000

[State 2611, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 2611, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 12
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 2611, Turn]
Type = Turn
Trigger1 = Time = 0
IgnoreHitPause = 1

[State 2611, PlayerPush]
Type = PlayerPush
Trigger1 = Time < 8 
Value = 0; 相手をすり抜ける

[State 2611, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 8
Physics = A
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 2611, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 15,0

[State 2611, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
X = -60

[State 2611, VelSet]
Type = VelSet
Trigger1 = Time = [0,16]
X = 0
Y = 0

;-| サウンド・エフェクト |------------------------
[State 2611, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s500, 8

[State 2611, Explod]
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time = 2
Trigger3 = Time = 4
Trigger4 = Time = 6
Anim = 7141
ID = 7141
PosType = P1
Pos = 50, -50
Random = 40,20
Vel = -8.0+Random%6, 1.0
;BindTime = -1
RemoveTime = 7
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.4, 0.4
OwnPal = 1
SprPriority = 10

[State 2611, Explod]; 1-1
Type = Explod
Trigger1 = AnimElem = 3,=4
Anim = 7522
ID = 6000
PosType = P1
Pos = 10, -35
;BindTime = -1
RemoveTime = 8
Scale = 1.0, 0.75
OwnPal = 1
SprPriority = 3

[State 2611, Explod]; 1-2
Type = Explod
Trigger1 = AnimElem = 4
Anim = 8522
ID = 6000
PosType = P1
Pos = 10, -35
;BindTime = -1
RemoveTime = 6
Scale = 1.0, 0.75
OwnPal = 1
SprPriority = 1

[State 2611, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 7456
ID = 7456
PosType = P1
Pos = 34, -19
Vel = 0.1, 0.1
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.75, 0.75
OwnPal = 1
SprPriority = 16

[State 2611, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 8456
ID = 8456
PosType = P1
Pos = 34, -19
Vel = 0.1, 0.1
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.8, 0.8
OwnPal = 1
SprPriority = 15

[State 2611, Helper]
Type = Helper
Trigger1 = AnimElem = 4
HelperType = Normal
Name = "HitEf7305"
StateNo = 7305
ID = 7305
PosType = P1
Pos = 44, -22
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 2611, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 34, -19
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 2611, HitDef]
Type = HitDef
Trigger1 = AnimElem = 5
ID = 2611
Attr = A, SA
Damage = Ceil(fvar(2)*90), 4
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 3, Hit
PauseTime = 8, 9
GetPower = 50, 25
;SparkNo = s6100
Guard.SparkNo = s7300
SparkXY = -5, -22
HitSound = s10, 9
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 12
Guard.SlideTime = 12
Ground.HitTime = 24
Air.HitTime = 24
Guard.CtrlTime = 24
Guard.HitTime = 24
AirGuard.CtrlTime = 24
Guard.Dist = 80
Ground.Velocity = -8.0, 0
Guard.Velocity = -7.0
Air.Velocity = -11.0, 3
AirGuard.Velocity = -6.0, 2.0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
;Fall.RecoverTime = 24
Kill = 1
Guard.Kill = 0
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50

;-| ターゲット |----------------------------------
[State 2611, TargetVelSet]
Type = TargetVelSet
TriggerAll = NumTarget > 0
Trigger1 = Time = 0
X = 0
Y = 0
Time = 1

[State 2611, TargetBind]
Type = TargetBind
TriggerAll = P2StateType = A
TriggerAll = NumTarget > 0
Trigger1 = Time = 0
Pos = 0, 0
Time = 2

[State 2611, TargetBind]
Type = TargetBind
TriggerAll = P2StateType = A
TriggerAll = NumTarget > 0
Trigger1 = Time = 4
Pos = 10, 0
Time = 2

[State 2611, Bind]; 空中
Type = BindToTarget
TriggerAll = P2StateType = A
Trigger1 = NumTarget > 0
Trigger1 = Time = 0
Pos = -15 , 0 , Foot
Time = 2

[State 2611, Bind]; 地上
Type = BindToTarget
TriggerAll = P2StateType != A
Trigger1 = NumTarget > 0
Trigger1 = Time = 0
Pos = -15 , 0 , Mid
Time = 1

;-| ステート変更 |--------------------------------
[State 2611, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 0

[State 2611, ChangeState]
Type = ChangeState
Trigger1 = Pos Y > -1
Value = 52
Ctrl = 0


;===============================================================================================
;===============================================================================================