;===============================================================================================
;---| 通常技ステート |--------------------------------------------------------------------------
;===============================================================================================
;
;===============================================================================================
; - 立ちa弱 -
;===============================================================================================
[Statedef 1000]
Type = S
MoveType = A
Physics = S
Anim = 1000
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 10
Facep2 = 1
SprPriority = 2

[State 1000, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 変数セット |----------------------------------
[State 1000, VS(7)リセット]
Type = VarSet
Trigger1 = Time = 0
var(7) = 0
IgnoreHitPause = 1

[State 1000, Null]
Type = Null
TriggerAll = Time = 1
Trigger1 = PrevStateNo != 1000
Trigger1 = var(7) := 0
Trigger2 = PrevStateNo = 1000
Trigger2 = var(7) := 1
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 1000, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1,= 2
Value = s200, 0

[State 1000, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7263
ID = 7263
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
[State 1000, HitDef]
Type = HitDef
TriggerAll = PrevStateNo != 1000
Trigger1 = var(10) = 0
Trigger1 = AnimElem = 4
Trigger2 = var(10) = 1
Trigger2 = AnimElem = 3,= 2
ID = 1000
Attr = S, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = MA
HitFlag = MA
AnimType = Medium
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 0
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 8
Guard.SlideTime = 8
Ground.HitTime = 15
Guard.HitTime = 16
Air.HitTime = 16
Guard.CtrlTime = 16
AirGuard.CtrlTime = 16
;Guard.Dist = 80
Ground.Velocity = -0.8, 0
Guard.Velocity = -2
Air.Velocity = -2.2, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20
NoChainID = 1001

[State 1000, HitDef]
Type = HitDef
TriggerAll = PrevStateNo = 1000
Trigger1 = AnimElem = 4
ID = 1001
Attr = S, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = MA
HitFlag = MA
AnimType = Medium
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 0
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 10
Guard.SlideTime = 10
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime = 16
Guard.CtrlTime = 16
AirGuard.CtrlTime = 16
;Guard.Dist = 80
Ground.Velocity = -3.0, 0
Guard.Velocity = -2
Air.Velocity = -2.5, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20
NoChainID = 1001

;-| ステート変更 |--------------------------------
[State 1000, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 立ちa弱・派生 |---------------------------------------------------------
[Statedef 1005]
Type = S
MoveType = A
Physics = S
Anim = 1005
VelSet = 0, 0
Ctrl = 0
PowerAdd = 5
Juggle = 10
Facep2 = 1
SprPriority = 2

[State 1005, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 1005, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 5
X = 21

[State 1005, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 6
X = 4

;-| サウンド・エフェクト |------------------------
[State 1005, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1,= 2
Value = s200, 1

[State 1005, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 4
Pos = 0,-2
Spacing = 1

[State 1005, Explod]
Type = Null;Explod
Trigger1 = AnimElem = 3
Anim = 6100
ID = 6100
PosType = P1
Pos = 20, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.6, 0.3
OwnPal = 1

[State 1005, Helper]
Type = Helper
TriggerAll = NumHelper(7450) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "DagekiEf"
StateNo = 7450
ID = 7450
PosType = P1
Pos = -15,-89
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 1005, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7264
ID = 7264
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
[State 1005, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3,= 2
ID = 1005
Attr = S, NA
Damage = Ceil(fvar(2)*30), 0
GuardFlag = MA
HitFlag = MA
AnimType = Medium
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 0
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 18
Guard.SlideTime = 18
Ground.HitTime = 18
Guard.HitTime = 18
Air.HitTime = 18
Guard.CtrlTime = 18
AirGuard.CtrlTime = 18
;Guard.Dist = 80
Ground.Velocity = -3.4, 0
Guard.Velocity = -2
Air.Velocity = -2.5, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20

;-| ステート変更 |--------------------------------
[State 1005, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

[State 1005, ChangeState]
Type = ChangeState
Trigger1 = MoveHit
Trigger1 = Time > 14
Value = 1010
Ctrl = 0

;===============================================================================================
; - 立ちa中 -
;===============================================================================================
[Statedef 1010]
Type = S
MoveType = A
Physics = S
Anim = 1010
VelSet = 0, 0
Ctrl = 0
PowerAdd = 5
Juggle = 5
Facep2 = 1
SprPriority = 2

[State 1010, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 1010, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 1
X = -4

[State 1010, PosAdd]
Type = PosAdd
TriggerAll = P2Dist X != [0,20]
Trigger1 = AnimElem = 9
X = 20

;-| サウンド・エフェクト |------------------------
[State 1010, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s500, 6

[State 1010, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 3
Pos = 20,-1
Spacing = 1

[State 1010, Explod]
Type = Explod
Trigger1 = AnimElem = 1
Anim = 6100
ID = 6100
PosType = P1
Pos = 40, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.6, 0.5
SprPriority = 3
OwnPal = 1

[State 1010, Helper]
Type = Helper
TriggerAll = NumHelper(7454) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "DagekiEf"
StateNo = 7454
ID = 7454
PosType = P1
Pos = -15,-89
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 1010, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7265
ID = 7265
PosType = P1
Pos = 55,-65
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1010, HitDef]
Type = HitDef
Trigger1 = var(10) = 0
Trigger1 = AnimElem = 4
Trigger2 = var(10) != 0
Trigger2 = AnimElem = 3,= 2
ID = 1010
Attr = S, NA
Damage = Ceil(fvar(2)*30), 0
GuardFlag = MA
HitFlag = MA
AnimType = Medium
AffectTeam = E
Priority = 3, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 12
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 18
Guard.SlideTime = 18
Ground.HitTime = 25
Guard.HitTime = 25
Air.HitTime = 25
Guard.CtrlTime = 25
AirGuard.CtrlTime = 25
;Guard.Dist = 80
Ground.Velocity = -3.4, 0
Guard.Velocity = -2
Air.Velocity = -2.5, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20
NoChainID = 1010

;-| ステート変更 |--------------------------------
[State 1010, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - 立ちa強・裏周り切裂き -
;===============================================================================================
[Statedef 1020]
Type = S
MoveType = A
Physics = S
Anim = 1020
VelSet = 0, 0
Ctrl = 0
PowerAdd = 5
Juggle = 15
Facep2 = 1
SprPriority = 2

[State 1020, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 1020, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 4
X = 2.0

[State 1020, PosAdd]
Type = Null;PosAdd
TriggerAll = P2Dist X = [0,35]
Trigger1 = AnimElem = 7
X = 10

[State 1020, PosAdd]
Type = Null;PosAdd
TriggerAll = P2Dist X > 35
Trigger1 = AnimElem = 7
X = 40

;-| サウンド・エフェクト |------------------------
[State 1020, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 7

[State 1020, PlaySnd]
Type = PlaySnd
Trigger1 = MoveHit
Value = s10, 5
IgnoreHitPause = 1
Persistent = 0

[State 1020, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 5
Pos = 19,-2
Spacing = 1

[State 1020, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6100
ID = 6000
PosType = P1
Pos = 30, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.6, 0.3
OwnPal = 1

[State 1020, Helper]
Type = Helper
TriggerAll = NumHelper(7452) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "RDagekiEf"
StateNo = 7452
ID = 7452
PosType = P1
Pos = -15,-89
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1
Persistent = 0

[State 1020, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7265
ID = 7265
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
[State 1020, HitDef]
Type = HitDef
Trigger1 = var(10) = 0
Trigger1 = AnimElem = 4,= 2
Trigger2 = var(10) = 1
Trigger2 = AnimElem = 4
ID = 1020
Attr = S, NA
Damage = Ceil(fvar(2)*70), Ceil(fvar(2)*5)
GuardFlag = MA
HitFlag = MAF
AnimType = Hard;Medium
AffectTeam = E
Priority = 4, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*20), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 12
GuardSound = s10, 2
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 24
Guard.SlideTime = 24
Ground.HitTime = 24
Guard.HitTime = 24
Air.HitTime = 24
Guard.CtrlTime = 24
AirGuard.CtrlTime = 24
;Guard.Dist = 80
Ground.Velocity = -4.5, 0
Guard.Velocity = -6
Air.Velocity = -6.5, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 25
NoChainID = 2205

;-| ステート変更 |--------------------------------
[State 1020, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1


;===============================================================================================
; - 立ちb弱 -
;===============================================================================================
[Statedef 1100]
Type = S
MoveType = A
Physics = S
Anim = 1100
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 10
Facep2 = 1
SprPriority = 2

[State 1100, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 変数セット |----------------------------------
[State 1100, VS(7)リセット]
Type = VarSet
Trigger1 = Time = 0
var(7) = 0
IgnoreHitPause = 1

[State 1100, Null]
Type = Null
TriggerAll = (RoundState = 2)
TriggerAll = Time = 1
Trigger1 = PrevStateNo != 1100
Trigger1 = var(7) := 0
Trigger2 = PrevStateNo = 1100
Trigger2 = var(7) := 1
IgnoreHitPause = 1

[State 1100, ChangeAnim]
Type = ChangeAnim
Trigger1 = var(7) = 1
Trigger1 = (Anim = 1100) && (Time = 0)
Value = 1101

;-| サウンド・エフェクト |------------------------
[State 1100, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s500, 0

[State 1100, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 6
Pos = 4,-2
Spacing = 1

[State 1100, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7263
ID = 7263
PosType = P2
Pos = 3, -18
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1100, HitDef]
Type = HitDef
TriggerAll = var(7) = 0
Trigger1 = AnimElem = 4
ID = 1100
Attr = S, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = L
HitFlag = MA
AnimType = Medium
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -10, -18
HitSound = s10, 0
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 8
Guard.SlideTime = 8
Ground.HitTime = 15
Guard.HitTime = 16
Air.HitTime = 16
Guard.CtrlTime = 16
AirGuard.CtrlTime = 16
;Guard.Dist = 80
Ground.Velocity = -0.5, 0
Guard.Velocity = -1
Air.Velocity = -2.2, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20
NoChainID = 1101,1120

[State 1100, HitDef]
Type = HitDef
TriggerAll = var(7) = 1
Trigger1 = AnimElem = 4
ID = 1101
Attr = S, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = L
HitFlag = MA
AnimType = Medium
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 0
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 10
Guard.SlideTime = 10
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime = 16
Guard.CtrlTime = 16
AirGuard.CtrlTime = 16
;Guard.Dist = 80
Ground.Velocity = -3.0, 0
Guard.Velocity = -2
Air.Velocity = -2.5, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20
NoChainID = 1101,1120

;-| ステート変更 |--------------------------------
[State 1100, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - 立ちb弱・派生 -
;===============================================================================================
[Statedef 1110]
Type = S
MoveType = A
Physics = S
Anim = 1105
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 10
Facep2 = 1
SprPriority = 2

[State 1110, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 1120, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 3
X = 0.5

;-| サウンド・エフェクト |------------------------
[State 1110, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1,= 2
Value = s500, 6

[State 1120, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 3
Pos = 5,-2
Spacing = 1

[State 1110, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7263
ID = 7263
PosType = P2
Pos = 3, -18
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1110, HitDef]
Type = HitDef
Trigger1 = AnimElem = 4
Trigger2 = var(10) != 0
Trigger2 = AnimElem = 3,= 2
ID = 1110
Attr = S, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = L
HitFlag = MA
AnimType = Medium
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -10, -18
HitSound = s10, 12
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 16
Guard.SlideTime = 16
Ground.HitTime = 20
Guard.HitTime = 20
Air.HitTime = 20
Guard.CtrlTime = 18
AirGuard.CtrlTime = 18
;Guard.Dist = 80
Ground.Velocity = -2.2, 0
Guard.Velocity = -2
Air.Velocity = -2.2, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20

;-| ステート変更 |--------------------------------
[State 1110, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

[State 1110, ChangeState]; 踵落としへ
Type = ChangeState
Trigger1 = MoveHit = 1
Value = 1120
Ctrl = 0

;===============================================================================================
; - 立ちb中・踵落とし -
;===============================================================================================
[Statedef 1120]
Type = S
MoveType = A
Physics = S
Anim = 1120
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 15
Facep2 = 1
SprPriority = 2

[State 1120, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 1120, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 1
X = 12

[State 1120, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 9
X = -6

;-| サウンド・エフェクト |------------------------
[State 1120, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 7

[State 1120, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 8
Pos = 5,-2
Spacing = 1

[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 1
Anim = 6100
ID = 6000
PosType = P1
Pos = -17, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.4, 0.4
Facing = -1
OwnPal = 1
SprPriority = 3

[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 7506
ID = 6000
PosType = P1
Pos = 32, 12
BindTime = -1
RemoveTime = 18
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.7, 1.0
OwnPal = 1
SprPriority = 4

[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 6506
ID = 6000
PosType = P1
Pos = 29, 12
BindTime = -1
RemoveTime = 18
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.8, 1.0
OwnPal = 1
SprPriority = 0

[State 1120, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 6506
ID = 6000
PosType = P1
Pos = 27, -2
BindTime = -1
RemoveTime = 17
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.75, 0.8
OwnPal = 1
SprPriority = 0

[State 1120, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7265
ID = 7265
PosType = P1
Pos = 52,-62
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1120, HitDef]
Type = HitDef
Trigger1 = AnimElem = 5
ID = 1120
Attr = S, NA
Damage = Ceil(fvar(2)*55), Ceil(fvar(2)*5)
GuardFlag = MA
HitFlag = MAF
AnimType = Hard;Medium
AffectTeam = E
Priority = 3, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*20), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 8
GuardSound = s10, 1
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 25
Guard.SlideTime = 25
Ground.HitTime = 25
Guard.HitTime = 25
Air.HitTime = 25
Guard.CtrlTime = 25
AirGuard.CtrlTime = 25
;Guard.Dist = 80
Ground.Velocity = -3.0, 0
Guard.Velocity = -2
Air.Velocity = -3.0, 0
AirGuard.Velocity = -3.0, 0
Fall = 0
Air.Fall = 1
;Fall.Recover = 0
Fall.RecoverTime = 45
NoChainID = 2205

;-| ステート変更 |--------------------------------
[State 1120, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - 立ちb強・後ろ回し蹴り -
;===============================================================================================
[Statedef 1130]
Type = S
MoveType = A
Physics = S
Anim = 1130
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 25
Facep2 = 1
SprPriority = 2

[State 1130, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 1130, VelAdd]
Type = VelAdd
Trigger1 = Time = 0
X = 8.0

[State 1130, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 3
X = 0

;-| サウンド・エフェクト |------------------------
[State 1130, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 8

[State 1130, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 3
Pos = 5,-2
Spacing = 1

[State 1130, Explod]
Type = Explod
Trigger1 = Time = 1
Anim = 6100
ID = 6000
PosType = P1
Pos = 15, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.4, 0.3
OwnPal = 1
SprPriority = 3

[State 1130, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 7520
ID = 6000
PosType = P1
Pos = 17, -5
;BindTime = -1
RemoveTime = 14
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 1.1, 0.9
OwnPal = 1
SprPriority = 4

[State 1130, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 7520
ID = 6000
PosType = P1
Pos = 15, -2
;BindTime = -1
RemoveTime = 14
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 1.05, 0.9
OwnPal = 1
SprPriority = 1

[State 1130, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 8520
ID = 6000
PosType = P1
Pos = 15, -2
;BindTime = -1
RemoveTime = 14
Scale = 1.06, 0.92
OwnPal = 1
SprPriority = 0

[State 1130, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 8520
ID = 6000
PosType = P1
Pos = 10, 2
;BindTime = -1
RemoveTime = 14
Scale = 1.06, 0.9
OwnPal = 1
SprPriority = 0

[State 1130, Explod]
Type = Explod
Trigger1 = AnimElem = 4,= 2
Anim = 8520
ID = 6000
PosType = P1
Pos = 7, 0
;BindTime = -1
RemoveTime = 14
Scale = 1.0, 0.9
OwnPal = 1
SprPriority = 0

[State 1130, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7265
ID = 7265
PosType = P1
Pos = 52,-62
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1130, HitDef]
Type = HitDef
Trigger1 = AnimElem = 6
ID = 1130
Attr = S, NA
Damage = Ceil(fvar(2)*70), Ceil(fvar(2)*5)
GuardFlag = MA
HitFlag = MAF
AnimType = Hard;Medium
AffectTeam = E
Priority = 4, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*20), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 9
GuardSound = s10, 1
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 24
Guard.SlideTime = 24
Ground.HitTime = 24
Guard.HitTime = 24
Air.HitTime = 24
Guard.CtrlTime = 24
AirGuard.CtrlTime = 24
;Guard.Dist = 80
Ground.Velocity = -10.0, 0
Guard.Velocity = -8
Air.Velocity = -10.0, -5
AirGuard.Velocity = -8.0, -4.0
Fall = 0
Air.Fall = 1
;Fall.Recover = 0
Fall.RecoverTime = 45
NoChainID = 2205

;-| エフェクト消去 |------------------------------
[State 1130, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 6000

;-| ステート変更 |--------------------------------
[State 1130, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - しゃがみ弱 -
;===============================================================================================
[Statedef 1200]
Type = C
MoveType = A
Physics = C
Anim = 1200
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 10
Facep2 = 1
SprPriority = 2

[State 1200, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| サウンド・エフェクト |------------------------
[State 1200, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2,= 2
Value = s500, 0

[State 1200, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7264
ID = 7264
PosType = P1
Pos = 52, -8
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1200, HitDef]
Type = HitDef
TriggerAll = PrevStateNo != 1200
Trigger1 = AnimElem = 3
ID = 1200
Attr = C, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = L
HitFlag = MA
AnimType = Light
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = 0, -8
HitSound = s10, 0
GuardSound = s10, 1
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
Ground.Velocity = -2.2, 0
Guard.Velocity = -2
Air.Velocity = -2.2, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 20
NoChainID = 1200,1201

[State 1200, HitDef]
Type = HitDef
TriggerAll = PrevStateNo = 1200
Trigger1 = AnimElem = 3
ID = 1201
Attr = C, NA
Damage = Ceil(fvar(2)*25), 0
GuardFlag = L
HitFlag = MA
AnimType = Light
AffectTeam = E
Priority = 2, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*15), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = 0, -8
HitSound = s10, 0
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 15
Guard.SlideTime = 15
Ground.HitTime = 18
Guard.HitTime = 18
Air.HitTime = 18
Guard.CtrlTime = 18
AirGuard.CtrlTime = 18
;Guard.Dist = 80
Ground.Velocity = -3.4, 0
Guard.Velocity = -2
Air.Velocity = -2.5, -3
;AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
;Fall.RecoverTime = 20

;-| ステート変更 |--------------------------------
[State 1200, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1


;===============================================================================================
; - しゃがみ強 -
;===============================================================================================
[Statedef 1210]
Type = C
MoveType = A
Physics = C
Anim = 1210
VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 10
Facep2 = 1
SprPriority = 2

[State 1210, Width];押し戻し
Type = Width
Trigger1 = MoveHit = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 1210, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 4
X = 0.4

;-| サウンド・エフェクト |------------------------
[State 1210, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 6

[State 1210, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 4
Pos = 0,-2
Spacing = 1

[State 1210, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Anim = 6100
ID = 6000
PosType = P1
Pos = 20, 1
;BindTime = -1
RemoveTime = 12
Scale = 0.6, 0.3
OwnPal = 1

[State 1210, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7265
ID = 7265
PosType = P1
Pos = 52, -11
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1210, HitDef]
Type = HitDef
Trigger1 = AnimElem = 5
ID = 1210
Attr = C, NA
Damage = Ceil(fvar(2)*45), 0
GuardFlag = L
HitFlag = MA
AnimType = Hard
AffectTeam = E
Priority = 3, Hit
PauseTime = 6, 6
GetPower = Ceil(fvar(10)*20), Ceil(fvar(10)*5)
GivePower = 5, 2
;SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = 0, -8
HitSound = s10, 12
GuardSound = s10, 1
Ground.Type = Low
Air.Type = Low
Ground.SlideTime = 16
Guard.SlideTime = 16
Ground.HitTime = 24
Guard.HitTime = 24
Air.HitTime = 26
Guard.CtrlTime = 26
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -5.0, 0
Guard.Velocity = -4
Air.Velocity = -4.0, -1
AirGuard.Velocity = -4.0, -1.0
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
;Fall.RecoverTime = 20

;-| ステート変更 |--------------------------------
[State 1210, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;===============================================================================================
; - 空中弱 -
;===============================================================================================
[StateDef 1300]
Type = A
MoveType = A
Physics = A
Anim = 1300
;VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 5
;Facep2 = 1
SprPriority = 2

[State 1300, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 1300, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s200, 0

[State 1300, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7264
ID = 7264
PosType = P1
Pos = 34, -58
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1300, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3
ID = 1300
Attr = A, NA
Damage = Ceil(fvar(2)*30), 0
GuardFlag = MA
HitFlag = MAF
AnimType = Medium
AffectTeam = E
Priority = 2, Hit
PauseTime = 7, 7
GetPower = 50, 25
;SparkNo = s6100
Guard.SparkNo = s7300
SparkXY = -5, -55
HitSound = s10, 0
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
Air.Velocity = -1.0, -0.5
AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 24
Guard.Kill = 0

;-| ステート変更 |--------------------------------
[State 1300, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 0

;===============================================================================================
; - 空中強 -
;===============================================================================================
[StateDef 1310]
Type = A
MoveType = A
Physics = A
Anim = 1310
;VelSet = 0, 0
Ctrl = 0
PowerAdd = 2
Juggle = 5
;Facep2 = 1
SprPriority = 2

[State 1310, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 1310, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 6

[State 1310, Helper]
Type = Helper
TriggerAll = var(14) = 1
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7265
ID = 7265
PosType = P1
Pos = 40, -24
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 1310, HitDef]
Type = HitDef
Trigger1 = AnimElem = 5
ID = 1310
Attr = A, NA
Damage = Ceil(fvar(2)*45), 0
GuardFlag = MA
HitFlag = MAF
AnimType = Medium
AffectTeam = E
Priority = 3, Hit
PauseTime = 7, 7
GetPower = 50, 25
;SparkNo = s6100
Guard.SparkNo = s7300
SparkXY = -5, -22
HitSound = s10, 12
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
Air.Velocity = -1.0, 0
AirGuard.Velocity = -1.9, -0.8
Fall = 0
Air.Fall = 0
;Fall.Recover = 0
Fall.RecoverTime = 24
Guard.Kill = 0

;-| ステート変更 |--------------------------------
[State 1310, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 0

;===============================================================================================
;===============================================================================================