;===============================================================================================
;---| 超必殺技ステート |------------------------------------------------------------------------
;===============================================================================================
;
;===============================================================================================
; - 超ねこぱんち -
;===============================================================================================
[Statedef 3000]
Type = S
MoveType = A
Physics = S
Anim = 3000
VelSet = 0, 0
Ctrl = 0
Juggle = 50
Facep2 = 1
SprPriority = 2

[State 3000, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
Flag2 = NoJuggleCheck
IgnoreHitPause = 1

[State 3000, BGPalfx]
Type = BGPalfx
Trigger1 = Time = 0
Time = 20
SinAdd = -100,-100,-100,40
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3000, EnvColor]
Type = EnvColor
Trigger1 = MoveHit = 1
Value = 255,255,255
Time = 2
Under = 1
IgnoreHitPause = 1

[State 3000, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0; 魔神強化ON
Trigger1 = Time < 10; 発生無敵
Value = SCA,AA,AT,AP

;-| 変数セット |----------------------------------
[State 3000, VS(15)永久防止]
Type = VarSet
TriggerAll = (RoundState = 2)
Trigger1 = MoveHit = 1
var(15) = 100
IgnoreHitPause = 1

;-| ゲージ増減 |----------------------------------
[State 3000, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 1
Value = -1000
Persistent = 0

;-| 超必演出 |------------------------------------
[State 3000, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 1
Time = 6
P2DefMul = 1
MoveTime = 4
Darken = 0
Anim = -1
Sound = s1000, 1
Pos = 18, -60
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3000, Helper]; 超必始動
Type = Helper
TriggerAll = NumHelper(7145) = 0
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "Hsidou0S"
StateNo = 7145
ID = 7145
PosType = P1
Pos = 29, -60
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 3000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
Y = -5.0

[State 3000, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 5
X = 20
Y = -2.0

[State 3000, VelAdd]
Type = VelAdd
TriggerAll = var(1) = [0,6]
Trigger1 = AnimElem = 6
X = 10
Y = -1.0

[State 3000, VelAdd]
Type = VelAdd
TriggerAll = var(1) > 6
Trigger1 = AnimElem = 6
X = 18+IfElse(var(10)=0,0,27)
Y = -1.0

[State 3000, VelAdd]
Type = VelAdd
TriggerAll = Pos Y < 0
Trigger1 = Time > 10
Y = 0.2

[State 3000, VelSet]
Type = VelSet
Trigger1 = Pos Y < 1
Y = 0

[State 3000, VelSet]
Type = VelSet
Trigger1 = AnimElem = 8
X = 0
Y = 0

[State 3000, PosSet]
Type = PosSet
TriggerAll = Time > 8
Trigger1 = Pos Y < 1
Trigger2 = Vel Y >= 0
Y = 0

[State 3000, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 7
X = 3

[State 3000, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 8
X = 2

[State 3000, PosAdd]
Type = PosAdd
Trigger1 = AnimElem = 9
X = 1

;-| サウンド・エフェクト |------------------------
[State 3000, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 6

[State 3000, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 9
Pos = 20,-2
Spacing = 1

[State 3000, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7147
ID = 7147
PosType = P1
Pos = 29, -60
;BindTime = -1
RemoveTime = 10
Scale = 1.0, 1.0
Trans = Add
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 3

[State 3000, Explod]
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

[State 3000, Explod]; 
Type = Explod
Trigger1 = AnimElem = 2
Anim = 7105
ID = 7105
PosType = P1
Pos = 32, -56
;BindTime = -1
RemoveTime = 19
Scale = 0.3, 0.5
Trans = Add
OwnPal = 1
SprPriority = 10

[State 3000, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 7456
ID = 7456
PosType = P1
Pos = 34, -55
;Vel = 0.6, -0.6
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 1.2, 1.2
OwnPal = 1
SprPriority = 16

[State 3000, Explod]
Type = Explod
Trigger1 = MoveHit = 1
Anim = 8456
ID = 8456
PosType = P1
Pos = 34, -55
;Vel = 0.6, -0.6
;BindTime = -1
RemoveTime = 15
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 1.25, 1.25
OwnPal = 1
SprPriority = 15

[State 3000, Helper]
Type = Helper
Trigger1 = AnimElem = 5;6
HelperType = Normal
Name = "ClawEf3000"
StateNo = 7500
ID = 7500
PosType = P1
Pos = 30, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 3000, Helper]; ヒットエフェクト1
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7263
PosType = P1
Pos = 50, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

[State 3000, Helper]; ヒットエフェクト2
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7260
ID = 7260
PosType = P1
Pos = 50, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1
Persistent = 0

[State 3000, Helper]; ヒットエフェクト3
Type = Helper
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7263
ID = 7263
PosType = P1
Pos = 50, -50
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1
Persistent = 0

[State 3000, Helper]
Type = Helper
TriggerAll = NumHelper(14500) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "AfImage"
StateNo = 14500
ID = 14500
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

;-| ヒット定義 |----------------------------------
[State 3000, HitDef]
Type = HitDef
TriggerAll = var(15) = 0
Trigger1 = AnimElem = 5
ID = 3000
Attr = S, HA
Damage = Ceil(fvar(2)*125), 10
GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 7, Hit
PauseTime = 5,5;var(7), 7
GetPower = 0, 0
GivePower = 20, 0
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 9;s510, 0
GuardSound = s100, 10
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 8
Guard.SlideTime = 18
Ground.HitTime = 25
Guard.HitTime = 21
Air.HitTime = 5
Guard.CtrlTime = 25
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -22, -8
Guard.Velocity = -10
Air.Velocity = -22, -8
AirGuard.Velocity = -10, -4
P2Facing = 1
Fall = 1
Air.Fall = 1
;Fall.Recover = 0
Kill = 1
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50
NoChainID = 3000

[State 3000, HitDef]
Type = HitDef
TriggerAll = var(15) != 0; コンボ中に1度ヒット済み追撃不可
Trigger1 = AnimElem = 5
ID = 3000
Attr = S, HA
Damage = Ceil(fvar(2)*120), 10
GuardFlag = MA
HitFlag = MAF-
AnimType = Back
AffectTeam = E
Priority = 2, Hit
PauseTime = 5,5;var(7), 7
GetPower = 0, 0
GivePower = 20, 0
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 9;s510, 0
GuardSound = s100, 10
Ground.Type = Hard
Air.Type = Hard
Ground.SlideTime = 8
Guard.SlideTime = 18
Ground.HitTime = 25
Guard.HitTime = 21
Air.HitTime = 5
Guard.CtrlTime = 25
AirGuard.CtrlTime = 20
;Guard.Dist = 80
Ground.Velocity = -22, -8
Guard.Velocity = -10
Air.Velocity = -22, -8
AirGuard.Velocity = -10, -4
P2Facing = 1
Fall = 1
Air.Fall = 1
;Fall.Recover = 0
Kill = 1
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50
NoChainID = 3000

;-| ターゲット |----------------------------------
[State 3000, TargetState]; 相手ステート変更
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = (Time > 1) && (MoveHit = 1)
Value = 12002;3010

;-| ステート変更 |--------------------------------
[State 3000, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3002
Ctrl = 0

;===========================================================================
;-| 超ねこ・終了 |----------------------------------------------------------
[StateDef 3002]
Type = S
MoveType = I
Physics = S
Anim = 3002
VelSet = 0, 0
Ctrl = 0
Juggle = 0
Facep2 = 0
SprPriority = 2

;-| ステート変更 |--------------------------------
[State 3002, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 超ねこ・相手ステート |--------------------------------------------------
[StateDef 3010]
Type = A
MoveType = H
Physics = N
VelSet = -15.0, -5.0
Ctrl = 0
SprPriority = 0

[State 3010, ChangeAnim2]
Type = Null;ChangeAnim2
Trigger1 = Time = 0
Value = 2111

[State 3010, ScreenBound]
Type = Null;ScreenBound
Trigger1 = Time < 40
Value = 1

[State 3010, VelAdd]
Type = VelAdd
Trigger1 = Time > 3
Y = 0.3

[State 3010, PlayerPush]
Type = PlayerPush
Trigger1 = 1;Time <= 25 
Value = 0; 相手をすり抜ける

[State 3010, PalFX]
Type = PalFX
Trigger1 = Time = 0
Time = 40
Add = 0,0,0
SinAdd = -100,-200,-200,80

[State 3010, SelfState]
Type = SelfState
TriggerAll = !IsHelper
Trigger1 = (Alive = 0) && (Time  = 1)
Trigger2 = (Pos Y >= 0) && (Vel Y > 0)
Trigger3 = (Alive = 1) && (Time >= 150); 保険
Value = 5100


;===============================================================================================
; - メルカーナの圧殺炎 -
;===============================================================================================
[StateDef 3200]
Type = S
MoveType = A
Physics = N
Anim  = 3200
VelSet = 12, 0
Juggle = 0
Ctrl = 0
SprPriority = 2

[State 3200, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = UnGuardAble
IgnoreHitPause = 1

[State 3200, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

;-| ゲージ増減 |----------------------------------
[State 3200, PowerAdd]
Type = PowerAdd
TriggerAll = RoundState = 2
Trigger1 = Time = 0
Value = -1000
Persistent = 0

;-| 超必演出 |------------------------------------
[State 3200, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 1
Time = 5
P2DefMul = 0
MoveTime = 0
Darken = 0
Anim = s7147
Sound = s1000, 1
Pos = 20, -60
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3200, PlaySnd]; 音量調整用
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s1000, 1
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3200, BGPalfx]
Type = BGPalfx
Trigger1 = Time = 0
Time = 30
SinAdd = -200,-200,-200,360
IgnoreHitPause = 1

[State 3200, Helper]; 超必始動
Type = Helper
TriggerAll = NumHelper(7145) = 0
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "Hsidou0"
StateNo = 7145
ID = 7145
PosType = P1
Pos = 20,-60
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 3200, Width];押し戻し
Type = Width
Trigger1 = 1
Edge = 1,0

[State 3200, PosSet]
Type = PosSet
Trigger1 = AnimElem = 1
Y = 0

;-| サウンド・エフェクト |------------------------
[State 3200, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s56, 0

[State 3200, Explod]; 
Type = Explod
Trigger1 = AnimElem = 2
Anim = 7105
ID = 7105
PosType = P1
Pos = 5, -56
;BindTime = -1
RemoveTime = 19
Scale = 0.5, 0.5
Trans = Add
OwnPal = 1
SprPriority = 10

[State 3200, Explod]
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time%3 = 0
Anim = 7141
ID = 7141
PosType = P1
Pos = 0, -35
Random = 0, 46
Vel = 1.5, 0
;BindTime = -1
RemoveTime = 10
Scale = 0.5, 0.5
Trans = Add
OwnPal = 1
SprPriority = 5

;-| ターゲット |----------------------------------
[State 3200, TargetBind]; 相手の位置を指定
Type = TargetBind
TriggerAll = (NumTarget > 0)
TriggerAll = (P2BodyDist X = [-10,15])
Trigger1 = (Time > 5) && (MoveHit = 1)
Pos = -5, -52
Time = -1

[State 3200, TargetState]; 相手ステート変更
Type = TargetState
TriggerAll = (NumTarget > 0)
TriggerAll = (P2BodyDist X = [-10,15])
Trigger1 = (Time > 5) && (MoveHit = 1)
Value = 3210

;-| ステート変更 |--------------------------------
[State 3200, ChangeState]; 成功
Type = ChangeState
TriggerAll = (NumTarget > 0)
TriggerAll = (P2BodyDist X = [-10,15])
Trigger1 = (Time > 1); && (MoveHit = 1)
Value = 3201
Ctrl = 0

[State 3200, ChangeState]; 失敗時の保険
Type = ChangeState
TriggerAll = (NumTarget = 0)
Trigger1 = (Time > 50)
Value = 3205
Ctrl = 0

;===========================================================================
;-| 圧殺炎・分岐 |----------------------------------------------------------
[StateDef 3201]
Type = S
MoveType = A
Physics = N
Anim = 3201
VelSet = 0,0
Ctrl = 0
SprPriority = 2

[State 3201, AssertSpecial]
Type = AssertSpecial 
Trigger1 = 1
Flag = NoAutoTurn

[State 3201, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3201, PlayerPush]
Type = PlayerPush
TriggerAll = NumTarget > 0
Trigger1 = 1
Value = 0; 相手をすり抜ける

[State 3201, Width];押し戻し
Type = Width
Trigger1 = 1
Edge = 1,0

;-| 位置・速度 |----------------------------------
[State 3201, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 11
Y = -0.9

[State 3201, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = 0.9

;-| ターゲット |----------------------------------
[State 3201, TargetFacing]
Type = TargetFacing
TriggerAll = (NumTarget > 0)
Trigger1 = Time = 0
Value = -1

[State 3201, TargetState]
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = Time = 0
Value = 3210

[State 3201, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 1
Pos = -5, -52
Time = -1

;-| ステート変更 |--------------------------------
[State 3201, ChangeState]; 叩きつけ
Type = ChangeState
;Trigger1 = (FrontEdgeBodyDist <= 10); && (Time = 0)
Trigger1 = (FrontEdgeDist <= 10); && (Time = 0)
Value = 3203
Ctrl = 0

[State 3201, ChangeState]; 画面端まで移動
Type = ChangeState
TriggerAll = FrontEdgeDist >= 11
Trigger1 = (Pos Y >= 0) && (Time > 5)
Value = 3202
Ctrl = 0

;===========================================================================
;-| 圧殺炎・移動|--------------------------------------------------------
[StateDef 3202]
Type = S
MoveType = A
Physics = N
Anim = 3202
VelSet = 0,0
Ctrl = 0
SprPriority = 2

[State 3202, AssertSpecial]
Type = AssertSpecial 
Trigger1 = 1
Flag = NoAutoTurn

[State 3202, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3202, PlayerPush]
Type = PlayerPush
TriggerAll = TeamMode = Simul
Trigger1 = 1
Value = 0; 相手をすり抜ける

;-| 位置・速度 |----------------------------------
[State 3202, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 30

;-| サウンド・エフェクト |------------------------
[State 3202, Explod]
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time%10 = 0
Anim = 7141
ID = 7141
PosType = P1
Pos = 6, -45
Random = 16, 30
Vel = 1.5, 0
;BindTime = -1
RemoveTime = 6
Scale = 0.5, 0.5
Trans = Add
OwnPal = 1
SprPriority = 5

[State 3202, Explod]
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time%5 = 0
Anim = 7405
ID = 7405
PosType = P1
Pos = -10, -45
Random = 0, 6
;BindTime = -1
RemoveTime = 11
Scale = 0.5, 0.5
Trans = Add
OwnPal = 1
SprPriority = 4

[State 3202, Explod]; 相手1-1
Type = Explod
Trigger1 = Time = 0
Trigger2 = Time%33 = 0
Anim = 19005
ID = 19005
PosType = P2
Pos = 0, 0
BindTime = -1
RemoveTime = 33
Scale = 1.0, 1.0
Trans = Add
OwnPal = 1
SprPriority = 5

;-| ターゲット |----------------------------------
[State 3202, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = 1
Pos = -5, -52
Time = -1

[State 3202, TargetState]
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = Time = 0
Value = 3210

[State 3202, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = (NumTarget > 0)
Trigger1 = (GameTime%2) = 0
Value = -1
Kill = 0
IgnoreHitPause = 1

;-| ステート変更 |--------------------------------
[State 3202, ChangeState]
Type = ChangeState
Trigger1 = (FrontEdgeBodyDist <= 10); && (Time = 0)
;Trigger1 = (FrontEdgeDist <= 10); && (Time = 0)
Trigger2 = Time > 250; 保険()
Value = 3203
Ctrl = 0

;===========================================================================
;-| 圧殺炎・叩きつけ |------------------------------------------------------
[StateDef 3203]
Type = S
Movetype = A
Physics = S
Anim = 3203
Velset = 0,0
Juggle = 128
Ctrl = 0
SprPriority = 2

[State 3203, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3203, EnvColor]
Type = EnvColor
Trigger1 = AnimElem = 2
Trigger2 = AnimElem = 3
Value = 255,255,255
Time = 2
Under = 1
IgnoreHitPause = 1

[State 3203, EnvShake]
Type = EnvShake
Trigger1 = AnimElem = 2
Trigger2 = AnimElem = 3
Time = 15
Freq = 40
Ampl = 12

[State 3203, HitAdd]
Type = HitAdd
Trigger1 = AnimElem = 2,= 2
Value = 1

;-| 位置・速度 |----------------------------------
[State 3203, PosAdd]
Type = PosAdd
Trigger1 = FrontEdgeBodyDist < 10
X = -5

[State 3203, Width]
Type = Width
Trigger1 = AnimElem = 1
Edge = 10,0

[State 3203, Width]
Type = width
Trigger1 = AnimElem = 2
Edge = 15,0

[State 3203, Width]
Type = width
Trigger1 = AnimElem = 3
Edge = 20,0

[State 3203, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3203, VelSet]
Type = VelSet
Trigger1 = AnimElem = 3
X = -5

;-| サウンド・エフェクト |------------------------
[State 3203, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s10, 9

[State 3203, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2,= 2
Value = s2000, 1

[State 3203, PlaySnd]; 音量調整用
Type = PlaySnd
Trigger1 = AnimElem = 2,= 2
Value = s2000, 1

[State 3203, Explod]
Type = Explod
Trigger1 = AnimElem = 1
Anim = 19005
ID = 19005
PosType = P1
Pos = 20, -47
;BindTime = -1
RemoveTime = 11
Scale = 1.0, 1.0
Trans = Add
OwnPal = 1
SprPriority = 5

[State 3203, Explod]
Type = Explod
Trigger1 = AnimElem = 1
Anim = 19005
ID = 19005
PosType = P1
Pos = 20, -47
;BindTime = -1
RemoveTime = 11
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 3203, Explod]; 
Type = Explod
Trigger1 = AnimElem = 1,= 2
Anim = 19000
ID = 19000
PosType = P1
Pos = 28, -56
;BindTime = -1
RemoveTime = 38
Scale = 0.6, 0.75
Trans = Add
OwnPal = 1
SprPriority = 10

[State 3203, Explod]; 
Type = Explod
Trigger1 = AnimElem = 1,= 2
Anim = 16000
ID = 16000
PosType = P1
Pos = 36, -56
;BindTime = -1
RemoveTime = 38
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 1

[State 3203, Explod]; 
Type = Explod
Trigger1 = AnimElem = 2
Anim = 20000
ID = 20000
PosType = P1
Pos = 40, -56
;BindTime = -1
RemoveTime = 19
Scale = 0.8, 1.0
Trans = Add
OwnPal = 1
SprPriority = 10

[State 3203, Explod]; 
Type = Explod
Trigger1 = AnimElem = 2
Anim = 19000
ID = 19000
PosType = P1
Pos = 36, -56
;BindTime = -1
RemoveTime = 38
Scale = 0.3, 0.3
Trans = Add
OwnPal = 1
SprPriority = 3

[State 3203, Explod]; 相手1-1
Type = Explod
Trigger1 = AnimElem = 2
Anim = 19005
ID = 19005
PosType = P2
Pos = 0, -25
;BindTime = -1
RemoveTime = 33
Scale = 1.0, 1.0
Trans = Add
OwnPal = 1
SprPriority = 3

[State 3203, Explod]; 相手1-2
Type = Explod
Trigger1 = AnimElem = 2
Anim = 19005
ID = 19005
PosType = P1
Pos = 0, -25
;BindTime = -1
RemoveTime = 33
Scale = 1.1, 1.1
Trans = Add
OwnPal = 1
SprPriority = 2

;-| ターゲット |----------------------------------
[State 3203, TargetState]
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 3,= 4
Value = 3211

[State 3203, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 1,= 1
Pos = -5, -42
Time = 2

[State 3203, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 1,= 2
Pos = 18, -45
Time = 2

[State 3203, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 2,= 1
Pos = 30, -45
Time = 2

[State 3203, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 2,= 3
Pos = 40 -45
Time = 1

[State 3203, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 3
Pos = 50, -45
Time = 1

[State 3203, TargetBind]
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 3,= 4
Pos = 50, 0
Time = 1

[State 3203, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = (NumTarget > 0)
Trigger1 = AnimElem = 2,= 3
Value = -140-IfElse(var(10)=0,0,15)
Kill = 1
Absolute = 1
IgnoreHitPause = 1
Persistent = 0

;-| ステート変更 |--------------------------------
[State 3203, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 105
Ctrl = 0

;===========================================================================
;-| 圧殺炎・失敗終了 |------------------------------------------------------
; 失敗することが稀にあるので念のため
[StateDef 3205]
Type = S
MoveType = I
Physics = S
Anim = 3205
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 3205, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value = SCA,AA,AT,AP
Time = 12

;-| ステート変更 |--------------------------------
[State 3205, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 105
Ctrl = 0

;===========================================================================
;-| 圧殺炎・相手ステート1 |-------------------------------------------------
[StateDef 3210]
Type = A
MoveType = H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 3

[State 3210, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = time = 0
Value = 3210

[State 3210, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1

[State 3210, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3210, PalFX]
Type = PalFX
Trigger1 = Time = 0
Trigger2 = Time%6 = 0
Time = 6
Add = -100,-200,-200
SinAdd = -50,-10,-10,12

;-| ステート変更 |--------------------------------
[State 3210, SelfState]; 保険
Type = SelfState
Trigger1 = (FrontEdgeBodyDist <= 10) && (Time > 50)
Value = 5100

;===========================================================================
;-| 圧殺炎・相手ステート2 |-------------------------------------------------
[StateDef 3211]
Type = A
MoveType = H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 2

[State 3211, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3212

[State 3211, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1

[State 3211, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3211, VelAdd]
Type = VelAdd
Trigger1 = Time = 0
X = 1.2
Y = -5.2

[State 3211, VelAdd]
Type = VelAdd
Trigger1 = Time > 4
Y = 0.3

[State 3211, PalFX]
Type = PalFX
Trigger1 = Time = 0
Time = 40
Add = 0,0,0
SinAdd = -100,-200,-200,80

;-| ステート変更 |--------------------------------
[State 3211, SelfState]
Type = SelfState
Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
Trigger2 = Time > 80
Value = 5100


;===============================================================================================
; - ケシェスの聖炎 -
;===============================================================================================
[StateDef 3300]
Type = A
MoveType = A
Physics = N
Anim = 3300
VelSet = 0, 0
Ctrl = 0
Juggle = 128
Facep2 = 0
SprPriority = 2

[State 3300, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
Flag2 = NoJuggleCheck
IgnoreHitPause = 1

[State 3300, BGPalfx]
Type = BGPalfx
Trigger1 = Time = 0
Time = 34
SinAdd = -100,-100,-100,68
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3300, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

;-| ゲージ増減 |----------------------------------
[State 3300, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 1
Value = -1000
Persistent = 0

;-| 超必演出 |------------------------------------
[State 3300, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 1
Time = 26
P2DefMul = 1
MoveTime = 26
Darken = 0
Anim = -1
Sound = s1000, 0
Pos = 0, -110
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3300, PlaySnd]; 音量調整用
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s1000, 0
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3300, Helper]; 超必始動
Type = Helper
TriggerAll = NumHelper(7140) = 0
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "Hsidou0"
StateNo = 7140
ID = 7140
PosType = P1
Pos = 0,-72
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 3300, VelSet]
Type = VelSet
Trigger1 = Time = 0
Trigger2 = Time = 40
X = -2.5
Y = -3.0

[State 3300, VelSet]
Type = VelSet
Trigger1 = Time = 2
Trigger2 = Time = 42
X = -1.0
Y = -1.5

[State 3300, VelSet]
Type = VelSet
Trigger1 = Time = 4
Trigger2 = Time = 45
X = 0
Y = 0

;-| サウンド・エフェクト |------------------------
[State 3300, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 40
Value = s1500, 0
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3300, Helper]
Type = Helper
TriggerAll = NumHelper(7390) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Magic3300"
StateNo = 7390
ID = 7390
PosType = P1
Pos = 30, -45
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

[State 3300, Helper]
Type = Helper
TriggerAll = NumHelper(7394) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "H_F01"
StateNo = 7394
ID = 7394
PosType = P1
Pos = 50, -15
;BindTime = -1
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal= 1
IgnoreHitPause = 1

[State 3300, Helper]
Type = Helper
TriggerAll = NumHelper(14500) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "AfImage"
StateNo = 14500
ID = 14500
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

;-| ステート変更 |--------------------------------
[State 3300, ChangeState]
Type = ChangeState
Trigger1 = Time > 45
Value = 3301
Ctrl = 0

;===========================================================================
;-| 聖炎・終了 |------------------------------------------------------------
[StateDef 3301]
Type = A
MoveType = I
Physics = A
Anim = 3301
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 3301, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

;-| ステート変更 |--------------------------------
[State 3301, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 0

;===============================================================================================
; - 滅びの暗礁壁 -
;===============================================================================================
[StateDef 3400]
Type = S
MoveType = A
Physics = S
Anim = 3400
VelSet = 0, 0
Ctrl = 0
Juggle = 128
Facep2 = 0
SprPriority = 2

[State 3400, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
Flag2 = NoJuggleCheck
IgnoreHitPause = 1

[State 3400, BGPalfx]
Type = BGPalfx
Trigger1 = Time = 0
Time = 30
SinAdd = -100,-100,-100,60
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3400, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3400, PosAdd]
Type = PosAdd
Trigger1 = FrontEdgeBodyDist < 20
X = -25

;-| 変数セット |----------------------------------
[State 3500, Null変数リセット]
Type = Null
TriggerAll = Time = 0
Trigger1 = 1|| fvar(7) := 0.0
Trigger1 = 1|| fvar(8) := 0.0
Trigger1 = 1|| fvar(9) := 0.0
IgnoreHitPause = 1

;-| ゲージ増減 |----------------------------------
[State 3400, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 1
Value = -2000
Persistent = 0

;-| 超必演出 |------------------------------------
[State 3400, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 1
Time = 8
P2DefMul = 1
MoveTime = 2
Darken = 0
Anim = -1
Sound = s1000, 0
Pos = 0, -110
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3400, PlaySnd]; 音量調整用
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s1000, 0
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3400, Helper]; 超必始動
Type = Helper
TriggerAll = NumHelper(7140) = 0
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "Hsidou0"
StateNo = 7140
ID = 7140
PosType = P1
Pos = -1,-75
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 3400, Helper]
Type = Helper
TriggerAll = NumHelper(7514) = 0
Trigger1 = Time = 7
HelperType = Normal
Name = "Magic3400"
StateNo = 7514
ID = 7514
PosType = P1
Pos = 30, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

[State 3400, Helper]
Type = Helper
TriggerAll = NumHelper(7512) = 0
Trigger1 = Time = 15
HelperType = Normal
Name = "Aura3400"
StateNo = 7512
ID = 7512
PosType = P1
Pos = 0, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

[State 3400, Helper]
Type = Helper
TriggerAll = NumHelper(14500) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "AfImage"
StateNo = 14500
ID = 14500
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

;-| ステート変更 |--------------------------------
[State 3400, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3401
Ctrl = 0

;===========================================================================
;-| 暗礁壁・展開中 |----------------------------------------------------------
[StateDef 3401]
Type = S
MoveType = A
Physics = S
Anim = 3401
VelSet = 0, 0
Ctrl = 0
Juggle = 100
Facep2 = 0
SprPriority = 2

[State 3401, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
Flag2 = NoJuggleCheck
IgnoreHitPause = 1

[State 3401, EnvShake]
Type = EnvShake
Trigger1 = Time = 0
Time = 6
Ampl = -12
Freq = 40
Phase = 60

[State 3401, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) = 0; 魔神強化OFF
Trigger1 = var(1) < 7
Trigger1 = Time < 10
Trigger2 = var(1) = [7,11]
Trigger2 = Time < 19
Value = SCA,AA,AT,AP
Time = 1

[State 3401, NotHitBy]
Type = NotHitBy
TriggerAll = var(10) != 0; 魔神強化ON
Trigger1 = 1
Value = SCA,AA,AT,AP

;-| 変数セット |----------------------------------
[State 3401, VS(16)永久防止]
Type = VarSet
TriggerAll = (RoundState = 2)
Trigger1 = ProjContactTime(3401) = 1
var(16) = 100
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 3401, PlaySnd]; 
Type = PlaySnd
Trigger1 = Time = 0 
Value = s3000, 1

[State 3401, PlaySnd]; 
Type = PlaySnd
Trigger1 = Time = 5
Trigger2 = Time = 25
Value = s3000, 0

[State 3401, Helper]; 暗礁壁
Type = Helper
TriggerAll = NumHelper(7510) = 0
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "RWall_01"
StateNo = 7510
ID = 7510
PosType = P1
Pos = 50, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

[State 3401, Helper]; ヒットエフェクト
Type = Helper
Trigger1 = ProJHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262;+Random%2
ID = 7262
PosType = P2
Pos = 6-Random%12,-75+Random%35
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

;-| ヒット定義 |----------------------------------
[State 3401, Projectile]
Type = Projectile
;TriggerAll = ProjContact(3401) = 0
TriggerAll = var(16) = 0; コンボ中に未ヒット
Trigger1 = Time = 0
ProjID = 3401
ProjAnim = 3403
ProjScale = 1, 1
ProjRemove = 0
ProjRemoveTime = 34
ProjHits = 1
ProjPriority = 99
ProjEdgeBound = 80
ProjStageBound = 80
ProjHeightBound = -240, 60
AnimType = UP; Hard
Attr = S, HA,HP
Damage = 170+IfElse(var(10)=0,15,25), 10
GetPower = 0,0
GivePower = 0,0
HitFlag = MAFLD
GuardFlag = MA
PauseTime = 0, 5
PosType = P1
OffSet = 30, 5
HitSound = s510, 2
GuardSound = s10, 1
Priority = 7, Hit
;SparkNo = 741;2+Random%2
;SparkXY = 5-Random%20, 75-Random%20
;Guard.SparkNo = s7300
SuperMoveTime = 99999
PauseMoveTime = 99999
Ground.Type = High
Ground.SlideTime = 5
Ground.HitTime = 5
Ground.Velocity = -2.0, -10.0
Guard.HitTime = 24
Guard.CtrlTime = 24
Guard.SlideTime = 12
Guard.Velocity = -10
Air.Type = High
Air.HitTime = 5
AirGuard.CtrlTime = 22
Air.Velocity = -3.0, -10.0
AirGuard.Velocity = -3.0, -1.5
Fall = 1
Fall.Recover = 0
PalFX.Time = 55
;PalFX.Color = 128
PalFX.Add = -120,-120,-150
P2StateNo = 3410
;NoChainID = 3401; 永久防止 機能してない?

[State 3401, Projectile]
Type = Projectile
TriggerAll = var(16) != 0; コンボ中に1度ヒット済み追撃不可
Trigger1 = Time = 0
ProjID = 3401
ProjAnim = 3403
ProjScale = 1, 1
ProjRemove = 0
ProjRemoveTime = 34
ProjHits = 1
ProjPriority = 99
ProjEdgeBound = 80
ProjStageBound = 80
ProjHeightBound = -240, 60
AnimType = UP; Hard
Attr = S, HA,HP
Damage = 185, 10
GetPower = 0,0
GivePower = 0,0
HitFlag = MA
GuardFlag = MA
PauseTime = 0, 5
PosType = P1
OffSet = 30, 5
HitSound = s510, 2
GuardSound = s10, 1
Priority = 7, Hit
;SparkNo = 741;2+Random%2
;SparkXY = 5-Random%20, 75-Random%20
;Guard.SparkNo = s7300
SuperMoveTime = 99999
PauseMoveTime = 99999
Ground.Type = High
Ground.SlideTime = 5
Ground.HitTime = 5
Ground.Velocity = -2.0, -10.0
Guard.HitTime = 24
Guard.CtrlTime = 24
Guard.SlideTime = 12
Guard.Velocity = -10
Air.Type = High
Air.HitTime = 5
AirGuard.CtrlTime = 22
Air.Velocity = -3.0, -10.0
AirGuard.Velocity = -3.0, -1.5
Fall = 1
Fall.Recover = 0
PalFX.Time = 55
;PalFX.Color = 128
PalFX.Add = -120,-120,-150
P2StateNo = 3410

[State 3401, Projectile対アーマー]
Type = Projectile
TriggerAll = var(10) != 0; 魔神強化ON
;TriggerAll = Time > 5
Trigger1 = GameTime%5 = 0
ProjID = 3405
ProjAnim = 3403
ProjScale = 1, 1
ProjRemove = 0
ProjRemoveTime = 4
ProjHits = 2
ProjPriority = 99
ProjEdgeBound = 80
ProjStageBound = 80
ProjHeightBound = -240, 60
AnimType = UP; Hard
Attr = S, HA,HP
Damage = 12, 5
GetPower = 0,0
GivePower = 0,0
HitFlag = MAFL-
;GuardFlag = MA
PauseTime = 0, 5
PosType = P1
OffSet = 30, 5
HitSound = s510, 2
GuardSound = s10, 1
Priority = 7, Hit
;SparkNo = 741;2+Random%2
;SparkXY = 5-Random%20, 75-Random%20
;Guard.SparkNo = s7300
SuperMoveTime = 99999
PauseMoveTime = 99999
Ground.Type = High
Ground.SlideTime = 5
Ground.HitTime = 5
Ground.Velocity = -2.0, -10.0
Guard.HitTime = 24
Guard.CtrlTime = 24
Guard.SlideTime = 12
Guard.Velocity = -10
Air.Type = High
Air.HitTime = 5
AirGuard.CtrlTime = 22
Air.Velocity = -3.0, -10.0
AirGuard.Velocity = -3.0, -1.5
Fall = 1
Fall.Recover = 0
PalFX.Time = 55
;PalFX.Color = 128
PalFX.Add = -120,-120,-150

[State 3401, Projectile]; ガードされた時用の持続判定
Type = Projectile
TriggerAll = Enemy(0),MoveType != H
Trigger1 = Time%12 = 0
ProjID = 3401
ProjAnim = 3403
ProjScale = 1, 1
ProjRemove = 0
ProjRemoveTime = 34
ProjHits = 1
ProjPriority = 99
ProjEdgeBound = 80
ProjStageBound = 80
ProjHeightBound = -240, 60
AnimType = UP; Hard
Attr = S, HA,HP
Damage = 30,2
GetPower = 0,0
GivePower = 0,0
HitFlag = MAFLD-
GuardFlag = MA
PauseTime = 0, 5
PosType = P1
OffSet = 30, 5
HitSound = s510, 2
GuardSound = s10, 1
Priority = 7, Hit
;SparkNo = 741;2+Random%2
;SparkXY = 5-Random%20, 75-Random%20
;Guard.SparkNo = s7300
SuperMoveTime = 99999
PauseMoveTime = 99999
Ground.Type = High
Ground.SlideTime = 5
Ground.HitTime = 5
Ground.Velocity = -2.0, -10.0
Guard.HitTime = 24
Guard.CtrlTime = 24
Guard.SlideTime = 12
Guard.Velocity = -10
Air.Type = High
Air.HitTime = 5
AirGuard.CtrlTime = 22
Air.Velocity = -3.0, -10.0
AirGuard.Velocity = -3.0, -1.5
Fall = 1
Fall.Recover = 0
PalFX.Time = 55
;PalFX.Color = 128
PalFX.Add = -120,-120,-150
P2StateNo = 3410
;NoChainID = 3401; 永久防止 機能してない?

;-| ターゲット |----------------------------------
[State 3401, TargetState]; P2ステとタゲステどちらにする?
Type = Null;TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = (Time = 0) && (MoveHit = 1)
Value = 3410

;-| ステート変更 |--------------------------------
[State 3401, ChangeState]
Type = ChangeState
Trigger1 = Time > 40
Value = 3402
Ctrl = 0

;===========================================================================
;-| 暗礁壁・終了 |----------------------------------------------------------
[StateDef 3402]
Type = S
MoveType = I
Physics = S
Anim = 3402
VelSet = 0, 0
Ctrl = 0
Juggle = 0
Facep2 = 0
SprPriority = 2

;-| エフェクト消去 |------------------------------
[State 3402, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 14000

;-| ステート変更 |--------------------------------
[State 3402, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 暗礁壁・相手ステート |--------------------------------------------------
[StateDef 3410]
Type = A
MoveType = H
Physics = N
VelSet = -0.8, -12.0
SprPriority = 1
Ctrl = 0

[State 3410, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 3410, DestroySelf]
Type = DestroySelf
Trigger1 = IsHelper
IgnoreHitPause = 1

[State 3410, ChangeAnim2]
Type = ChangeAnim2
TriggerAll = !IsHelper
TriggerAll = Anim != 3404
Trigger1 = Time = 0
Value = 3410

[State 3410, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP
Time = 1

[State 3410, PalFX]
Type = PalFX
Trigger1 = Time = 0
Trigger2 = Time%7 = 0
Time = 8
Add = -10,-10,-10
SinAdd = -100,-100,-100,16

[State 3410, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 0
MoveCamera = 1,0

[State 3410, VelAdd]
Type = VelAdd
Trigger1 = Time > 3
Y = 0.5

[State 3610, Turn] 
Type = Turn
TriggerAll = P2BodyDist X < 0
Trigger1 = 1
Value = 1

;-| ステート変更 |--------------------------------
[State 3410, SelfState]
Type = SelfState
TriggerAll = !IsHelper
;Trigger1 = (Alive = 0) && (Time > 40)
Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
Trigger2 = (Alive = 1) && (Time >= 150); 保険
Value = 5100
Ctrl = 0

;[State 3410, ChangeState]; 生存・ダウンへ
;Type = ChangeState
;TriggerAll = (!IsHelper) && (Alive = 1)
;Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
;Value = 3411
;Ctrl = 0
;
;[State 3410, SelfState]; 敗北
;Type = SelfState
;TriggerAll = (!IsHelper)
;Trigger1 = (Alive = 0) && (Time  = 1)
;Trigger2 = (Alive = 0) && (Pos Y >= 0) && (Vel Y > 0)
;Trigger3 = (Time >= 150); 保険
;Value = 5100
;Ctrl = 0

;===========================================================================
;-| 暗礁壁・相手ステート ダウン中 |-----------------------------------------
; 未使用ステート
[StateDef 3411]
Type = A
MoveType = H
Physics = N
VelSet = 0, 0
SprPriority = 1
Ctrl = 0

[State 3411, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
IgnoreHitPause = 1

[State 3411, ChangeAnim2]
Type = ChangeAnim2
TriggerAll = !IsHelper
TriggerAll = Anim != 3411
Trigger1 = Time = 0
Value = 3411

[State 3411, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP
Time = 1

[State 3411, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;-| ステート変更 |--------------------------------
[State 3411, SelfState]; 生存・起き上がりへ
Type = SelfState
TriggerAll = (!IsHelper) && (Alive = 1)
Trigger1 = (AnimTime = 0) && (Time = 1)
Trigger2 = (Time >= 100); 保険
Value = 5120
Ctrl = 0

[State 3411, SelfState]; 敗北
Type = SelfState
TriggerAll = (!IsHelper) && (Alive = 0)
Trigger1 = (AnimTime = 0) && (Time = 1)
Trigger2 = (Time >= 100); 保険
Value = 5150
Ctrl = 0


;===============================================================================================
; - ティルワンの闇界 -
;===============================================================================================
[StateDef 3500]
Type = S
MoveType = A
Physics = S
Anim = 3500
VelSet = 0, 0
Ctrl = 0
Juggle = 0
Facep2 = 0
SprPriority = 2

[State 3500, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
Flag2 = NoJuggleCheck
IgnoreHitPause = 1

[State 3500, BGPalfx]
Type = BGPalfx
Trigger1 = Time = 0
Time = 20
SinAdd = -100,-100,-100,100
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3500, BGPalfx]
Type = BGPalfx
Trigger1 = Time > 8
Time = 15
Add = -125,-125,-125
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3500, NotHitBy]
Type = NotHitBy
Trigger1 = Time > 3
Value = SCA,AA,AT,AP
Time = 1

;-| 変数セット |----------------------------------
[State 3500, Null変数リセット]
Type = Null
TriggerAll = Time = 0
Trigger1 = 1|| fvar(7) := 0.0
Trigger1 = 1|| fvar(8) := 0.0
Trigger1 = 1|| fvar(9) := 0.0
IgnoreHitPause = 1

;-| ゲージ増減 |----------------------------------
[State 3500, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 1
Value = -2000
Persistent = 0

;-| 超必演出 |------------------------------------
[State 3500, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 3,= 1
Time = 8
P2DefMul = 1
MoveTime = 0
Darken = 0
Anim = -1
Sound = s1000, 0
Pos = -16, -110
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3500, PlaySnd]; 音量調整用
Type = PlaySnd
Trigger1 = AnimElem = 3,= 1
Value = s1000, 0
Volume = 254
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3500, Explod]; 始動
Type = Explod
Trigger1 = AnimElem = 2
Anim = 7410
ID = 7410
PosType = P1
Pos = -8, -140
BindTime = -1
RemoveTime = 40
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 1

[State 3500, Helper]; 超必始動
Type = Helper
TriggerAll = NumHelper(7140) = 0
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "Hsidou0"
StateNo = 7140
ID = 7140
PosType = P1
Pos = -5,-75
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 3500, Explod]; 波紋
Type = Explod
Trigger1 = AnimElem = 3,= 3
Anim = 14001
ID = 14001
PosType = P1
Pos = -8, -140
BindTime = -1
RemoveTime = 28
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 3500, Helper]; 闇界中心部
Type = Helper
TriggerAll = NumHelper(7520) = 0
Trigger1 = AnimElem = 3,= 3; Time = 0
HelperType = Normal
Name = "Tyrone1"
StateNo = 7520
ID = 7520
PosType = P1
Pos = -8,-140
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 9
IgnoreHitPause = 1

[State 3500, Helper]; 魔法陣
Type = Helper
TriggerAll = NumHelper(7524) = 0
Trigger1 = AnimElem = 3,= 3;Time = 5
HelperType = Normal
Name = "Magic3500"
StateNo = 7524
ID = 7524
PosType = P1
Pos = 30, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

[State 3500, Helper]
Type = Helper
TriggerAll = NumHelper(14500) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "AfImage"
StateNo = 14500
ID = 14500
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

;-| ステート変更 |--------------------------------
[State 3500, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3501
Ctrl = 0

;===========================================================================
;-| 闇界・展開中 |----------------------------------------------------------
[StateDef 3501]
Type = S
MoveType = A
Physics = S
Anim = 3501
VelSet = 0, 0
Ctrl = 0
PowerAdd = 0
Juggle = 128
Facep2 = 0
SprPriority = 2

[State 3501, ASpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
Flag2 = NoJuggleCheck
IgnoreHitPause = 1

[State 3501, APalFx]
Type = AllPalFx
Trigger1 = Time > 20
Time = 1
Add = 0-(2*Time-20),0-(2*Time-20),0-(2*Time-20)
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3501, BGPalfx]
Type = BGPalFx
Trigger1 = Time = 1
Time = 130
Add = -150,-150,-150
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3501, EnvShake]
Type = EnvShake
Trigger1 = GameTime%10
Time = 6
Ampl = -12
Freq = 40
Phase = 60

[State 3501, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP
Time = 1

;-| 変数セット |----------------------------------
[State 3501, VS(f7)コンボ補正]
Type = VarSet
Trigger1 = 1
fvar(7) = 1.0 - fvar(8)
IgnoreHitPause = 1

[State 3501, VS(f8)補正カウント]
Type = VarSet
TriggerAll = fvar(8) < 0.98; 補正上限
Trigger1 = ProjHit = 1
fvar(8) = (EnemyNear(0),GetHitVar(HitCount)*0.45)
IgnoreHitPause = 1

[State 3501, VS(f8)補正カウント]
Type = Null;VarSet
TriggerAll = fvar(8) < 0.95; 補正上限
Trigger1 = (EnemyNear(0),MoveType = H) && (EnemyNear(0),GetHitVar(Damage))
fvar(8) = (EnemyNear(0),GetHitVar(HitCount)*0.95)
IgnoreHitPause = 1

[State 3501, Null補正リセット]
Type = Null
Trigger1 = Time = 0
Trigger1 = fvar(8) := 0.0
Trigger2 = EnemyNear(0),MoveType != H; 補正リセット
Trigger2 = fvar(8) := 0.0
Trigger3 = fvar(8) > 0.98; 補正最大値
Trigger3 = fvar(8) := 0.98
IgnoreHitPause = 1

;-| サウンド・エフェクト |------------------------
[State 3501, PlaySnd]; 
Type = PlaySnd
TriggerAll = Time < 111
Trigger1 = Time = 0 
Trigger2 = Time%16 = 0
Value = s1000, 6
;Volume = -254

[State 3501, PlaySnd]; 
Type = PlaySnd
TriggerAll = Time < 101
Trigger1 = Time = 0
Trigger2 = Time%22 = 0
Value = s1000, 5
;Volume = -128

[State 3501, Explod]; 波紋1-1
Type = Explod
TriggerAll = Time < 121
Trigger1 = Time = 1
Trigger2 = Time%29 = 0
Anim = 14000
ID = 14000
PosType = P1
Pos = -8, -140
BindTime = -1
RemoveTime = 28
Scale = 0.5, 0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 3

[State 3501, Explod]; 波紋1-2
Type = Explod
TriggerAll = Time < 121
Trigger1 = Time = 1
Trigger2 = Time%29 = 0
Anim = 14001
ID = 14001
PosType = P1
Pos = -8, -140
BindTime = -1
RemoveTime = 28
Scale = 0.75, 0.75
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 10

[State 3501, Explod]; 闇界1-1
Type = Explod
TriggerAll = Time < 121
Trigger1 = Time = 1
Trigger2 = Time%31 = 0
Anim = 14006
ID = 14006
PosType = P1
Pos = -8, -140
BindTime = -1
RemoveTime = 29
Scale = 1.25, 1.25
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 7

[State 3501, Explod]; 闇界1-2
Type = Explod
TriggerAll = Time < 121
Trigger1 = Time = 1
Trigger2 = Time%31 = 0
Anim = 14007
ID = 14007
PosType = P1
Pos = -8, -140
BindTime = -1
RemoveTime = 29
Scale = 1.0, 1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 8

[State 3501, Explod]; 闇界1-3
Type = Explod
TriggerAll = Time < 121
Trigger1 = Time = 1
Trigger2 = Time%31 = 0
Anim = 14007
ID = 14007
PosType = P1
Pos = -8, -140
BindTime = -1
RemoveTime = 29
Scale = 1.5, 1.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 8

[State 3501, Explod]; 光珠1-1
Type = Explod
TriggerAll = Time%2 = 0
Trigger1 = 1
Anim = 7405
ID = 7405
PosType = P1
Pos = -8, -140
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 12
Scale = 1.0, 1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Add
OwnPal = 1
SprPriority = 8
IgnoreHitPause = 0

[State 3501, Explod]; 光珠1-2
Type = Explod
TriggerAll = Time%2 = 0
Trigger1 = 1
Anim = 8405
ID = 8405
PosType = P1
Pos = -8, -140
Random = 3, 3
Vel = -6+(Random%12),-6+(Random%12)
;BindTime = -1
ReMoveTime = 12
Scale = 1.0, 1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
Trans = Sub
OwnPal = 1
SprPriority = 8
IgnoreHitPause = 0

[State 3501, Helper]; 闇界拡散
Type = Helper
TriggerAll = Time < 121
Trigger1 = Time = 0
Trigger2 = Time%34 = 0
HelperType = Normal
Name = "Tyrone2"
StateNo = 7521
ID = 7521
PosType = P1
Pos = -8,-140
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

[State 3501, Helper]; ヒットエフェクト
Type = Helper
Trigger1 = ProJHit = 1
HelperType = Normal
Name = "HitEf"
StateNo = 7262;+Random%2
ID = 7262
PosType = P2
Pos = 6-Random%12,-75+Random%35
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

;-| ヒット定義 |----------------------------------
[State 3501, Projectile]
Type = Projectile
Trigger1 = Time = 0
Trigger2 = Time%14 = 0
ProjID = 3501
ProjAnim = 99996
ProjScale = 1, 1
ProjRemove = 0
ProjRemoveTime = 3
ProjHits = 1
ProjPriority = 99
ProjEdgeBound = 80
ProjStageBound = 80
ProjHeightBound = -240, 60
AnimType = UP; Hard
Attr = S, HA,HP
Damage = Ceil(fvar(7)*87), 1
GetPower = 0,0
GivePower = 0,0
HitFlag = MAF
GuardFlag = MA
PauseTime = 0, 13
PosType = P2
HitSound = s510, 2
GuardSound = s10, 1
Priority = 7, Hit
;SparkNo = 741;2+Random%2
;SparkXY = 5-Random%20, 75-Random%20
;Guard.SparkNo = s7300
SuperMoveTime = 99999
PauseMoveTime = 99999
Ground.Type = High
Ground.SlideTime = 5
Ground.HitTime = 5
Ground.Velocity = -2.0, -3.0
Guard.HitTime = 21
Guard.CtrlTime = 18
Guard.SlideTime = 12
Guard.Velocity = -5
Air.Type = High
Air.HitTime = 5
AirGuard.CtrlTime = 22
Air.Velocity = -3.0, -3.0
AirGuard.Velocity = -1.0, -1.5
Fall = 1
Fall.Recover = 0
PalFX.Time = 6
;PalFX.Color = 128
PalFX.Add = -120,-120,-150

;-| ステート変更 |--------------------------------
[State 3501, ChangeState]
Type = ChangeState
Trigger1 = Time = 129
Value = 3502
Ctrl = 0

;===========================================================================
;-| 闇界・終了 |------------------------------------------------------------
[StateDef 3502]
Type = S
MoveType = I
Physics = S
Anim = 3502
VelSet = 0, 0
Ctrl = 0
PowerAdd = 0
Juggle = 0
Facep2 = 0
SprPriority = 2

[State 3502, NotHitBy]
Type = NotHitBy
Trigger1 = Time = [0,7]
Value = SCA,AA,AT,AP

[State 3502, APalFx]
Type = AllPalFx
Trigger1 = Time = [0,3]
Time = 1
Add = -254,-254,-254
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3502, APalFx]
Type = AllPalFx
Trigger1 = Time = [4,13]
Time = 1
Add = -240+(15*Time-4),-240+(15*Time-4),-240+(15*Time-4)
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3501, BGPalfx]
Type = BGPalfx
Trigger1 = Time = 0
Time = 10
Add = -100,-100,-100
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

;-| エフェクト消去 |------------------------------
[State 3502, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 14000

[State 3502, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 14001

[State 3502, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 14006

[State 3502, ReExplod]
Type = RemoveExplod
Trigger1 = Time = 0
ID = 14007

;-| ステート変更 |--------------------------------
[State 3502, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - ティルワンの死磔 -
;===============================================================================================
[StateDef 3600]
Type = S
MoveType = A
Physics = N
Anim  = 3600+IfElse(var(1)=0,0,5)
VelSet = 0, 0
PowerAdd = 0
Juggle = 128
Ctrl = 0
SprPriority = 2

[State 3600, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAutoTurn
Flag2 = UnGuardAble
Flag3 = NoJuggleCheck
IgnoreHitPause = 1

[State 3600, BGPalfx]
Type = BGPalfx
Trigger1 = Time = 0
Time = 30
SinAdd = -100,-100,-100,60
SuperMoveTime = 999999
PauseMoveTime = 999999
IgnoreHitPause = 1

[State 3600, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Trigger1 = (var(10) = 0) && (Time > 3) 
Trigger2 = (var(10) != 0)
Value = SCA,AA,AT,AP
Time = 1

[State 3600, Width]; 押し戻し
Type = Width
Trigger1 = 1
Edge = 1,0

;-| ゲージ増減 |----------------------------------
[State 3600, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 1
Value = -2000
Persistent = 0

;-| 超必演出 |------------------------------------
[State 3600, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 12
P2DefMul = 1
MoveTime = 6
Darken = 0
Anim = -1
Sound = s1000, 0
Pos = 0, -110
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3600, PlaySnd]; 音量調整用
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = s1000, 0
SuperMoveTime = 999999
PauseMoveTime = 999999

[State 3600, Helper]; 超必始動
Type = Helper
TriggerAll = NumHelper(7140) = 0
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "Hsidou0"
StateNo = 7140
ID = 7140
PosType = P1
Pos = 12,-75
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 3
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 3600, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3600, VelAdd]
Type = VelAdd
Trigger1 = AnimElem = 3
X = 8

[State 3600, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4,= 2
X = 0

;-| サウンド・エフェクト |------------------------
[State 3600, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = s500, 6

[State 3600, PlaySnd]
Type = PlaySnd
Trigger1 = MoveHit
Value = s1200, 0
Persistent = 0

[State 3600, PlaySnd]
Type = PlaySnd
TriggerAll = (Enemy(0),StateNo = [3210,3211]); 圧殺炎経由
Trigger1 = (P2BodyDist X = [-10,20])
Trigger1 = (P2BodyDist Y = [-70,0])
Value = s10, 8

[State 3600, MakeDust]
Type = MakeDust
Trigger1 = AnimElem = 4
Pos = 20,-2
Spacing = 1

[State 3600, Explod]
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

[State 3600, Helper]
Type = Helper
TriggerAll = NumHelper(14500) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "AfImage"
StateNo = 14500
ID = 14500
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

[State 3600, Helper]
Type = Helper
TriggerAll = NumHelper(7450) = 0
Trigger1 = AnimElem = 3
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

[State 3600, Helper]; ヒットエフェクト
Type = Helper
Trigger1 = MoveHit = 1
Trigger2 = (Enemy(0),StateNo = [3210,3211]); 圧殺炎経由
Trigger2 = (P2BodyDist X = [-10,20])
Trigger2 = (P2BodyDist Y = [-70,0])
HelperType = Normal
Name = "HitEf"
StateNo = 7262
ID = 7262
PosType = P1
Pos = 58,-90
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0

;-| ヒット定義 |----------------------------------
[State 3600, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3,= 2
Trigger2 = AnimElem = 4
Attr = S,HT
Damage = 20, 5
HitFlag = MAF
;GuardFlag = MA
AnimType = Hard;Medium
Priority = 7, Hit
PauseTime = 1, 8
GetPower = 0,0
GivePower = 0,0
SparkNo = s7146
Guard.SparkNo = s6200
SparkXY = -15, -80
HitSound = s10,8
GuardSound = s110, 0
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
;P1StateNo = 3601
;P2StateNo = 3610
P2Facing = 1
Kill = 0
Fall = 0
Air.Fall = 0
Fall.Recover = 0
;Fall.RecoverTime = 20

[State 3600, HitDef]; 保険
Type = HitDef
Trigger1 = AnimElem = 5
Attr = S,HA, HT
Damage = 20, 5
HitFlag = MAF
;GuardFlag = MA
AnimType = Hard;Medium
Priority = 7, Hit
PauseTime = 1, 8
GetPower = 0,0
GivePower = 0,0
SparkNo = s7146
Guard.SparkNo = s6200
SparkXY = -15, -80
HitSound = s10,8
GuardSound = s110, 0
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
;P1StateNo = 3601
;P2StateNo = 3610
P2Facing = 1
Kill = 0
Fall = 0
Air.Fall = 0
Fall.Recover = 0
;Fall.RecoverTime = 20

;-| ターゲット |----------------------------------
[State 3600, TargetBind]; 相手の位置指定
Type = TargetBind
TriggerAll = (NumTarget > 0)
Trigger1 = (Time > 0) && (MoveHit = 1)
Pos = 48, -100
Time = 1

[State 3600, TargetState]; 相手ステート変更
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = (Time > 1) && (MoveHit = 1)
Value = 3610

[State 3600, TargetState]; 相手ステート変更
Type = TargetState
TriggerAll = (NumTarget > 0)
TriggerAll = (Enemy(0),StateNo = [3210,3211]); 圧殺炎経由
TriggerAll = (Enemy(0),StateNo != 3610)
TriggerAll = (P2BodyDist X = [-10,20])
TriggerAll = (P2BodyDist Y = [-70,0])
Trigger1 = (Time > 1)
Value = 3610

;-| ステート変更 |--------------------------------
[State 3600, ChangeState成功]
Type = ChangeState
TriggerAll = (NumTarget > 0)
Trigger1 = (Time > 1) && ((MoveHit = 1) || (Enemy(0),StateNo = 3610))
Value = 3601
Persistent = 0
Ctrl = 0

[State 3600, ChangeState終了]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 3605
Ctrl = 0

;===========================================================================
;-| 死磔・成功 |------------------------------------------------------------
[StateDef 3601]
Type = S
MoveType = A
Physics = S
Anim = 3601
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 3601, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3601, EnvColor]
Type = EnvColor
Trigger1 = Time = 140
Value = 255,255,255
Time = 2
Under = 1
IgnoreHitPause = 1

[State 3601, EnvShake]
Type = EnvShake
Trigger1 = Time = 0
Time = 139
Ampl = -2
Freq = 50
Phase = 5

[State 3601, EnvShake]
Type = EnvShake
Trigger1 = Time = 140
Trigger2 = Time = 145
Time = 5
Ampl = -5
Freq = 50
Phase = 50

[State 3601, HitAdd]
Type = HitAdd
Trigger1 = (Time = 0)
Trigger2 = (Time = 100) || (Time = 110) || (Time = 120) || (Time = 125)
Trigger3 = (Time = 130) || (Time = 132) || (Time = 134) || (Time = 136)
Trigger4 = (Time = 138) || (Time = 140) || (Time = 142) || (Time = 144)
Value = 1

[State 3601, PalFX]
Type = Null;PalFX
Trigger1 = Time = 0
Time = 150
Add = 0,0,0;0-(1*Time), 0-(1*Time), 0-(1*Time)
SinAdd = -80,-80,-80, 300

[State 3601, PalFX]
Type = PalFX
Trigger1 = Time = [0,140]
Time = 140
Add = 0-(1*Time), 0-(1*Time), 0-(1*Time)
;SinAdd = -100,-100,-100, 300

[State 3601, PalFX]
Type = PalFX
Trigger1 = Time = 141
Time = 20
Add = -140+(2*Time-141), -140+(2*Time-141), -140+(2*Time-141)

;-| 位置・速度 |----------------------------------
[State 3601, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3601, PosAdd]
Type = PosAdd
Trigger1 = FrontEdgeBodyDist < 40
X = -40

;-| サウンド・エフェクト |------------------------
[State 3601, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Trigger2 = Time = 50
Trigger3 = Time = 100
Value = s2000, 3
Volume = -250

[State 3601, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 90
Value = s1200, 1

[State 3601, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 120
Value = s2000, 1

[State 3601, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 135
Value = s3000, 1

[State 3601, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8870
ID = 8870
PosType = P1
Pos = 51, -89
BindTime = -1
RemoveTime = 120
Scale = 1.0, 1.0
OwnPal = 1
SprPriority = 3
Persistent = 0

[State 3601, Explod]; 濃さ調整
Type = Explod
Trigger1 = Time = 0
Anim = 8870
ID = 8870
PosType = P1
Pos = 51, -89
BindTime = -1
RemoveTime = 120
Scale = 1.0, 1.0
OwnPal = 1
SprPriority = 3
Persistent = 0

[State 3601, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 16005
ID = 16005
PosType = P1
Pos = 58, -55
BindTime = -1
RemoveTime = 150
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 5

[State 3601, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 16006
ID = 16006
PosType = P1
Pos = 58, -75
BindTime = -1
RemoveTime = 150
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 4

[State 3601, Explod]
Type = Explod
Trigger1 = Time = 140
Anim = 16000
ID = 16000
PosType = P1
Pos = 58, -65
BindTime = -1
RemoveTime = 38
Scale = 0.6, 0.75
Trans = Sub
OwnPal = 1
SprPriority = 10

[State 3601, Explod]
Type = Explod
Trigger1 = Time = 140
Anim = 16000
ID = 16000
PosType = P1
Pos = 58, -85
BindTime = -1
RemoveTime = 38
Scale = 0.6, 0.75
Trans = Sub
OwnPal = 1
SprPriority = 9

[State 3601, Explod]
Type = Explod
Trigger1 = Time = 150
Anim = 16000
ID = 16000
PosType = P1
Pos = 53, -90
BindTime = -1
RemoveTime = 38
Scale = 0.3, 0.3
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 3601, Explod]
Type = Explod
Trigger1 = Time = 150
Anim = 16000
ID = 16000
PosType = P1
Pos = 53, -90
BindTime = -1
RemoveTime = 38
Scale = 0.3, 0.3
Trans = Add
OwnPal = 1
SprPriority = 2

[State 3601, Explod]; 相手1-1
Type = Explod
Trigger1 = Time = 150
Anim = 16005
ID = 16005
PosType = P2
Pos = 0, 0
BindTime = -1
RemoveTime = 33
Scale = 1.0, 1.0
Trans = Sub
OwnPal = 1
SprPriority = 3

[State 3601, Explod]; 相手1-2
Type = Explod
Trigger1 = Time = 150
Anim = 16005
ID = 16005
PosType = P2
Pos = 0, 0
BindTime = -1
RemoveTime = 33
Scale = 1.1, 1.1
Trans = Sub
OwnPal = 1
SprPriority = 2

[State 3601, Helper]
Type = Helper
TriggerAll = NumHelper(7530) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Aura3600"
StateNo = 7530
ID = 7530
PosType = P1
Pos = 60, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

[State 3601, Helper]
Type = Helper
Trigger1 = (Time = 100) || (Time = 110) || (Time = 120) || (Time = 125)
Trigger2 = (Time = 130) || (Time = 132) || (Time = 134) || (Time = 136)
Trigger3 = (Time = 138) || (Time = 140) || (Time = 141) || (Time = 142)
HelperType = Normal
Name = "HitEf"
StateNo = 7531
ID = 7531
PosType = P1
Pos = 58,-90
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

[State 3601, Helper]
Type = Helper
TriggerAll = NumHelper(7535) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Magic3600"
StateNo = 7535
ID = 7535
PosType = P1
Pos = 29, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1

;-| ターゲット |----------------------------------
[State 3601, TargetBind]
Type = TargetBind
TriggerAll = NumTarget > 0
Trigger1 = Time < 150
Pos = 48, -100
Time = 1

[State 3601, TargetState]
Type = TargetState
TriggerAll = (NumTarget > 0)
Trigger1 = Time = 150
Value = 3611

[State 3601, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = Time < 96
Trigger1 = Time%5 = 0
Value = -1
Kill = 0

[State 3601, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = (Time = 100) || (Time = 110) || (Time = 120) || (Time = 125) || (Time = 130)
Trigger2 = (Time = 132) || (Time = 134) || (Time = 136) || (Time = 138) || (Time = 140)
Trigger3 = (Time = 142)
Value = -6
Kill = 0

[State 3601, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = Time = 142
Value = -95-IfElse(var(10)=0,10,30)
Kill = 1

;-| ステート変更 |--------------------------------
[State 3601, ChangeState]
Type = ChangeState
Trigger1 = Time > 160
Value = 3605
Ctrl = 0

;===========================================================================
;-| 死磔・終了 |------------------------------------------------------------
[StateDef 3605]
Type = S
MoveType = I
Physics = S
Anim = 3602
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 3605, NotHitBy]
Type = NotHitBy
TriggerAll = PrevStateNo = 3601
Trigger1 = 1
Value = SCA,AA,AT,AP

;-| 位置・速度 |----------------------------------
[State 3605, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo = 3600
Trigger1 = AnimElem = 2
X = -2

[State 3605, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo = 3600
Trigger1 = AnimElem = 3
X = -3

[State 3605, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo = 3600
Trigger1 = AnimElem = 4
X = -4

;-| ステート変更 |--------------------------------
[State 3605, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 死磔・相手ステート1 |---------------------------------------------------
[StateDef 3610]
Type = A
MoveType = H
Physics = N
VelSet = 0, 0
Ctrl = 0
SprPriority = 0

[State 3610, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 2110

[State 3610, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1

[State 3610, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0; 相手をすり抜ける

[State 3610, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AT,AP

[State 3610, PalFX]
Type = PalFX
Trigger1 = Time = [0,50]
Time = 1
Add = 0-(1*Time),0-(1*Time),0-(1*Time)

[State 3610, PalFX]
Type = PalFX
Trigger1 = Time = [51,140]
Time = 1
Add = -50-(2*(Time-51)),-50-(2*(Time-51)),-50-(2*(Time-51))

[State 3610, PalFX]
Type = PalFX
Trigger1 = Time > 140
Time = 1
InvertAll = 1
Add = 0,-128,128

[State 3610, Turn] 
Type = Turn
TriggerAll = P2BodyDist X < 0
Trigger1 = 1
Value = 1

[State 3610, Helper]
Type = Null;Helper
Trigger1 = Time = 0
Trigger2 = Time%11 = 0
HelperType = Normal
Name = "P2Sub"
StateNo = 3612
ID = 3612
PosType = P1
Pos = 0, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 0
IgnoreHitPause = 1

;-| ステート変更 |--------------------------------
[State 3610, SelfState]; 保険
Type = SelfState
Trigger1 = Time > 250
Value = 5030

;===========================================================================
;-| 死磔・相手ステート2 |---------------------------------------------------
[StateDef 3611]
Type = A
MoveType = H
Physics = N
VelSet = -5.0, -2.0
Ctrl = 0
SprPriority = 0

[State 3611, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 2111

[State 3611, ScreenBound]
Type = ScreenBound
Trigger1 = Time < 30
Value = 1

[State 3611, VelAdd]
Type = VelAdd
Trigger1 = Time > 3
Y = 0.5

[State 3611, PlayerPush]
Type = PlayerPush
Trigger1 = 1;Time <= 25 
Value = 0; 相手をすり抜ける

[State 3611, PalFX]
Type = PalFX
Trigger1 = Time = 0
Time = 40
InvertAll = 1
Add = 0,0,0
SinAdd = 0,-128,128,80

;-| ステート変更 |--------------------------------
[State 3611, SelfState]
Type = SelfState
TriggerAll = !IsHelper
Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
Trigger2 = (Alive = 1) && (Time >= 150); 保険
Value = 5100

;===========================================================================
;-| 死磔・相手ステート3 |---------------------------------------------------
[StateDef 3612]
Type = A
MoveType = I
Physics = N
Anim = 5012
VelSet = 0,0
Ctrl = 0
SprPriority = 0

[State 3612, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 3612, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| 位置・角度 |----------------------------------
[State 3612, Trans]
Type = Trans
Trigger1 = 1
Trans = Sub

[State 3612, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.5+(0.08*Time), 0.5+(0.08*Time)

[State 3612, AngleSet]
Type = AngleSet
Trigger1 = 1
Value = 0

;-| 消滅条件 |------------------------------------
[State 3612, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 10

;===============================================================================================
;===============================================================================================