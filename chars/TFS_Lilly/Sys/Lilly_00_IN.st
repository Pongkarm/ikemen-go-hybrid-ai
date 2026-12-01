;===============================================================================================
;---| 演出関係ステート |------------------------------------------------------------------------
;===============================================================================================
;イントロ関係や特殊動作など
;
; RoundState
;  0 - Pre-Intro : 試合前、画面がフェードインしている状態
;  1 - Intro	 : 登場モーション中
;  2 - Fight	 : バトル中
;  3 - Pre-over  : 決着がついた瞬間
;  4 - Over	 : 勝利モーション中
;
;===============================================================================================
; - 敗北イントロ -
;===============================================================================================
;
;===========================================================================
;-| タイムオーバー・敗北 |--------------------------------------------------
[Statedef 170]
Type = S
Anim = 171
VelSet = 0,0
Ctrl = 0

[State 170, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;===========================================================================
;-| タイムオーバー・引き分け |----------------------------------------------
[StateDef 175]
Type = S
Anim = 170
VelSet = 0,0
Ctrl = 0

[State 175, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Trigger1 = !SelfAnimExist(175)
Value = 170

[State 175, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;===============================================================================================
; - 勝利演出 -
;===============================================================================================
;
;===========================================================================
;-| 勝利演出・分岐 |--------------------------------------------------------
;※common1.cnsには無いけど、これもコモンステート
[StateDef 180]
Type = S
Ctrl = 0

[State 180, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;-| ステート変更 |--------------------------------
[State 180, CS次ラウンドへ]
Type = ChangeState
Trigger1 = MatchOver = 0
Trigger1 = Time = 0
Value = 181+Random%2

[State 180, CS決着]
Type = ChangeState
Trigger1 = MatchOver = 1
Trigger1 = Time = 0
Value = 185

;181 - 蔑み
;182 - 後ろを向く・その1
;185 - 後ろを向く・その2

;===========================================================================
;-| 勝利分岐1-1・蔑み |-----------------------------------------------------
[StateDef 181]
Type = S
Anim = 181
VelSet = 0, 0
Ctrl = 0

[State 181, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time < 80
Flag = Intro

[State 181, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;===========================================================================
;-| 勝利分岐1-2・後ろを向く |-----------------------------------------------
[StateDef 182]
Type = S
Anim = 182
VelSet = 0, 0
Ctrl = 0

[State 182, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time < 80
Flag = Intro

[State 182 NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;===========================================================================
;-| 勝利分岐2-1・後ろを向く |-----------------------------------------------
[StateDef 185]
Type = S
Anim = 185
VelSet = 0, 0
Ctrl = 0

[State 185, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time < 80
Flag = Intro

[State 185 NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

;===============================================================================================
; - 試合開始前イントロ -
;===============================================================================================
;
;===========================================================================
;-| 開始前イントロ準備・分岐 |----------------------------------------------
;PreIntro	
[StateDef 190]
Type = S
Ctrl = 0
VelSet = 0,0

[State 190, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 190, ChangeAnim]
Type = ChangeAnim
Trigger1 = SelfAnimExist(190)
Value = 190

;-| ステート変更 |--------------------------------
[State 190, VRandom(9)]; イントロ分岐
Type = Null;VarRandom
Trigger1 = Time = 0
V = 9
Range = 0, 6
Persistent = 0

[State 190, ChangeState]
Type = ChangeState
Trigger1 = (Time = 0)
Value = 191

;191 - 屈み→立ち
;
;===========================================================================
;-| 開始前分岐1・屈み→立ち |-----------------------------------------------
[StateDef 191]
Type = S
Anim = 191
Velset = 0,0
Ctrl= 0

[State 191, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = Intro

[State 191, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time < 35
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1

[State 191, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 191, PalFX]
Type = PalFX
Trigger1 = Time = [35,50]
Time = 1
Add = 255-(4*Time-35),255-(4*Time-35),255-(4*Time-35)


;-| サウンド・エフェクト |------------------------
[State 191, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 25
Value = s1000,0

[State 191, Explod]; 波紋
Type = Explod
Trigger1 = Time = 15
Anim = 7173
ID = 7173
PosType = P1
Pos = -5, 2
BindTime = -1
RemoveTime = 10
Scale = 0.6, 0.3
OwnPal = 1
SprPriority = 2
Persistent = 0

[State 191, Explod]; 波紋
Type = Explod
Trigger1 = Time = 25
Anim = 7170
ID = 7170
PosType = P1
Pos = -5, 2
BindTime = -1
RemoveTime = 20
Scale = 0.7, 0.4
OwnPal = 1
SprPriority = 1
Persistent = 0

[State 191, Explod]; 光柱
Type = Explod
Trigger1 = Time = 25
Anim = 7906;7900
ID = 7903
PosType = P1
Pos = -5, -10
BindTime = -1
RemoveTime = 29
Scale = 1.5, 2.5
Trans = Add
;Trans = AddAlpha
;Alpha = 128, 256
OwnPal = 1
SprPriority = 2
Persistent = 0

[State 191, Helper]; 魔法陣
Type = Helper
TriggerAll = (NumHelper(7191) = 0)
Trigger1 = Time = 25
HelperType = Normal
Name = "IntroMagic"
StateNo = 7191
ID = 7191
PosType = P1
Pos = 0, 0
;SuperMoveTime = 99999
;PauseMoveTime = 99999
OwnPal = 1
KeyCtrl = 0
SprPriority = 1
IgnoreHitPause = 1

[State 191, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0

;===============================================================================================
; - 挑発 -
;===============================================================================================
[StateDef 195]
Type = S
MoveType = I
Physics = S
Anim = 195
VelSet = 0, 0
Ctrl  = 0
SprPriority = 2


;-| ゲージ増減 |----------------------------------
[State 195, PowerAdd]
Type = PowerAdd
TriggerAll = (RoundState = 2)
Trigger1 = AnimElem = 14
Value = 500
Persistent = 0

;-| サウンド・エフェクト |------------------------

;-| ステート変更 |--------------------------------
[State 195, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

[State 195, ChangeState]
Type = Null;ChangeState
Trigger1 = Time = 20
Value = 196
Ctrl = 0

;===========================================================================
;-| 挑発・終了 |------------------------------------------------------------
[StateDef 196]
Type = S
MoveType = I
Physics = S
Anim = 196
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

;-| ステート変更 |--------------------------------
[State 196, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===============================================================================================
; - 魔力溜め -
;===============================================================================================
[StateDef 500]
Type = S
MoveType = I
Physics = S
Anim = 500
Ctrl  = 0
SprPriority = 2

[State 500, NotHitBy]
Type = NotHitBy
TriggerAll = RoundState != 2
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 500, CtrlSet]
Type = CtrlSet
TriggerAll = Time = [0,18]
Trigger1 = Ctrl = 1
Value = 0

[State 500, CtrlSet]
Type = CtrlSet
TriggerAll = var(59) = 0
TriggerAll = Time > 18
Trigger1 = Ctrl = 0
Value = 1

[State 500, CtrlSet]
Type = Null;CtrlSet
TriggerAll = var(59) > 0
TriggerAll = var(54) = 0
Trigger1 = Ctrl = 0
Value = 1

[State 500, PalFX]
Type = PalFX
Trigger1 = Time = 0
Trigger2 = Time%11 = 0
Time = 10
Add = 10,10,10; 変更したい色(R,G,B)
SinAdd = 20,20,20,10; R,G,B,T Tは色が変わって戻るまでの時間

;-| ゲージ増減 |----------------------------------
[State 500, PowerAdd]
Type = PowerAdd
TriggerAll = RoundState = 2
Trigger1 = Time > 8
Trigger1 = Time%1 = 0
Value = Ceil(fvar(10)*5)

;-| サウンド・エフェクト |------------------------
[State 500, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s200, 5

[State 500, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 12
Trigger2 = Time > 20
Trigger2 = Time%17 = 0
Value = s200, 6

[State 500, Explod]; 光珠・足元
Type = Explod
TriggerAll = Time > 8
Trigger1 = Time%2 = 0
Anim = IfElse(Random<750,7405,8405)
ID = 7405
PosType = P1
Pos = -35+Random%60, 5-Random%10
Vel = 2-Random%4, -6+Random%3
Accel = 0,0.2
RemoveTime = 14
Scale = 0.5,0.5
Ownpal = 1
SprPriority = 5

[State 500, Explod]; 光珠・足元裏
Type = Explod
TriggerAll = Time > 8
Trigger1 = Time%2 = 0
Anim = IfElse(Random<750,7400,8400)
ID = 7400
PosType = P1
Pos = -35+Random%60, 0-Random%10
Vel = 2-Random%4, -6+Random%3
Accel = 0,0.2
RemoveTime = 14
Scale = 0.5,0.5
Ownpal = 1
SprPriority = 0

[State 500, Helper]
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
[State 500, ChangeState]
Type = ChangeState
TriggerAll = var(59) = 0
TriggerAll = Time > 18
;Trigger1 = Command != "2/s";←コマンドをCからSに変更するかどうか
Trigger1 = Command != "hold_c"
Value = 501
Ctrl = 0

[State 500, ChangeState]; AI
Type = ChangeState
TriggerAll = var(59) > 0
Trigger1 = Time > 18
Trigger1 = P2BodyDist X < 100
Trigger1 = var(54) = 0
Trigger2 = (Enemy(0),MoveType = A) || (InGuardDist)
Trigger3 = (Power > 3999)
Trigger4 = (Power > 2999) && (Random < 50)
Value = 501
Ctrl = 0


;===========================================================================
;-| 魔力溜め・終了 |--------------------------------------------------------
[StateDef 501]
Type = S
MoveType = I
Physics = S
Anim = 501
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 501, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 3
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0;ネガ反転
PalBright = 0, 128, 80;加算処理-Win番ではR要素が機能しない
PalContrast = 50, 100, 128;乗算処理
PalPostBright = 100, 100, 10;2つ目以降の残像に加算

;-| ステート変更 |--------------------------------
[State 501, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1


;===============================================================================================
; - 見切り -
;===============================================================================================
[StateDef 600]
Type = S
MoveType = I
Physics = S
Anim = 600
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 600, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 6
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 600, PalFX]
Type = PalFX
Trigger1 = Time < 4
Time = 1
Add = -128+(40*Time),-128+(40*Time),-128+(40*Time)

[State 600, HitOverride]
Type = HitOverride
Trigger1 = Time < 4; 全体動作12F
Attr = SCA,AA,AP
Slot = 1
StateNo = 605
Time = 1
Forceair = 0

;-| サウンド・エフェクト |------------------------
[State 600, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s50, 0

;-| ステート変更 |--------------------------------
[State 600, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;===========================================================================
;-| 見切り・しゃがみ |------------------------------------------------------
[StateDef 601]
Type = C
MoveType = I
Physics = N
Anim = 601
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 601, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 6
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 601, PalFX]
Type = PalFX
Trigger1 = Time < 4
Time = 1
Add = -128+(40*Time),-128+(40*Time),-128+(40*Time)

[State 601, HitOverride]
Type = HitOverride
Trigger1 = Time < 4; 全体動作12F
Attr = SCA,AA,AP
Slot = 1
StateNo = 606
Time = 1
Forceair = 0

;-| サウンド・エフェクト |------------------------
[State 601, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s50, 0

;-| ステート変更 |--------------------------------
[State 601, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;===========================================================================
;-| 見切り・空中 |----------------------------------------------------------
[StateDef 602]
Type = A
MoveType = I
Physics = A
Anim = 602
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 602, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 6
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 602, PalFX]
Type = PalFX
Trigger1 = Time < 4
Time = 1
Add = -128+(40*Time),-128+(40*Time),-128+(40*Time)

[State 602, HitOverride]
Type = HitOverride
Trigger1 = Time < 4; 全体動作12F
Attr = SCA,AA,AP
Slot = 1
StateNo = 607
Time = 1
Forceair = 0

;-| サウンド・エフェクト |------------------------
[State 602, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s50, 0

;-| ステート変更 |--------------------------------
[State 602, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;===========================================================================
;-| 見切り・S成功 |---------------------------------------------------------
[StateDef 605]
Type = S
MoveType = I
Physics = S
Anim = 157
Ctrl = 0
SprPriority = 0

[State 605, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value = SCA,AA,AT,AP
Time = 12

[State 605, Pause]
Type = Pause
Trigger1 = Time = 0
Time = 9
MoveTime = 9
IgnoreHitPause = 1

[State 605, PosFreeze]
Type = PosFreeze
Trigger1 = Time = 0

;-| ゲージ増減 |----------------------------------
[State 605, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 0
Value = 100
Persistent = 0

;-| サウンド・エフェクト |------------------------
[State 605, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s600, 0

[State 605, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7201
ID = 7201
PosType = P1
Pos = 0,-51
BindTime = -1
RemoveTime = 9
Scale = 0.5,1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
Trans = Add
SprPriority = 3
IgnoreHitPause = 1

[State 605, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7201
ID = 7201
PosType = P1
Pos = 0,-51
BindTime = -1
RemoveTime = 9
Scale = 0.5,1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
Trans = Sub
SprPriority = 2
IgnoreHitPause = 1

[State 605, Helper]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "MikiriEf"
StateNo = 7130
ID = 7130
PosType = P1
Pos = 0,0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1
Persistent = 0

;-| ステート変更 |--------------------------------
[State 605, ChangeState]
Type = ChangeState
Trigger1 = Time > 8
Value = 0
Ctrl = 1

;===========================================================================
;-| 見切り・C成功 |---------------------------------------------------------
[StateDef 606]
Type = S
MoveType = I
Physics = C
Anim = 158
Ctrl = 0
SprPriority = 0

[State 606, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value = SCA,AA,AT,AP
Time = 12

[State 606, Pause]
Type = Pause
Trigger1 = Time = 0
Time = 9
MoveTime = 9
IgnoreHitPause = 1

[State 606, PosFreeze]
Type = PosFreeze
Trigger1 = Time = 0

;-| ゲージ増減 |----------------------------------
[State 606, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 0
Value = 100
Persistent = 0

;-| サウンド・エフェクト |------------------------
[State 606, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s600, 0

;-| サウンド・エフェクト |------------------------
[State 606, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s600, 0

[State 606, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7201
ID = 7201
PosType = P1
Pos = 0,-30
BindTime = -1
RemoveTime = 9
Scale = 0.25,0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
Trans = Add
SprPriority = 3
IgnoreHitPause = 1

[State 606, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7201
ID = 7201
PosType = P1
Pos = 0,-30
BindTime = -1
RemoveTime = 9
Scale = 0.25,0.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
Trans = Sub
SprPriority = 2
IgnoreHitPause = 1

[State 605, Helper]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "MikiriEf"
StateNo = 7130
ID = 7130
PosType = P1
Pos = 0,0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1
Persistent = 0

;-| ステート変更 |--------------------------------
[State 606, ChangeState]
Type = ChangeState
Trigger1 = Time > 8
Value = 11
Ctrl = 1

;===========================================================================
;-| 見切り・A成功 |---------------------------------------------------------
[StateDef 607]
Type = A
MoveType = I
Physics = A
Anim = 159
Ctrl = 0
SprPriority = 0

[State 607, NotHitBy]
Type = NotHitBy
Trigger1 = Time = 0
Value = SCA,AA,AT,AP
Time = 12

[State 607, Pause]
Type = Pause
Trigger1 = Time = 0
Time = 9
MoveTime = 9
IgnoreHitPause = 1

[State 607, PosFreeze]
Type = PosFreeze
Trigger1 = Time = 0

;-| ゲージ増減 |----------------------------------
[State 607, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 0
Value = 100
Persistent = 0

;-| サウンド・エフェクト |------------------------
[State 607, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s600, 0

[State 607, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7201
ID = 7201
PosType = P1
Pos = 0,-51
BindTime = -1
RemoveTime = 9
Scale = 0.5,1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
Trans = Add
SprPriority = 3
IgnoreHitPause = 1

[State 607, Explod]; スパーク
Type = Explod
Trigger1 = Time = 0
Anim = 7201
ID = 7201
PosType = P1
Pos = 0,-51
BindTime = -1
RemoveTime = 9
Scale = 0.5,1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
Trans = Sub
SprPriority = 2
IgnoreHitPause = 1

[State 605, Helper]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "MikiriEf"
StateNo = 7130
ID = 7130
PosType = P1
Pos = 0,0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 1
IgnoreHitPause = 1
Persistent = 0

;-| ステート変更 |--------------------------------
[State 607, ChangeState]
Type = ChangeState
Trigger1 = Time > 8
Value = 50
Ctrl = 1

;===============================================================================================
; - 魔力解放 -
;===============================================================================================
[StateDef 700]
Type = A
MoveType = A
Physics = N
Anim = 700
Ctrl  = 0
SprPriority = 2

[State 700, AfterImage]
Type = AfterImage
Trigger1 = AnimElem = 1
Time = 16
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 700, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT

[State 700, PalFX]
Type = PalFX
Trigger1 = Time = 0
Trigger2 = Time = 11
Time = 10
Add = 10,10,10
SinAdd = 20,20,20,10

[State 700, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 6,= 3
MoveType = I
Physics = A
IgnoreHitPause = 1

;-| 変数セット |----------------------------------
[State 700, VS(21)回数制限]
Type = VarSet
Trigger1 = Time = 1
var(21) = 1
IgnoreHitPause = 1

;-| ゲージ増減 |----------------------------------
[State 700, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 1
Value = -2000

;-| 位置・速度 |----------------------------------
[State 700, VelSet]
Type = VelSet
Trigger1 = Time = 0
Trigger2 = AnimElem = 3
X = 0
Y = 0

[State 700, VelSet]
Type = VelAdd
Trigger1 = AnimElem = 1
Y = -0.8

[State 700, VelSet]
Type = VelAdd
Trigger1 = AnimElem = 2
Y = -0.4

;-| サウンド・エフェクト |------------------------
[State 700, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = s1500, 1

[State 700, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7145
ID = 7145
PosType = P1
Pos = 0, -50
;BindTime = -1
RemoveTime = 28
Scale = 1.5,1.5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 10
IgnoreHitPause = 1

[State 700, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 14006
ID = 14006
PosType = P1
Pos = 0, -50
;BindTime = -1
RemoveTime = 30
Scale = 0.8,0.8
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 10
IgnoreHitPause = 1

[State 700, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Anim = 16001
ID = 16001
PosType = P1
Pos = 0, -50
;BindTime = -1
RemoveTime = 20
Scale = 0.3,0.3
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 3
IgnoreHitPause = 1

[State 700, Explod]
Type = Explod
Trigger1 = AnimElem = 3
Anim = 16001
ID = 16001
PosType = P1
Pos = 0, -50
;BindTime = -1
RemoveTime = 20
Scale = 1.25,1.25
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 0
IgnoreHitPause = 1

[State 700, Helper]
Type = Helper
TriggerAll = NumHelper(7220) = 0
Trigger1 = AnimElem = 2
HelperType = Normal
Name = "KaihouBU01"
StateNo = 7220
ID = 7220
PosType = P1
Pos = 0, 0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 4
IgnoreHitPause = 1

[State 700, Helper]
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
[State 700, HitDef]
Type = HitDef
Trigger1 = AnimElem = 3
ID = 700
Attr = A, SA
Damage = 0,0
;GuardFlag = MA
HitFlag = MAF
AnimType = Back
AffectTeam = E
Priority = 7, Hit
PauseTime = 5,5
GetPower = 0,0
GivePower = 20, 5
SparkNo = s7250
Guard.SparkNo = s7300
SparkXY = -15, -63
HitSound = s10, 9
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
Ground.Velocity = -10.0,-4.5
Guard.Velocity = -5
Air.Velocity = -10.0, -6.0
AirGuard.Velocity = -5.0, -2.5
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Kill = 0
EnvShake.Ampl = -5
EnvShake.Time = 5
EnvShake.Phase = 50
EnvShake.Freq = 50

;-| ステート変更 |--------------------------------
[State 700, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 0

;===============================================================================================
; - 緊急回避 -
;===============================================================================================
[StateDef 900]
Type = S
MoveType = I
Physics = S
Anim = 900
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 900, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 3
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 900, Turn] 
Type = Turn 
TriggerAll = Time = 0
Trigger1 = P2Dist X < 0 
Value = 1

;-| ゲージ増減 |----------------------------------
[State 900, PowerAdd]
Type = PowerAdd
TriggerAll = PrevStateNo != [150,155]
Trigger1 = Time = 0
Value = -500
Persistent = 0

[State 900, PowerAdd]
Type = PowerAdd
TriggerAll = PrevStateNo = [150,155]
Trigger1 = Time = 0
Value = -1000
Persistent = 0

;-| 位置・速度 |----------------------------------
[State 900, VelAdd]
Type = VelAdd
Trigger1 = Time = 1
Y = -5.0

[State 900, VelAdd]
Type = VelAdd
TriggerAll = var(20) = 1
Trigger1 = Time = 1
X = 10.0

[State 900, VelAdd]
Type = VelAdd
TriggerAll = var(20) = 2
Trigger1 = Time = 1
X = -10.0

;-| サウンド・エフェクト |------------------------
[State 900, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s56, 0

[State 900, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = s56, 1

[State 900, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6120
ID = 6120
PosType = P1
Pos = 0, 5
;BindTime = -1
RemoveTime = 11
Scale = 0.8,0.6
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 10
IgnoreHitPause = 1

[State 900, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 6120
ID = 6120
PosType = P1
Pos = 0, 10
;BindTime = -1
RemoveTime = 11
Scale = 1.25,1.0
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
Trans = Sub
SprPriority = -1
IgnoreHitPause = 1

[State 900, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 7050
ID = 7050
PosType = P1
Pos = 0, 0
;BindTime = -1
RemoveTime = 13
Scale = 0.6,0.55
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 0
IgnoreHitPause = 1

[State 900, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8050
ID = 8050
PosType = P1
Pos = 0, 0
;BindTime = -1
RemoveTime = 13
Scale = 0.4,0.3
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 5
IgnoreHitPause = 1

[State 900, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 8050
ID = 8050
PosType = P1
Pos = 0, 0
;BindTime = -1
RemoveTime = 13
Scale = 0.75,0.6
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
SprPriority = 1
IgnoreHitPause = 1

[State 900, Helper]
Type = Helper
TriggerAll = NumHelper(7050) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "JumpEff"
StateNo = 7050
ID = 7050
PosType = P1
Pos = 0, 5
SuperMoveTime = 999999
PauseMoveTime = 999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 2
Persistent = 0

[State 900, Helper]
Type = Helper
Trigger1 = (Time = 0) || (Time = 2) || (Time = 4)
HelperType = Normal
Name = "kidou"
StateNo = 7210
ID = 7210
PosType = P1
Pos = -20+Random%40, 0
SuperMoveTime = 0;999999
PauseMoveTime = 0;999999
OwnPal = 1
KeyCtrl = 0 
SprPriority = 5
IgnoreHitPause = 1

;-| 透明化・角度 |--------------------------------
[State 900, Trans]
Type = Null;Trans
Trigger1 = 1
Trans = Add

[State 900, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 1.0, 1.0

[State 900, AngleSet]
Type = AngleSet
TriggerAll = var(20) = 1
Trigger1 = 1
Value = -15

[State 900, AngleSet]
Type = AngleSet
TriggerAll = var(20) = 2
Trigger1 = 1
Value = 15

;-| ステート変更 |--------------------------------
[State 900, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 901
Ctrl = 0

;===========================================================================
;-| 緊急回避・終了 |--------------------------------------------------------
[StateDef 901]
Type = A
MoveType = I
Physics = N
Anim = 901
VelSet = 0, 0
Ctrl = 0
SprPriority = 2

[State 901, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 8
Length = 8
TimeGap = 1
FrameGap = 2
Trans = Sub
PalColor = 10
;PalInvertall = 0
PalBright = 0, 128, 80
PalContrast = 50, 100, 128
PalPostBright = 100, 100, 10

[State 901, Turn] 
Type = Turn 
TriggerAll = Time = 1
Trigger1 = P2Dist X < 0 
Value = 1

[State 901, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 6
Physics = A
IgnoreHitPause = 1

[State 901, Trans]
Type = Trans
Trigger1 = Time < 1
Trans = Add

;-| 変数セット |----------------------------------
[State 1000, VS(20)リセット]
Type = VarSet
Trigger1 = Time = 0
var(20) = 0
IgnoreHitPause = 1

;-| 位置・速度 |----------------------------------
[State 901, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = -120

;-| ステート変更 |--------------------------------
[State 901, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1

;===============================================================================================
; - iwakickさんのイントロ対応 -
;===============================================================================================
;StateDef 100191内に下記ステートコントローラーがあります。
;0番号でも問題はありませんが
;ポーズさせたいアニメがあればsysvar(0)に対応者様側で考えた
;アニメ番号を代入して下さい。
;
;ラストの動作を繰り返したい場合はsysvar(1)に任意の数字を代入する
;最後のアニメを固定したい場合0のままでお願いします。
;
;途中の動作を繰り返したい場合はsysvar(2)に任意の数字を代入する
;途中のアニメで固定、もしくは繰り返したくない場合0のままでお願いします。
;
;===========================================================================
;-| イントロ |--------------------------------------------------------------
[StateDef 100191]; VS iwakick
Type = L
VelSet = 0,0
Anim = 0
Ctrl = 0

;-| シルバーサムライ |------------------------------------------------------
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysvar(0) = 0
sysvar(0) = 4999;←表示させたいアニメ(指定がなければ0)

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysvar(1) = 0
sysvar(1) = 11;←巻き戻したいアニメ枚数

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysvar(2) = 0
sysvar(2) = 0;←最後で止めたいアニメ枚数

;-| スパイラル |------------------------------------------------------------
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysvar(0) = 0
sysvar(0) = 4999

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysvar(1) = 0
sysvar(1) = 11

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysvar(2) = 0
sysvar(2) = 0

;---------------------------------------------
[State 191, 2]
type = AssertSpecial
trigger1 = 1
flag = Intro

[State 191, 2]
Type = AssertSpecial
Trigger1 = Enemy(0),Name = "Omega Red"
Flag = Intro
Flag2 = NoShadow
Flag3 = Invisible

[state 191]
type = hitby
trigger1 = numenemy
trigger1 = enemy,authorname = "iwakick"
value = S, HT

[State 191, 3]
type = ChangeState
trigger1 = roundno = 1
trigger1 = time = 31
value = 190

[State 191, 3]
type = ChangeState
trigger1 = roundno > 1
trigger1 = time = 31
value = 5900

;===========================================================================
;-| VS iwakick helper |-----------------------------------------------------
[StateDef 100192]
type = L
ctrl = 0
velset = 0,0
anim = 0

[state 191]
type = hitby
trigger1 = numenemy
trigger1 = enemy,authorname = "iwakick"
value = S, HT

[State 191, 2]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible

[State 191, 3]
type = destroyself
triggerall = ishelper
trigger1 = roundstate > 1
trigger2 = root,alive = 0

;===========================================================================
;-| コロッサス |------------------------------------------------------------
[StateDef 100194]; VS iwakick helper
type = S
ctrl = 0
velset = 0,0
anim = 0
SprPriority = 65

[state a]
type = assertspecial
trigger1 = enemy,anim != 183
flag = invisible

[state a]
type = turn
triggerall = enemy,var(16) = 0
trigger1 = root,teamside = 1
trigger1 = facing = -1
trigger2 = root,teamside = 2
trigger2 = facing = 1

[state a]
type = varset
trigger1 = time = 0
v = 0
value = floor(screenpos y)
persistent = 0

[state a]
type = posset
trigger1 = time = 1
y = var(0) - var(0)

[state a]
type = varset
trigger1 = time = 2
v = 0
value = 240 - floor(screenpos y)
persistent = 0

[state a]
type = posset
trigger1 = time = 3
x = -facing * 60
y = -20 + var(0)

;---------------------------------------------------------
;VS処理
[state a]
type = posset
trigger1 = enemy,var(16)
x = facing * 240 + (var(1) * facing)
y = -180 + var(0) + var(2)
persistent = 0

[state a]
type = posadd
trigger1 = enemy,var(16) = [21,50]
x = -facing * facing * 16
y = -2

[state a]
type = posset
trigger1 = enemy,var(16) = 51
x = -facing * 240 + (var(1) * facing)
y = -240 + var(0) + var(2)

[state a]
type = posadd
trigger1 = enemy,var(16) > 80
x = 0.1

[state a]
type = SprPriority
trigger1 = enemy,var(16)
value = 54

[State 191, 3]
type = destroyself
triggerall = ishelper
trigger1 = roundstate > 1
trigger2 = root,alive = 0

;下記任意と明記された部分は対応者様側で任意の数値を代入して下さい。
;=========================================================
;ポージング
[state a]
type = changeanim
trigger1 = enemy,anim = 183
value = 4999;任意
persistent = 0

;↓下記changeanimは自由に編集して構いません。
[state a];任意(最後のアニメを繰り返したい、停止したい場合等)
type = Null;changeanim
trigger1 = enemy,anim = 183
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

;---------------------------------------------------------
;VS処理
[state a];カットインアニメのX軸調整(任意)
type = varset
trigger1 = 1
v = 1
value = 120

[state a];カットインアニメのY軸調整(任意)
type = varset
trigger1 = 1
v = 2
value = 110

[state a];任意(カットインアニメがない場合はポートレイトで代用、もしくは対応者様側で他画像指定して下さい)
type = changeanim
trigger1 = enemy,var(16)
value = 13660
persistent = 0

[state a];任意
type = angledraw
trigger1 = enemy,var(16)
scale = 1,1

;===========================================================================
;-| ベガ |------------------------------------------------------------------
[StateDef 100195]; VS iwakick helper
type = S
ctrl = 0
velset = 0,0
anim = 0
sprpriority = 65

[State 191, 2]
type = AssertSpecial
trigger1 = enemy,var(16) < 1000
trigger2 = enemy,var(16) = [10000,1000000]
flag = invisible

[state a]
type = turn
triggerall = enemy,var(16) = 0
trigger1 = root,teamside = 1
trigger1 = facing = -1
trigger2 = root,teamside = 2
trigger2 = facing = 1

[state a]
type = varset
trigger1 = time = 1
v = 1
value = facing

[state a]
type = varadd
trigger1 = enemy,numhelper(18060)
trigger2 = enemy,numhelper(18062)
v = 10
value = 1

[state a]
type = posset
trigger1 = time = 0
y = 0

[state a]
type = varset
trigger1 = time = 0
v = 0
value = floor(screenpos y)
persistent = 0

[state a]
type = varset
trigger1 = time = 1
v = 0
value = 240 - floor(screenpos y)
persistent = 0

[state a]
type = posset
trigger1 = var(10) = 23
x = facing * (-100)
y = -20 + var(0)

;---------------------------------------------------------
;VS処理
[state a]
type = posset
trigger1 = enemy,var(16) > 1000000
x = (-facing * (enemy,var(0))) + (-facing*var(1))
y = var(0) + 240 + var(2)
persistent = 0

[state a]
type = posadd
trigger1 = enemy,var(16) = [1000000,1000010]
x = 1
y = -10

[state a]
type = posadd
trigger1 = enemy,var(16) > 1000010
x = 0.05
y = -0.1

[state a]
type = SprPriority
trigger1 = 1
value = 62

[State 191, 3]
type = destroyself
triggerall = ishelper
trigger1 = roundstate > 1
trigger2 = root,alive = 0
trigger3 = root,stateno = [1,199]
trigger4 = enemy,stateno = 199
trigger5 = enemy,stateno = 192

;下記任意と明記された部分は対応者様側で任意の数値を代入して下さい。
;=========================================================
;ポージング
[state a]
type = changeanim
trigger1 = enemy,var(16) > 1000
value = 4999;任意
persistent = 0

;↓下記changeanimは自由に編集して構いません。
[state a];任意(最後のアニメを繰り返したい、停止したい場合等)
type = Null;changeanim
trigger1 = enemy,var(16) > 1000
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

;---------------------------------------------------
;音声処理
[state a];登場時音声
type = Null;playsnd
trigger1 = enemy,var(16) > 1000
value = 0,0;任意
channel = 1
volume = 200
persistent = 0

[state a];カットイン音声
type = Null;playsnd
trigger1 = enemy,var(16) > 1000000
value = 1200,2; 0,0;任意
channel = 2
volume = 200
persistent = 0

;---------------------------------------------------------
;VS処理
;※SFF画像登録の初期軸が0,0で
;画像サイズが500*500の場合の推奨代入値は
;X = 0
;Y = -(元の画像Yの数値*Scale) - ((元の画像Yの数値/2)*Scale)
;例
;画像サイズ500で[Size]項目のxscaleが0.5の場合
;-(500*0.5) - ((500/2)*0.5)
;結果
;X = 0
;Y = -375 ここから細かい画像位置を調整して下さい

[state a];カットインアニメのX軸調整(任意)
type = varset
trigger1 = 1
v = 1
value = -50

[state a];カットインアニメのY軸調整(任意)
type = varset
trigger1 = 1
v = 2
value = -240

[state a];任意(カットインアニメがない場合はポートレイトで代用、もしくは対応者様側で他画像指定して下さい)
type = changeanim
trigger1 = enemy,var(16) > 10000
value = 13660
persistent = 0

[state a];任意
type = angledraw
trigger1 = enemy,var(16) > 10000
scale = 1,1

;===============================================================================================
;===============================================================================================