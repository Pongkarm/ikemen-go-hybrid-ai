;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; 通常射撃 管理ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / Ｂ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 300]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 300
sprpriority = 2

[State 300, ガード認識]
Type     = AttackDist
Trigger1 = time = 13
Value    = 250

;-------------------------------------------------[霊力消費]

[state 300, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 13
fvar(10) = -220

[state 300, 変数]  ;回復停止
type     = varset
trigger1 = time = 13
fvar(12) = 45

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 13
value    = 100

;-------------------------------------------------[演出]

[State 300, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 13
value      = s200, 0

;-------------------------------------------------[弾幕展開]

[State 300, 弾幕]
type        = Helper
trigger1    = time = 13
name        = "Shot B"
ID          = 10300
postype     = P1
pos         = 0, 0
Stateno     = 10300
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 300, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] Ｂ射撃 / 衝撃波
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10300]
MoveType = A
Physics  = N
Anim     = 10300
SprPriority = 6

[state 10300]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10300, 描画優先順位]
Type = SprPriority
Trigger1 = 1
Value = 6

;-------------------------------------------------[透過処理]

[state 10300, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[各種設定]

[State 10300, 本体に付属]
Type     = BindToroot
trigger1 = !time
pos      = 45, -45

[state 10300, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.7,0.7

;-------------------------------------------------[相殺設定]

[State 10300, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA,AA,AT
time     = 1
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 10300, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(50*root,Fvar(5)),0
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24
ground.velocity     = -4
guard.velocity      = -6
air.velocity        = -4, -7.5
airguard.velocity   = -6, -3
air.fall            = 1
fall.recovertime    = Ceil(35*root,FVar(0)*(1+(0.5*root,var(7)))) + (6000*(root,var(10)>=95))
getpower            = 80, 80
givepower           = Floor(50*root,Fvar(5)), 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit
value          = s0, 2
channel        = 2
Persistent     = 0
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded
value          = s1, 0
channel        = 2
Persistent     = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7030
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -30) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10300, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.92

[State 10300, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 5

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1


;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 0

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10300, ヘルパー消滅]
type     = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,Movetype = H



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ホールドＢ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 305]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 305
sprpriority = 2

[State 300, ガード認識]
Type     = AttackDist
Trigger1 = time = 18
Value    = 280

;-------------------------------------------------[ホールド処理]

[State 305, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 305, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-50
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[霊力消費]

[state 305, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 18
fvar(10) = -220

[state 305, 変数]  ;回復停止
type     = varset
trigger1 = time = 18
fvar(12) = 45

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 18
value    = 100

;-------------------------------------------------[演出]

[State 305, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 18
value      = s200, 1

;-------------------------------------------------[弾幕展開]

[State 305, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot B"
ID          = 10305
postype     = P1
pos         = 0, 0
Stateno     = 10305
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 305, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ホールドＢ射撃 / 衝撃波
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10305]
MoveType = A
Physics  = N
Anim     = 10305
SprPriority = 6

[state 10305]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10305, 描画優先順位]
Type = SprPriority
Trigger1 = 1
Value = 6

;-------------------------------------------------[透過処理]

[state 10305, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[各種設定]

[State 10305, 本体に付属]
Type     = BindToroot
trigger1 = !time
pos      = 50, -50

[state 10305, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 1,1

;-------------------------------------------------[相殺設定]

[State 10305, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1


;-------------------------------------------------[ヒット定義]

[State 10305, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(65*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 5
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24
ground.velocity     = -12, -7.5
guard.velocity      = -12
air.velocity        = -12, -7.5
airguard.velocity   = -8, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(0)*(1+(0.5*root,var(7)))) + (6000*(root,var(10)>=95))
getpower            = 160, 120
givepower           = Floor(65*root,Fvar(5)), 0
Persistent          = 0
ID                  = 8040
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

[State 10305, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit = 1
Value      = 8050 - (10*root,var(7))
Persistent = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7030
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -30) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10305, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.90

[State 10305, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 5

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 3
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 0

;-------------------------------------------------[終了]

[State 10305, ヘルパー消滅]
type     = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,Movetype = H



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ６Ｂ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 320]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 320
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 320, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 16
fvar(10) = -220

[state 320, 変数]  ;回復停止
type     = varset
trigger1 = time = 16
fvar(12) = 45

;-------------------------------------------------[演出]

[State 305, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 16
value      = s200, 2

;-------------------------------------------------[弾幕展開]

[State 320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot 6B"
ID          = 10310
postype     = P1
pos         = 10, -50
Stateno     = 10310
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot 6B"
ID          = 10311
postype     = P1
pos         = 10, -50
Stateno     = 10310
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot 6B"
ID          = 10312
postype     = P1
pos         = 10, -50
Stateno     = 10310
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot 6B"
ID          = 10313
postype     = P1
pos         = 10, -50
Stateno     = 10310
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot 6B"
ID          = 10314
postype     = P1
pos         = 10, -50
Stateno     = 10310
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot 6B"
ID          = 10315
postype     = P1
pos         = 10, -50
Stateno     = 10310
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot 6B"
ID          = 10316
postype     = P1
pos         = 10, -50
Stateno     = 10310
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 320, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ６Ｂ射撃 / クナイ弾
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10310]
MoveType    = A
Physics     = N
Anim        = 10310
SprPriority = 3

[state 10310]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
IgnoreHitPause = 1

;-------------------------------------------------[エフェクト]

[State 10310, 乱数]
type     = Varrandom
trigger1 = 1
v        = 0
range    = 2,10

[State 10310, 変数]
type     = Varset
trigger1 = 1
fvar(0)  = var(2)

[State 10310, 乱数]
type     = Varrandom
trigger1 = 1
v        = 1
range    = -2,2

[state 10310, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10310))||(IsHelper(10311))||(IsHelper(10312))
var(50)    = Ifelse(IsHelper(10310),7330, Ifelse(IsHelper(10311),7331,Ifelse(Ishelper(10312),7332,7320)))

[state 10310, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10313))||(IsHelper(10314))||(IsHelper(10315))||(IsHelper(10316))
var(50)    = Ifelse(IsHelper(10313),7333, Ifelse(IsHelper(10314),7334,Ifelse(Ishelper(10315),7335,7336)))


[State 10310, エフェクト]
type       = Explod
trigger1   = time%6 = 0
anim       = var(50)
postype    = P1
pos        = 0, 0
random     = 20,20
scale      = 1 ,1
vel        = var(1), var(1)
sprpriority = 3

;-------------------------------------------------[アニメ変更(色)]
[state 10310, アニメ変更]
type       = ChangeAnim
triggerAll = time = 0
trigger1   = (IsHelper(10310))||(IsHelper(10311))||(IsHelper(10312))
value      = Ifelse(IsHelper(10310),10310, Ifelse(IsHelper(10311),10311,Ifelse(Ishelper(10312),10312,10310)))

[state 10310, アニメ変更]
type       = ChangeAnim
triggerAll = time = 0
trigger1   = (IsHelper(10313))||(IsHelper(10314))||(IsHelper(10315))||(IsHelper(10316))
value      = Ifelse(IsHelper(10313),10313, Ifelse(IsHelper(10314),10314,Ifelse(Ishelper(10315),10315,10316)))

;-------------------------------------------------[角度設定]

[State 10310, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 10310, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 0.5,0.5

;-------------------------------------------------[速度設定]

[state 10310, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10313)
x	=  7*Cos(0*Pi/180)
y	= -7*Sin(0*Pi/180)

[state 10310, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10312)||IsHelper(10314)
x	=  6.5*ifElse(IsHelper(10312), Cos(-10*Pi/180) , Ifelse(Ishelper(10314), cos(10*Pi/180), 0))
y	= -6.5*ifElse(IsHelper(10312), Sin(-10*Pi/180) , IfElse(IsHelper(10314), Sin(10*Pi/180), 0))

[state 10310, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10311)||IsHelper(10315)
x	=  6*ifElse(IsHelper(10311), Cos(-20*Pi/180) , Ifelse(Ishelper(10315), cos(20*Pi/180), 0))
y	= -6*ifElse(IsHelper(10311), Sin(-20*Pi/180) , IfElse(IsHelper(10315), Sin(20*Pi/180), 0))

[state 10310, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10310)||IsHelper(10316)
x	=  5.5*ifElse(IsHelper(10310), Cos(-30*Pi/180) , Ifelse(Ishelper(10316), cos(30*Pi/180), 0))
y	= -5.5*ifElse(IsHelper(10310), Sin(-30*Pi/180) , IfElse(IsHelper(10316), Sin(30*Pi/180), 0))


[state 10310, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10313)
x	=  3*Cos(0*Pi/180)
y	= -3*Sin(0*Pi/180)

[state 10310, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10312)||IsHelper(10314)
x	=  2.7*ifElse(IsHelper(10312), Cos(-10*Pi/180) , Ifelse(Ishelper(10314), cos(10*Pi/180), 0))
y	= -2.7*ifElse(IsHelper(10312), Sin(-10*Pi/180) , IfElse(IsHelper(10314), Sin(10*Pi/180), 0))

[state 10310, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10311)||IsHelper(10315)
x	=  2.5*ifElse(IsHelper(10311), Cos(-20*Pi/180) , Ifelse(Ishelper(10315), cos(20*Pi/180), 0))
y	= -2.5*ifElse(IsHelper(10311), Sin(-20*Pi/180) , IfElse(IsHelper(10315), Sin(20*Pi/180), 0))

[state 10310, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10310)||IsHelper(10316)
x	=  2.2*ifElse(IsHelper(10310), Cos(-30*Pi/180) , Ifelse(Ishelper(10316), cos(30*Pi/180), 0))
y	= -2.2*ifElse(IsHelper(10310), Sin(-30*Pi/180) , IfElse(IsHelper(10316), Sin(30*Pi/180), 0))

;-------------------------------------------------[相殺設定]

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State a, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
time     = 9999
IgnoreHitPause = 1

[State a, HitOverride]
Type     = HitOverride
Trigger1 = 1
Attr     = SCA,AP,AA,AP,AT
Stateno  = 10311
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 10300, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(10*root,Fvar(5)), 0
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = s7030
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 17
ground.hittime      = 17
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17
ground.velocity     = -6
guard.velocity      = -6
air.velocity        = -5, -3
airguard.velocity   = -5, -3
air.fall            = 1
fall.recovertime    = Ceil(25*root,FVar(0)*(1+(0.5*root,var(7))))
getpower            = 30, 30
givepower           = Floor(10*root,Fvar(5)), 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit
value          = s0, 2
Persistent     = 0
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded
value          = s1, 0
Persistent     = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードサウンド]
[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10305, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.99

[State 10305, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 4

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -27.5
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 0

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10310, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 50
value	 = 10311

[State 10310, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
Trigger1 = MoveContact
Trigger2 = FrontEdgeBodyDist <= -50


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] ６Ｂ射撃クナイ / 消滅
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 10311]
MoveType = I
Anim     = 9999

[State 10311]
type	 = AssertSpecial
trigger1 = 1
flag	 = Noshadow

[State 10311, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA

[State 10311, 透過処理]
type	 = trans
trigger1 = 1
trans	 = add

;-------------------------------------------------[光の粒子]

[State 10311, 変数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = (!time) || (!var(10)&&Time>0)
V        = 10
Range    = -3,3

[State 10311, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 11
Range    = 0,3

[State 10311, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(10) = Ifelse(var(11)=0,0.5, Ifelse(var(11)=1,0.45, Ifelse(var(11)=2,0.4, 0.6)))

[state 10311, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10310))||(IsHelper(10311))||(IsHelper(10312))
var(40)    = Ifelse(IsHelper(10310),7330, Ifelse(IsHelper(10311),7331,Ifelse(Ishelper(10312),7332,7320)))

[state 10311, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10313))||(IsHelper(10314))||(IsHelper(10315))||(IsHelper(10316))
var(40)    = Ifelse(IsHelper(10313),7333, Ifelse(IsHelper(10314),7334,Ifelse(Ishelper(10315),7335,7336)))

[state 10311, 変数];アニメ指定
type       = varset
triggerAll = !time

Trigger1   = var(40) = 0
var(40)    = 7330 + (random%4)

[State 10311, エフェクト]
Type     = Explod
trigger1 = PrevstateNo != 11040
Trigger1 = Time=1
Anim     = var(40)
ID       = 10311
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 10311, エフェクト]
Type     = Explod
trigger1 = PrevstateNo != 11040
Trigger1 = Time=2
Anim     = var(40)
ID       = 10311
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 10311, ヘルパー消滅]
type	 = Destroyself
trigger1 = time >= 3

[State 10311, ヘルパー消滅]
type	 = Destroyself
trigger1 = PrevstateNo = 11040
Trigger1 = !time



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ２Ｂ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 500]
type     = C
movetype = A
physics  = C
velset   = 0,0
ctrl     = 0
anim     = 500
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 500, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 12
fvar(10) = -220

[state 500, 変数]  ;回復停止
type     = varset
trigger1 = time = 12
fvar(12) = 45

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 12
value    = 100

;-------------------------------------------------[演出]

[State 500, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 12
value      = s200, 3

;-------------------------------------------------[弾幕展開]

[State 500, 弾幕]
type        = Helper
trigger1    = time = 12
name        = "Shot 2B"
ID          = 10500
postype     = P1
pos         = 60, 0
Stateno     = 10500
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1


[State 10500, 弾幕]
type        = Helper
trigger1    = time = 12
name        = "Shot 2B+"
ID          = 10501
postype     = P1
pos         = 60, 0
Stateno     = 10501
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 10500, 弾幕]
type        = Helper
trigger1    = time = 12
name        = "Shot 2B+"
ID          = 10502
postype     = P1
pos         = 60, 0
Stateno     = 10502
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 500, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 11
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ２Ｂ射撃 / 美鈴ゲイザー
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10500]
MoveType = A
Physics  = N
Anim     = 10500
SprPriority = 6

[state 10500]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10500, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 5

;-------------------------------------------------[透過処理]

[state 10500, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 10500, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 10500, 変数]
type     = VarAdd
trigger1 = time > 15
var(2)   = 15

;-------------------------------------------------[サイズ設定]

[state 10500, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.75*(1-time*0.05), 0.75*(1+time*0.05)

;-------------------------------------------------[相殺設定]

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA,AA,AT,AP
time     = 1
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 10500, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(65*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 5
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24
ground.velocity     = -2, -8
guard.velocity      = -10
air.velocity        = -2, -8
airguard.velocity   = -8, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(0)*(1+(0.5*root,var(7))))
getpower            = 160, 160
givepower           = Floor(65*root,Fvar(5)), 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7030
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -30) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10500, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.85

[State 10500, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 10500, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 3

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10500, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Time = 22
Trigger2 = Root,Movetype = H



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 美鈴ゲイザー / 半球
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 10501]
type    = A
physics = N
anim    = 10501
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[サイズ設定]
[State 10501, サイズ変更]
type     = AngleDraw
trigger1 = 1
scale    = 0.75*(1+((time)*0.06)),0.75*(1+((time)*0.06))

;-------------------------------------------------[透過設定]
[State 10501, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256-var(0),256

[state 10501, 変数]
type     = VarAdd
trigger1 = 1
v = 0
value = 25

[State 10501, ヘルパー消滅]
type = DestroySelf
trigger1 = Var(0) >= 256
trigger2 = Root,Movetype = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 美鈴ゲイザー / 先端エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 10502]
type    = A
physics = N
anim    = 10502
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[サイズ設定]

[state 10500, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.8*(1-time*0.04), 0.85*(1+time*0.05)

;-------------------------------------------------[透過設定]

[State 10502, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256-var(0),256

[state 10502, 変数]
type     = VarAdd
trigger1 = time > 15
var(0)   = 12

[State 10502, ヘルパー消滅]
type = DestroySelf
trigger1 = Time = 18
trigger2 = Root,Movetype = H










;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / Ｃ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 350]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 350
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 350, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 16
fvar(10) = -220

[state 350, 変数]  ;回復停止
type     = varset
trigger1 = time = 16
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 16
value    = 100

;-------------------------------------------------[演出]

[State 350, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 16
value      = s200, 4

;-------------------------------------------------[弾幕展開]

[State 350, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot C"
ID          = 10350
postype     = P1
pos         = -20, 0
Stateno     = 10350
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 350, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] Ｃ射撃 / イカリング / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10350]
MoveType = A
Physics  = N
SprPriority = 6

[state 10350]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 10350, アニメ変更]
type     = ChangeAnim
trigger1 = !time
value    = IfElse(IsHelper(10350),10350,10750)

[State 10350, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

;-------------------------------------------------[透過処理]

[state 10350, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[state 10350, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.5, 0.5

;-------------------------------------------------[移動速度]

[State 10350, 速度]
Type     = VelSet
Trigger1 = !Time
X        = 12

[State 10350, 速度]
Type     = Veladd
Trigger1 = Vel X >= 2
X        = -0.4

[State 10350, 速度]
Type     = VelSet
Trigger1 = Vel X <= 2
X        = 0.8

;-------------------------------------------------[ステート変更]

[State 10350, 次のステートへ]
Type     = ChangeState
Trigger1 = Time = 1
Value    = 10351


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] Ｃ射撃 / イカリング / 持続
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10351]
MoveType = A
Physics  = N
SprPriority = 6

[state 10351]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10351, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 10351, StateTypeSet]
Type     = StateTypeSet
Trigger1 = Animelem = 59
MoveType = I

;-------------------------------------------------[移動速度]

[State 10351, 速度]
Type     = Veladd
Trigger1 = Vel X >= 2
X        = -0.4

[State 10351, 速度]
Type     = VelSet
Trigger1 = Vel X <= 2
X        = 0.8

;-------------------------------------------------[透過処理]

[state 10351, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 10351, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 10351, 変数];Timeの代わり
type     = VarAdd
trigger1 = 1
var(3)   = 1

[state 10351, 変数]
type     = VarAdd
trigger1 = var(3) > 55 ;time > 55
var(2)   = 15

;-------------------------------------------------[サイズ設定]

[state 10351, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.5, 0.5

;-------------------------------------------------[エフェクト-パターン1]

[State 10351, 乱数] ;速度用
type     = Varrandom
trigger1 = 1
v        = 10
range    = -3, -1

[State 10351, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 50
range    = 0,6

[State 10351, 乱数] ;サイズ用
type     = Varrandom
trigger1 = 1
v        = 20
range    = 0,6

[State 10351, 変数] ;サイズ(大きいの多め)
type     = VarSet
trigger1 = 1
fv       = 21
value    = ifelse(Var(20)!=6, 1, 0.5)

[State 10351, エフェクト]
type       = Explod
trigger1   = (time%2 = 0)  && (AnimElem = 59,<0)
anim       = 7330 + var(50)
postype    = P1
pos        = -30, 0-(random%90)
random     = 10,40
scale      = fvar(21) ,fvar(21)
vel        = var(10), 0
Accel      = 0, 0
sprpriority = 3

;-------------------------------------------------[相殺設定]

[State 10351, 変数] ;相殺強度
type     = Varadd
Trigger1 = !time
var(0)   = 1

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State a, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
time     = 9999
IgnoreHitPause = 1

[State a, HitOverride]
Type     = HitOverride
Trigger1 = Var(0) < 10
Attr     = SCA,AP,AA,AP,AT
Stateno  = 10351
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time
trigger1 = var(4) := 0
trigger1 = var(5) := 0
Persistent = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = VarAdd
Trigger1       = MoveContact=1
var(4)         = 1
Persistent     = 1
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(5)   = 4

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(5) > 0
var(5)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(4) < 3
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 10351, HitDef]
type                = HitDef
trigger1            = (var(4) < 3) && (var(5)<=0)
trigger1            = (MoveType = A) && (AnimElem = 59,<0)
attr                = A, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(25*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 1, 4
sparkno             = -1
sparkxy             = -30, -20
guard.sparkno       = -1
hitsound            = -1
guardsound          = -1
ground.slidetime    = 17 + ((p2movetype=A)*7)
ground.hittime      = 17 + ((p2movetype=A)*7)
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17 + ((p2movetype=A)*7)
ground.velocity     = -1.5, -8
guard.velocity      = -8
air.velocity        = -1.5, -8
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(30*root,FVar(0)*(1+(0.5*(p2movetype=A))))
getpower            = 60, 60
givepower           = Floor(25*root,Fvar(5)), 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
value          = s0, 5
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded = 1
value          = s1, 0
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit = 1
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7035
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -50, -40) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

[State a]
Type     = Helper
Trigger1 = MoveGuarded = 1
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

;-------------------------------------------------[補正]

[State 10350, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.95

[State 10350, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 10350, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
var(10)        = 5

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -55
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, 変数]
type     = Varset
trigger1 = P2Movetype = A
var(7)   = 1

[State a, 攻撃力補正] 
type     = AttackMulSet 
trigger1 = 1
value    = 1.0+(0.3*(var(7)=1))

[State a, エフェクト]
Type     = Helper
Trigger1 = var(7) = 1
Trigger1 = MoveHit
trigger1 = enemynear,movetype = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0, -50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a, 変数]
type     = Varset
trigger1 = P2Movetype != A
var(7)   = 0

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 3

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10350, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Animtime = 0
Trigger2 = Root,Movetype = H
Trigger3 = FrontEdgeBodyDist <= -50
trigger4 = var(4) >= 3
trigger5 = var(0) > 9




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ホールドＣ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 355]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 355
sprpriority = 2

;-------------------------------------------------[ホールド処理]

[State 355, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 355, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-50
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[霊力消費]

[state 355, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 23
fvar(10) = -220

[state 355, 変数]  ;回復停止
type     = varset
trigger1 = time = 23
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 23
value    = 100

;-------------------------------------------------[演出]

[State 355, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 23
value      = s200, 4

;-------------------------------------------------[弾幕展開]

[State 355, 弾幕]
type        = Helper
trigger1    = time = 23
name        = "Shot HC"
ID          = 10355
postype     = P1
pos         = -20, 0
Stateno     = 10355
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 355, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ホールドＣ射撃 / ハイパーイカリング / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10355]
MoveType = A
Physics  = N
SprPriority = 6

[state 10355]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10355, アニメ変更]
type     = ChangeAnim
trigger1 = !time && !var(0)
value    = IfElse(Ishelper(10355),10355,10755)

[State 10355, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

;-------------------------------------------------[透過処理]

[state 10355, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[state 10355, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.75, 0.75

;-------------------------------------------------[移動速度]

[State 10355, 速度]
Type     = VelSet
Trigger1 = !Time
X        = 12

[State 10355, 速度]
Type     = Veladd
Trigger1 = Vel X >= 2
X        = -0.35

[State 10355, 速度]
Type     = VelSet
Trigger1 = Vel X <= 2
X        = 0.8

;-------------------------------------------------[ステート変更]

[State 10355, 次のステートへ]
Type     = ChangeState
Trigger1 = Time = 1
Value    = 10356


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ホールドＣ射撃 / ハイパーイカリング / 持続
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10356]
MoveType = A
Physics  = N
SprPriority = 6

[state 10356]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10356, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 10356, StateTypeSet]
Type     = StateTypeSet
Trigger1 = Animelem = 59
MoveType = I

;-------------------------------------------------[移動速度]

[State 10356, 速度]
Type     = Veladd
Trigger1 = Vel X >= 2
X        = -0.35

[State 10356, 速度]
Type     = VelSet
Trigger1 = Vel X <= 2
X        = 0.8

;-------------------------------------------------[透過処理]

[state 10356, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 10356, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 10356, 変数];Timeの代わり
type     = VarAdd
trigger1 = 1
var(3)   = 1

[state 10356, 変数]
type     = VarAdd
trigger1 = var(3) > 55 ;time > 55
var(2)   = 15

;-------------------------------------------------[サイズ設定]

[state 10355, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.75, 0.75

;-------------------------------------------------[エフェクト-パターン1]

[State 10355, 乱数] ;速度用
type     = Varrandom
trigger1 = 1
v        = 10
range    = -3, -1

[State 10310, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 50
range    = 0,6

[State 10355, 乱数] ;サイズ用
type     = Varrandom
trigger1 = 1
v        = 20
range    = 0,6

[State 10355, 変数] ;サイズ(大きいの多め)
type     = VarSet
trigger1 = 1
fv       = 21
value    = ifelse(Var(20)!=6, 1, 0.5)

[State 10355, エフェクト]
type       = Explod
trigger1   = (time%3 = 0)  && (AnimElem = 59,<0)
anim       = 7320 + var(50)
postype    = P1
pos        = -40, -20-(random%90)
random     = 10,40
scale      = fvar(21) ,fvar(21)
vel        = var(10), 0
Accel      = 0, 0
sprpriority = 3

[State 10355, エフェクト(残像)]
type       = Explod
trigger1   = (time%6 = 0)  && (AnimElem = 59,<0)
anim       = IfElse(Ishelper(10355),10357,10757)
postype    = P1
pos        = -20, 0
random     = 0,0
scale      = 0.75 , 0.75
vel        = -2, 0
Accel      = 0, 0
sprpriority = 3

;-------------------------------------------------[相殺設定]

[State 10356, 変数] ;相殺強度
type     = Varadd
Trigger1 = !time
var(0)   = 1

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State a, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
time     = 9999
IgnoreHitPause = 1

[State a, HitOverride]
Type     = HitOverride
Trigger1 = Var(10) < 10
Attr     = SCA,AP,AA,AP,AT
Stateno  = 10356
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time
trigger1 = var(4) := 0
trigger1 = var(5) := 0
Persistent = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = Varadd
Trigger1       = MoveContact=1
var(4)         = 1
Persistent     = 1
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(5)   = 4

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(5) > 0
var(5)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(4) < 3
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 10356, HitDef]
type                = HitDef
trigger1            = (var(4) < 3) && (var(5)<=0)
trigger1            = (MoveType = A) && (AnimElem = 59,<0)
attr                = A, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(25*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 1, 4
sparkno             = -1
sparkxy             = -30, -20
guard.sparkno       = -1
hitsound            = -1
guardsound          = -1
ground.slidetime    = 17 + ((p2movetype=A)*7)
ground.hittime      = 17 + ((p2movetype=A)*7)
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17 + ((p2movetype=A)*7)
ground.velocity     = -1.5, -8.75
guard.velocity      = -8
air.velocity        = -1.5, -8.75
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(30*root,FVar(0)*(1+(0.5*P2Movetype=A)))
getpower            = 60, 60
givepower           = Floor(25*root,Fvar(5)), 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
value          = s0, 5
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded = 1
value          = s1, 0
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit = 1
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7035
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -50, -40) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

[State a]
Type     = Helper
Trigger1 = MoveGuarded = 1
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

;-------------------------------------------------[補正]

[State 10356, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.95

[State 10356, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 10356, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
var(10)        = 5

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -55
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, 変数]
type     = Varset
trigger1 = P2Movetype = A
var(7)   = 1

[State a, 攻撃力補正] 
type     = AttackMulSet 
trigger1 = 1
value    = 1.0+(0.3*(var(7)=1))

[State a, エフェクト]
Type     = Helper
Trigger1 = var(7) = 1
Trigger1 = MoveHit
trigger1 = enemynear,movetype = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0, -50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a, 変数]
type     = Varset
trigger1 = P2Movetype != A
var(7)   = 0

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 3

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10356, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Animtime = 0
Trigger2 = Root,Movetype = H
Trigger3 = FrontEdgeBodyDist <= -50
trigger4 = var(4) >= 3
trigger5 = var(0) > 9





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ６Ｃ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 360]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 360
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 360, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 17
fvar(10) = -220

[state 360, 変数]  ;回復停止
type     = varset
trigger1 = time = 17
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 17
value    = 100

;-------------------------------------------------[演出]

[State 360, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 17
value      = s200, 5

;-------------------------------------------------[弾幕展開]

[State 360, 弾幕]
type        = Helper
trigger1    = time = 17
name        = "Shot 6C"
ID          = 10360
postype     = P1
pos         = 30, -50
Stateno     = 10360
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 360, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ホールド６Ｃ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 365]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 365
sprpriority = 2

;-------------------------------------------------[ホールド処理]

[State 365, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 365, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-50
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[霊力消費]

[state 365, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 26
fvar(10) = -220

[state 365, 変数]  ;回復停止
type     = varset
trigger1 = time = 26
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 26
value    = 100

;-------------------------------------------------[演出]

[State 365, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 17
value      = s200, 5

;-------------------------------------------------[弾幕展開]

[State 365, 弾幕]
type        = Helper
trigger1    = time = 26
name        = "Shot H6C"
ID          = 10365
postype     = P1
pos         = 30, -50
Stateno     = 10360
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 365, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ６Ｃ射撃 / 波動拳 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10360]
MoveType = A
Physics  = N
Anim     = 10360
SprPriority = 6

[state 10360]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
flag2    = invisible

[state 10360, 透過]
type     = trans
trigger1 = 1
trans    = add

;-------------------------------------------------[演出]

[State 10360, 残像用サイズ] ;通常版
Type     = AngleDraw
Trigger1 = IsHelper(10360)||IsHelper(10760)
Scale    = 1, 0.7

[State 10360, 残像用サイズ] ;ホールド版
Type     = AngleDraw
Trigger1 = IsHelper(10365)||IsHelper(10765)
Scale    = 1.5, 0.5


[State 10360, 残像]
Type          = AfterImage
Trigger1      = !Time
Trigger1      = IsHelper(10360)||IsHelper(10760)
Time          = -1					;残像の時間
Length        = 15					;履歴保存数
TimeGap       = 1					;履歴保存間隔
FrameGap      = 2					;履歴表示間隔
PalContrast   = 128,128,255
PalBright     = 0,0,0
PalPostBright = 0,0,0
PalAdd        = 0,0,0
PalMul        = 0.9,0.9,0.9
Trans         = Add

[State 10360, 残像]
Type          = AfterImage
Trigger1      = !Time
Trigger1      = IsHelper(10365)||IsHelper(10765)
Time          = -1					;残像の時間
Length        = 5					;履歴保存数
TimeGap       = 1					;履歴保存間隔
FrameGap      = 2					;履歴表示間隔
PalContrast   = 128,128,255
PalBright     = 0,0,0
PalPostBright = 0,0,0
PalAdd        = 0,0,0
PalMul        = 0.9,0.9,0.9
Trans         = Add

[state 10360, 変数] ;三角関数用
type     = Varset
trigger1 = !Time
var(2)   = 0

[state 10360, 変数] ;三角関数用
type = Varadd
trigger1 = 1
var(2)   = 6

[State 10360, エフェクト]
Type        = Explod
Trigger1    = 1
Anim        = 10360
ID          = 10360
postype     = P1
pos         = 0, 0
Scale       = 1.05-0.15*Cos(Var(2)),1.25-0.05*Cos(Var(2))
RemoveTime  = 1
SprPriority = 6

[State 10360, エフェクト]
Type        = Explod
Trigger1    = 1
Anim        = 10362
ID          = 10362
postype     = P1
pos         = 0, 0
Scale       = 0.5-0.1*Sin(Var(2)/20),0.5-0.1*Sin(Var(2)/20)
RemoveTime  = 1
Trans       = AddAlpha
Alpha       = 128,256
SprPriority = 3

[State 10360, エフェクト]
Type     = Helper
Trigger1 = Time%3=0 && Time <= 120
Name     = "Effect"
Stateno  = 10362
ID       = 10362
Pos      = 0,0
PosType  = P1
OwnPal   = 1

;-------------------------------------------------[速度]

[State 10360, 速度]  ;通常版
type     = VelSet
trigger1 = !Time
trigger1 = IsHelper(10360)||IsHelper(10760)
X        = 4

[State 10360, 速度]  ;ホールド版
type     = VelSet
trigger1 = !Time
trigger1 = IsHelper(10365)||IsHelper(10765)
X        = 7

[State 10360, 速度]  ;方向上方修正
type     = VelAdd
trigger1 = time > 10
trigger1 = P2BodyDist Y < 50
trigger1 = Vel Y >= -4
Y        = -0.2 - (0.05*(IsHelper(10365)||IsHelper(10765)))

[State 10360, 速度]  ;方向下方修正
type     = VelAdd
trigger1 = time > 10
trigger1 = P2BodyDist Y > 50
trigger1 = Vel Y <= 4
Y        = 0.2 + (0.05*(IsHelper(10365)||IsHelper(10765)))

;-------------------------------------------------[相殺設定]

[State 10360, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 10360, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 1
value	 = 10361


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ６Ｃ射撃 / 波動拳 / 追尾
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10361]
MoveType = A
Physics  = N
SprPriority = 6

[state 10361]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
flag2    = invisible

[state 10361, 透過]
type     = trans
trigger1 = 1
trans    = add

;-------------------------------------------------[演出]

[State 10361, 残像用サイズ] ;通常版
Type     = AngleDraw
Trigger1 = IsHelper(10360)||IsHelper(10760)
Scale    = 1, 0.7

[State 10361, 残像用サイズ] ;ホールド版
Type     = AngleDraw
Trigger1 = IsHelper(10365)||IsHelper(10765)
Scale    = 1.5, 0.5


[State 10361, 残像]
Type          = AfterImage
Trigger1      = !Time
Trigger1      = IsHelper(10360)||IsHelper(10760)
Time          = -1					;残像の時間
Length        = 15					;履歴保存数
TimeGap       = 1					;履歴保存間隔
FrameGap      = 2					;履歴表示間隔
PalContrast   = 128,128,255
PalBright     = 0,0,0
PalPostBright = 0,0,0
PalAdd        = 0,0,0
PalMul        = 0.9,0.9,0.9
Trans         = Add

[State 10361, 残像]
Type          = AfterImage
Trigger1      = !Time
Trigger1      = IsHelper(10365)||IsHelper(10765)
Time          = -1					;残像の時間
Length        = 5					;履歴保存数
TimeGap       = 1					;履歴保存間隔
FrameGap      = 2					;履歴表示間隔
PalContrast   = 128,128,255
PalBright     = 0,0,0
PalPostBright = 0,0,0
PalAdd        = 0,0,0
PalMul        = 0.9,0.9,0.9
Trans         = Add

[state 10361, 変数] ;三角関数用
type     = Varset
trigger1 = !Time
var(2)   = 0

[state 10361, 変数] ;三角関数用
type = Varadd
trigger1 = 1
var(2)   = 6

[State 10361, エフェクト]
Type        = Explod
Trigger1    = 1
Anim        = 10360
ID          = 10360
postype     = P1
pos         = 0, 0
Scale       = 1.05-0.15*Cos(Var(2)),1.25-0.05*Cos(Var(2))
RemoveTime  = 1
SprPriority = 6

[State 10361, エフェクト]
Type        = Explod
Trigger1    = 1
Anim        = 10362
ID          = 10362
postype     = P1
pos         = 0, 0
Scale       = 0.5-0.1*Sin(Var(2)/20),0.5-0.1*Sin(Var(2)/20)
RemoveTime  = 1
Trans       = AddAlpha
Alpha       = 128,256
SprPriority = 3

[State 10361, エフェクト]
Type     = Helper
Trigger1 = Time%3=0 && Time <= 120
Name     = "Effect"
Stateno  = 10362
ID       = 10362
Pos      = 0,0
PosType  = P1
OwnPal   = 1

;-------------------------------------------------[速度]

[State 10361, 速度]  ;方向上方修正
type     = VelAdd
trigger1 = time > 9
trigger1 = P2BodyDist Y < 50
trigger1 = Vel Y >= -4
Y        = -0.2 - (0.05*(IsHelper(10365)||IsHelper(10765)))

[State 10361, 速度]  ;方向下方修正
type     = VelAdd
trigger1 = time > 9
trigger1 = P2BodyDist Y > 50
trigger1 = Vel Y <= 4
Y        = 0.2 + (0.05*(IsHelper(10365)||IsHelper(10765)))

;-------------------------------------------------[相殺設定]

[State 10361, 変数] ;相殺強度
type     = Varadd
Trigger1 = !time
var(0)   = 1

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State a, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
time     = 9999
IgnoreHitPause = 1

[State a, HitOverride]
Type     = HitOverride
Trigger1 = Var(0) < 6
Attr     = SCA,AP,AA,AP,AT
Stateno  = 10361
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time
trigger1 = var(4) := 0
trigger1 = var(5) := 0
Persistent = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = VarAdd
Trigger1       = MoveContact=1
var(4)         = 1
Persistent     = 1
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(5)   = 4

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(5) > 0
var(5)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(4) < 3
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 10361, HitDef]
type                = HitDef
trigger1            = (var(4) < 3) && (var(5)<=0)
trigger1            = MoveType = A
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(30*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 1, 4
sparkno             = -1
sparkxy             = -10, -20
guard.sparkno       = -1
hitsound            = -1
guardsound          = -1
ground.slidetime    = 17 + ((p2movetype=A)*7)
ground.hittime      = 17 + ((p2movetype=A)*7)
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17 + ((p2movetype=A)*7)
ground.velocity     = -6.25, -6.25
guard.velocity      = -8
air.velocity        = -6.25, -6.25
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(35*root,FVar(0)*(1+(0.5*(p2movetype=A))))
getpower            = 60, 60
givepower           = Floor(30*root,Fvar(5)), 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
value          = s0, 8
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded = 1
value          = s1, 0
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit = 1
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7035
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -50, -40) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

[State a]
Type     = Helper
Trigger1 = MoveGuarded = 1
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

;-------------------------------------------------[補正]

[State 10350, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.95

[State 10350, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 10350, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
var(10)        = 10

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -55
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, 変数]
type     = Varset
trigger1 = P2Movetype = A
var(7)   = 1

[State a, 攻撃力補正] 
type     = AttackMulSet 
trigger1 = 1
value    = 1.0+(0.3*(var(7)=1))

[State a, エフェクト]
Type     = Helper
Trigger1 = var(7) = 1
Trigger1 = MoveHit
trigger1 = enemynear,movetype = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0, -50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a, 変数]
type     = Varset
trigger1 = P2Movetype != A
var(7)   = 0

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 3

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10361, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 100
trigger2 = var(0) > 5
trigger3 = var(4) >= 3
value	 = 10363

[State 10361, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
;Trigger1 = MoveContact
Trigger1 = FrontEdgeBodyDist <= -50
Trigger2 = Root,Movetype = H



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 波動拳 / オーラ (のようなもの)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 10362]
MoveType    = I
Physics     = N
Anim        = 10361
SprPriority = 2

[State 10362, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 10362, 位置]
type     = PosAdd
trigger1 = !Time
X        = 15

;--------------------------------------------------[透過]

[state 10362, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 10362, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(10),256-Var(10),256-Var(10)
add      = -(var(10)),-(var(10)),-(var(10))
color    = 256

[state 10362, 変数]
type      = VarAdd
trigger1  = 1
var(10)   = 15

;---------------------------------------------------[サイズ]

[State 433, 変数]  ;Xサイズ用
Type     = VarAdd
Trigger1 = 1
fvar(0)  = 0.05

[State 10362, 乱数] ;Yサイズ用
Type     = VarRandom
Trigger1 = !Time
V        = 2
Range    = 0,250

[State 10362, 変数] ;Yサイズ用
Type     = VarSet
Trigger1 = !Time
fvar(1)  = Var(2)*0.001

[State 10362, 乱数] ;Yサイズ用
Type     = VarAdd
Trigger1 = 1
FV       = 1
Value    = 0.025

[State 10362, 角度]
Type     = AngleSet
Trigger1 = !Time
Value    = 0+Random%359

[State 10362, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = FVar(0), FVar(1)

;-------------------------------------------------[終了]

[State 10362, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Var(10) >= 255 



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ６Ｃ射撃 / 波動拳 / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10363]
MoveType = A
Physics  = N
Anim     = 10363
SprPriority = 5

[state 10363]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10363, 残像] ;消去
Type     = AfterImage
Trigger1 = !Time
Time     = 0

;-------------------------------------------------[演出]

[State 10363, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.5+(time*0.15), 0.5+(time*0.15)

[State 10363, 変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 10363, 変数]
type     = VarAdd
trigger1 = Time
var(2)   = 16

[state 10363, 透過]
type     = trans
trigger1 = 1
trans    = addalpha
Alpha    = 256, 256

[State 10363, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[State 10363, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = var(2) > 255



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ２Ｃ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 550]
type     = C
movetype = A
physics  = N
velset   = 0,0
ctrl     = 0
anim     = 550
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 550, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 17
fvar(10) = -220

[state 550, 変数]  ;回復停止
type     = varset
trigger1 = time = 17
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 17
value    = 100

;-------------------------------------------------[移動]

[State 550, 速度]
Type     = VelSet
Trigger1 = AnimElem = 3
X        = 3
Y        =-6

[State 550, 速度]
Type     = Veladd
Trigger1 = AnimElem = 6,>=0
Trigger1 = Vel X >= 2
Trigger1 = AnimElemtime(15) < 0
X        = -0.4 * Cos(30*Pi/180)
Y        =  0.4 * Sin(30*Pi/180)

[State 550, 速度]
Type     = VelSet
Trigger1 = AnimElem = 6,>=0
Trigger1 = Vel X <= 2
Trigger1 = AnimElemtime(15) < 0
X        = 2 * Cos(30*Pi/180)
Y        =-2 * Sin(30*Pi/180)

[State 550, 空中判定]
Type      = StateTypeSet
Trigger1  = AnimElem = 3,>= 0
StateType = A

[State 550, 速度]
Type     = VelSet
Trigger1 = StateType = A
Trigger1 = AnimElem = 15
X        = 1

[State 550, 重力加速度]
Type     = VelAdd
Trigger1 = StateType = A
Trigger1 = AnimElem = 15,>= 0
Y        = 0.425

;-------------------------------------------------[演出]

[State 550, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 17
value      = s200, 5

;-------------------------------------------------[弾幕展開]

[State 550, 弾幕]
type        = Helper
trigger1    = time = 17
name        = "Shot 2C"
ID          = 10550
postype     = P1
pos         = 30, -50
Stateno     = 10550
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 550, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 15
value    = 1

[State 550, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 551
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; ２Ｃ / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 551]
Type    = S
Physics = S
velset  = 0,0
Anim    = 551
ctrl    = 0

[State 551, 接地]
type     = PosSet
trigger1 = !Time
Y        = 0

[State 551, 効果音]
type     = PlaySnd
trigger1 = Time = 0
value    = s52,0

[State 551, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ２Ｃ射撃 / イカリング / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10550]
MoveType = A
Physics  = N
SprPriority = 6

[state 10550]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10550, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 10550, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 10750

;-------------------------------------------------[透過処理]

[state 10550, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[state 10550, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.5, 0.5

;-------------------------------------------------[移動速度]

[State 10550, 速度]
Type     = VelSet
Trigger1 = !Time && !var(0)
X        = 8 * Cos(30*Pi/180)
Y        =-8 * Sin(30*Pi/180)

[State 10550, 速度]
Type     = Veladd
Trigger1 = Vel X >= 2
X        = -0.4 * Cos(30*Pi/180)
Y        =  0.4 * Sin(30*Pi/180)

[State 10550, 速度]
Type     = VelSet
Trigger1 = Vel X <= 2
X        = 0.8 * Cos(30*Pi/180)
Y        =-0.8 * Sin(30*Pi/180)

;-------------------------------------------------[ステート変更]

[State 10350, 次のステートへ]
Type     = ChangeState
Trigger1 = Time = 1
Value    = 10551



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ２Ｃ射撃 / イカリング / 持続
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10551]
MoveType = A
Physics  = N
SprPriority = 6

[state 10551]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10551, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 10551, StateTypeSet]
Type     = StateTypeSet
Trigger1 = Animelem = 59
MoveType = I

;-------------------------------------------------[移動速度]

[State 10551, 速度]
Type     = Veladd
Trigger1 = Vel X >= 2
X        = -0.4 * Cos(30*Pi/180)
Y        =  0.4 * Sin(30*Pi/180)

[State 10551, 速度]
Type     = VelSet
Trigger1 = Vel X <= 2
X        = 0.8 * Cos(30*Pi/180)
Y        =-0.8 * Sin(30*Pi/180)

;-------------------------------------------------[透過処理]

[state 10551, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 10551, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 10551, 変数];Timeの代わり
type     = VarAdd
trigger1 = 1
var(3)   = 1

[state 10551, 変数]
type     = VarAdd
trigger1 = var(3) > 55 ;time > 55
var(2)   = 15

;-------------------------------------------------[サイズ設定]

[state 10551, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.5, 0.5

;-------------------------------------------------[エフェクト-パターン1]

[State 10551, 乱数] ;速度用
type     = Varrandom
trigger1 = 1
v        = 10
range    = -3, -1

[State 10551, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 50
range    = 0,6

[State 10551, 乱数] ;サイズ用
type     = Varrandom
trigger1 = 1
v        = 20
range    = 0,6

[State 10551, 変数] ;サイズ(大きいの多め)
type     = VarSet
trigger1 = 1
fv       = 21
value    = ifelse(Var(20)!=6, 1, 0.5)

[State 10551, エフェクト]
type       = Explod
trigger1   = (time%2 = 0)  && (AnimElem = 59,<0)
anim       = 7330 + var(50)
postype    = P1
pos        = -30, 0-(random%90)
random     = 10,40
scale      = fvar(21) ,fvar(21)
vel        = var(10), 2
Accel      = 0, 0
sprpriority = 3

;-------------------------------------------------[相殺設定]

[State 10551, 変数] ;相殺強度
type     = Varadd
Trigger1 = !time
var(0)   = 1

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State a, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
time     = 9999
IgnoreHitPause = 1

[State a, HitOverride]
Type     = HitOverride
Trigger1 = Var(0) < 10
Attr     = SCA,AP,AA,AP,AT
Stateno  = 10551
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time
trigger1 = var(4) := 0
trigger1 = var(5) := 0
Persistent = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = VarAdd
Trigger1       = MoveContact=1
var(4)         = 1
Persistent     = 1
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(5)   = 3

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(5) > 0
var(5)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(4) < 3
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 10550, HitDef]
type                = HitDef
trigger1            = (var(4) < 3) && (var(5)<=0)
trigger1            = (MoveType = A) && (AnimElem = 59,<0)
attr                = A, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(25*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 1, 4
sparkno             = -1
sparkxy             = -30, -20
guard.sparkno       = -1
hitsound            = -1
guardsound          = -1
ground.slidetime    = 17 + ((p2movetype=A)*7)
ground.hittime      = 17 + ((p2movetype=A)*7)
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17 + ((p2movetype=A)*7)
ground.velocity     = -1.5, -8.75
guard.velocity      = -8
air.velocity        = -1.5, -8.75
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(30*root,FVar(0)*(1+(0.5*P2Movetype=A)))
getpower            = 60, 60
givepower           = Floor(25*root,Fvar(5)), 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
value          = s0, 5
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded = 1
value          = s1, 0
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit = 1
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7035
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -50, -40) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

[State a]
Type     = Helper
Trigger1 = MoveGuarded = 1
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 1

;-------------------------------------------------[補正]

[State 10551, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.95

[State 10551, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 10551, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
var(10)        = 5

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -55
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 1
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, 変数]
type     = Varset
trigger1 = P2Movetype = A
var(7)   = 1

[State a, 攻撃力補正] 
type     = AttackMulSet 
trigger1 = var(7)=1
value    = 1.0+(P2Movetype=A*0.3)

[State a, エフェクト]
Type     = Helper
Trigger1 = var(7) = 1
Trigger1 = MoveHit
trigger1 = enemynear,movetype = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0, -50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a, 変数]
type     = Varset
trigger1 = P2Movetype != A
var(7)   = 0

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 3

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10550, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Animtime = 0
Trigger2 = Root,Movetype = H
Trigger3 = FrontEdgeBodyDist <= -50
trigger4 = var(4) >= 3
trigger5 = var(0) > 9








;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / ＪＢ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 700]
type     = A
movetype = A
physics  = A
ctrl     = 0
anim     = 700
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 700, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 13
fvar(10) = -220

[state 700, 変数]  ;回復停止
type     = varset
trigger1 = time = 13
fvar(12) = 45

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 13
value    = 100

;-------------------------------------------------[演出]

[State 700, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 13
value      = s200, 0

;-------------------------------------------------[移動]

[State 700, 速度]
type      = Velset
trigger1  = time = 13
X         = -3
Y         = -4

;-------------------------------------------------[弾幕展開]

[State 700, 弾幕]
type        = Helper
trigger1    = time = 13
name        = "Shot JB"
ID          = 10700
postype     = P1
pos         = 0, 0
Stateno     = 10700
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 700, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 14
value    = 1

[State 700, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ＪＢ射撃 / 衝撃波
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10700]
MoveType = A
Physics  = N
Anim     = 10700
SprPriority = 6

[state 10700]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10700, 描画優先順位]
Type = SprPriority
Trigger1 = 1
Value = 6

;-------------------------------------------------[透過処理]

[state 10700, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[各種設定]

[State 10700, 本体に付属]
Type     = BindToroot
trigger1 = !time
pos      = 45, -45

[state 10700, 設定反映]
type     = AngleDraw
trigger1 = 1
value    = -20
Scale	 = 0.7,0.7

;-------------------------------------------------[相殺設定]

[State 10700, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA,AA,AT
time     = 1
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 10700, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = A, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(50*root,Fvar(5)),0
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 24 
ground.hittime      = 24 
guard.slidetime     = 21 
guard.hittime       = 21 
air.hittime         = 24 
ground.velocity     = -4
guard.velocity      = -5
air.velocity        = -4, -7.5
airguard.velocity   = -5, -3
air.fall            = 1
fall.recovertime    = Ceil(35*root,FVar(0)*(1+(0.5*P2Movetype=A)))
getpower            = 80, 80
givepower           = Floor(50*root,Fvar(5)), 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit
value          = s0, 2
Persistent     = 0
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded
value          = s1, 0
Persistent     = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7030
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -30) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10700, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.92

[State 10700, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 5

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 0

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 10700, ヘルパー消滅]
type     = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,Movetype = H





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / ホールドＪＢ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 705]
type     = A
movetype = A
physics  = A
ctrl     = 0
anim     = 705
sprpriority = 2

;-------------------------------------------------[ホールド処理]

[State 705, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 705, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-50
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[霊力消費]

[state 705, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 18
fvar(10) = -220

[state 705, 変数]  ;回復停止
type     = varset
trigger1 = time = 18
fvar(12) = 45

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 18
value    = 100

;-------------------------------------------------[演出]

[State 705, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 18
value      = s200, 1

;-------------------------------------------------[移動]

[State 705, 速度]
type      = Velset
trigger1  = time = 18
X         = -3
Y         = -4

;-------------------------------------------------[弾幕展開]

[State 705, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot JB"
ID          = 10705
postype     = P1
pos         = 0, 0
Stateno     = 10705
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 705, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 12
value    = 1

[State 705, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] ホールドＪＢ射撃 / 衝撃波
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10705]
MoveType = A
Physics  = N
Anim     = 10705
SprPriority = 6

[state 10705]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 10705, 描画優先順位]
Type = SprPriority
Trigger1 = 1
Value = 6

;-------------------------------------------------[透過処理]

[state 10705, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[各種設定]

[State 10705, 本体に付属]
Type     = BindToroot
trigger1 = !time
pos      = 50, -50

[state 10705, 設定反映]
type     = AngleDraw
trigger1 = 1
value    = -20
Scale	 = 1,1

;-------------------------------------------------[相殺設定]

[State 10705, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 10705, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(65*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 5
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24
ground.velocity     = -12, -7.5
guard.velocity      = -10
air.velocity        = -12, -7.5
airguard.velocity   = -8, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(0)*(1+(0.5*P2Movetype=A))) + (6000*(root,var(10)>=60))
getpower            = 160, 160
givepower           = Floor(65*root,Fvar(5)), 0
Persistent          = 0
ID                  = 8040
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

[State 10705, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit = 1
Value      = 8050 - (10*root,var(7))
Persistent = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7030
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -30) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10705, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.90

[State 10705, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 5

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 0

;-------------------------------------------------[終了]

[State 10705, ヘルパー消滅]
type     = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,Movetype = H




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / Ｊ６Ｂ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 720]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 720
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 720, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 18
fvar(10) = -220

[state 720, 変数]  ;回復停止
type     = varset
trigger1 = time = 18
fvar(12) = 45

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 18
value    = 100

;-------------------------------------------------[演出]

[State 720, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 18
value      = s200, 2

;-------------------------------------------------[移動]

[state 720, 速度]
type     = Velmul
trigger1 = !time
X        = 0.1
Y        = 0.1

[State 720, 重力加速]
type     = VelAdd
trigger1 = Animelem = 10, >=0
Y        = 0.25

;-------------------------------------------------[弾幕展開]

[State 720, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J6B"
ID          = 10710
postype     = P1
pos         = 10, -50
Stateno     = 10710
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 720, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J6B"
ID          = 10711
postype     = P1
pos         = 10, -50
Stateno     = 10710
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 720, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J6B"
ID          = 10712
postype     = P1
pos         = 10, -50
Stateno     = 10710
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 720, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J6B"
ID          = 10713
postype     = P1
pos         = 10, -50
Stateno     = 10710
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 720, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J6B"
ID          = 10714
postype     = P1
pos         = 10, -50
Stateno     = 10710
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 720, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J6B"
ID          = 10715
postype     = P1
pos         = 10, -50
Stateno     = 10710
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 720, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J6B"
ID          = 10716
postype     = P1
pos         = 10, -50
Stateno     = 10710
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 720, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 10
value    = 1

[State 720, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] Ｊ６Ｂ射撃 / クナイ弾
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10710]
MoveType    = A
Physics     = N
Anim        = 10310
SprPriority = 3

[state 10710]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
IgnoreHitPause = 1

;-------------------------------------------------[エフェクト]

[State 10710, 乱数]
type     = Varrandom
trigger1 = 1
v        = 0
range    = 2,10

[State 10710, 変数]
type     = Varset
trigger1 = 1
fvar(0)  = var(2)

[State 10710, 乱数]
type     = Varrandom
trigger1 = 1
v        = 1
range    = -2,2

[state 10710, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10710))||(IsHelper(10711))||(IsHelper(10712))
var(50)    = Ifelse(IsHelper(10710),7330, Ifelse(IsHelper(10711),7331,Ifelse(Ishelper(10712),7332,7320)))

[state 10710, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10713))||(IsHelper(10714))||(IsHelper(10715))||(IsHelper(10716))
var(50)    = Ifelse(IsHelper(10713),7333, Ifelse(IsHelper(10714),7334,Ifelse(Ishelper(10715),7335,7336)))


[State 10710, エフェクト]
type       = Explod
trigger1   = time%6 = 0
anim       = var(50)
postype    = P1
pos        = 0, 0
random     = 20,20
scale      = 1 ,1
vel        = var(1), var(1)
sprpriority = 3

;-------------------------------------------------[アニメ変更(色)]
[state 10710, アニメ変更]
type       = ChangeAnim
triggerAll = time = 0
trigger1   = (IsHelper(10710))||(IsHelper(10711))||(IsHelper(10712))
value      = Ifelse(IsHelper(10710),10310, Ifelse(IsHelper(10711),10311,Ifelse(Ishelper(10712),10312,10310)))

[state 10710, アニメ変更]
type       = ChangeAnim
triggerAll = time = 0
trigger1   = (IsHelper(10713))||(IsHelper(10714))||(IsHelper(10715))||(IsHelper(10716))
value      = Ifelse(IsHelper(10713),10313, Ifelse(IsHelper(10714),10314,Ifelse(Ishelper(10715),10315,10316)))

;-------------------------------------------------[角度設定]

[State 10710, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 10710, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 0.5,0.5

;-------------------------------------------------[速度設定]

[state 10710, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10713)
x	=  7*Cos(-10*Pi/180)
y	= -7*Sin(-10*Pi/180)

[state 10710, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10712)||IsHelper(10714)
x	=  6.5*ifElse(IsHelper(10712), Cos(-20*Pi/180) , Ifelse(Ishelper(10714), cos(0*Pi/180), 0))
y	= -6.5*ifElse(IsHelper(10712), Sin(-20*Pi/180) , IfElse(IsHelper(10714), Sin(0*Pi/180), 0))

[state 10710, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10711)||IsHelper(10715)
x	=  6*ifElse(IsHelper(10711), Cos(-30*Pi/180) , Ifelse(Ishelper(10715), cos(10*Pi/180), 0))
y	= -6*ifElse(IsHelper(10711), Sin(-30*Pi/180) , IfElse(IsHelper(10715), Sin(10*Pi/180), 0))

[state 10710, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10710)||IsHelper(10716)
x	=  5.5*ifElse(IsHelper(10710), Cos(-40*Pi/180) , Ifelse(Ishelper(10716), cos(20*Pi/180), 0))
y	= -5.5*ifElse(IsHelper(10710), Sin(-40*Pi/180) , IfElse(IsHelper(10716), Sin(20*Pi/180), 0))


[state 10710, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10713)
x	=  3*Cos(-10*Pi/180)
y	= -3*Sin(-10*Pi/180)

[state 10710, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10712)||IsHelper(10714)
x	=  2.7*ifElse(IsHelper(10712), Cos(-20*Pi/180) , Ifelse(Ishelper(10714), cos(0*Pi/180), 0))
y	= -2.7*ifElse(IsHelper(10712), Sin(-20*Pi/180) , IfElse(IsHelper(10714), Sin(0*Pi/180), 0))

[state 10710, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10711)||IsHelper(10715)
x	=  2.5*ifElse(IsHelper(10711), Cos(-30*Pi/180) , Ifelse(Ishelper(10715), cos(10*Pi/180), 0))
y	= -2.5*ifElse(IsHelper(10711), Sin(-30*Pi/180) , IfElse(IsHelper(10715), Sin(10*Pi/180), 0))

[state 10710, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10710)||IsHelper(10716)
x	=  2.2*ifElse(IsHelper(10710), Cos(-40*Pi/180) , Ifelse(Ishelper(10716), cos(20*Pi/180), 0))
y	= -2.2*ifElse(IsHelper(10710), Sin(-40*Pi/180) , IfElse(IsHelper(10716), Sin(20*Pi/180), 0))

;-------------------------------------------------[相殺設定]

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State a, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
time     = 9999
IgnoreHitPause = 1

[State a, HitOverride]
Type     = HitOverride
Trigger1 = 1
Attr     = SCA,AP,AA,AP,AT
Stateno  = 10711
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 10710, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(10*root,Fvar(5)), 0
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = s7030
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 17
ground.hittime      = 17
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17
ground.velocity     = -6
guard.velocity      = -6
air.velocity        = -5, -3
airguard.velocity   = -5, -3
air.fall            = 1
fall.recovertime    = Ceil(25*root,FVar(0)*(1+(0.5*root,var(7))))
getpower            = 30, 30
givepower           = Floor(10*root,Fvar(5)), 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
value          = s0, 2
Persistent     = 0
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded
Trigger1       = P2Movetype = H
value          = s1, 0
Persistent     = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードサウンド]
[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10705, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.99

[State 10705, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 4

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -27.5
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 0

;-------------------------------------------------[終了]

[State 10710, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 50
value	 = 10711

[State 10710, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
Trigger1 = MoveContact
Trigger2 = FrontEdgeBodyDist <= -50



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] Ｊ６Ｂ射撃クナイ / 消滅
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 10711]
MoveType = I
Anim     = 9999

[State 10711]
type	 = AssertSpecial
trigger1 = 1
flag	 = Noshadow

[State 10711, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA

[State 10711, 透過処理]
type	 = trans
trigger1 = 1
trans	 = add

;-------------------------------------------------[光の粒子]

[State 10711, 変数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = !var(10)
V        = 10
Range    = -3,3

[State 10711, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 11
Range    = 0,3

[State 10711, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(10) = Ifelse(var(11)=0,0.5, Ifelse(var(11)=1,0.45, Ifelse(var(11)=2,0.4, 0.6)))

[state 10711, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10710))||(IsHelper(10711))||(IsHelper(10712))
var(50)    = Ifelse(IsHelper(10710),7330, Ifelse(IsHelper(10711),7331,Ifelse(Ishelper(10712),7332,7320)))

[state 10711, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10713))||(IsHelper(10714))||(IsHelper(10715))||(IsHelper(10716))
var(50)    = Ifelse(IsHelper(10713),7333, Ifelse(IsHelper(10714),7334,Ifelse(Ishelper(10715),7335,7336)))


[State 10711, エフェクト]
Type     = Explod
Trigger1 = Time=1
Anim     = var(50)
ID       = 10711
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 10711, エフェクト]
Type     = Explod
Trigger1 = Time=2
Anim     = var(50)
ID       = 10711
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 10711, ヘルパー消滅]
type	 = Destroyself
trigger1 = time >= 3






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / Ｊ２Ｂ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 730]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 720
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 730, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 18
fvar(10) = -220

[state 730, 変数]  ;回復停止
type     = varset
trigger1 = time = 18
fvar(12) = 45

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 18
value    = 100

;-------------------------------------------------[演出]

[State 730, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 18
value      = s200, 2

;-------------------------------------------------[移動]

[state 730, 速度]
type     = Velmul
trigger1 = !time
X        = 0.1
Y        = 0.1

[State 730, 重力加速]
type     = VelAdd
trigger1 = Animelem = 10, >=0
Y        = 0.25

;-------------------------------------------------[弾幕展開]

[State 730, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J2B"
ID          = 10730
postype     = P1
pos         = 0, -50
Stateno     = 10730
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 730, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J2B"
ID          = 10731
postype     = P1
pos         = 0, -50
Stateno     = 10730
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 730, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J2B"
ID          = 10732
postype     = P1
pos         = 0, -50
Stateno     = 10730
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 730, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J2B"
ID          = 10733
postype     = P1
pos         = 0, -50
Stateno     = 10730
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 730, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J2B"
ID          = 10734
postype     = P1
pos         = 0, -50
Stateno     = 10730
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 730, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J2B"
ID          = 10735
postype     = P1
pos         = 0, -50
Stateno     = 10730
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 730, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Shot J2B"
ID          = 10736
postype     = P1
pos         = 0, -50
Stateno     = 10730
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 730, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 10
value    = 1

[State 730, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] Ｊ２Ｂ射撃 / クナイ弾
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 10730]
MoveType    = A
Physics     = N
Anim        = 10310
SprPriority = 3

[state 10730]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
IgnoreHitPause = 1

;-------------------------------------------------[エフェクト]

[State 10730, 乱数]
type     = Varrandom
trigger1 = 1
v        = 0
range    = 2,10

[State 10730, 変数]
type     = Varset
trigger1 = 1
fvar(0)  = var(2)

[State 10730, 乱数]
type     = Varrandom
trigger1 = 1
v        = 1
range    = -2,2

[state 10730, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10730))||(IsHelper(10731))||(IsHelper(10732))
var(50)    = Ifelse(IsHelper(10730),7330, Ifelse(IsHelper(10731),7331,Ifelse(Ishelper(10732),7332,7320)))

[state 10730, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10733))||(IsHelper(10734))||(IsHelper(10735))||(IsHelper(10736))
var(50)    = Ifelse(IsHelper(10733),7333, Ifelse(IsHelper(10734),7334,Ifelse(Ishelper(10735),7335,7336)))


[State 10730, エフェクト]
type       = Explod
trigger1   = time%6 = 0
anim       = var(50)
postype    = P1
pos        = 0, 0
random     = 20,20
scale      = 1 ,1
vel        = var(1), var(1)
sprpriority = 3

;-------------------------------------------------[アニメ変更(色)]
[state 10730, アニメ変更]
type       = ChangeAnim
triggerAll = time = 0
trigger1   = (IsHelper(10730))||(IsHelper(10731))||(IsHelper(10732))
value      = Ifelse(IsHelper(10730),10310, Ifelse(IsHelper(10731),10311,Ifelse(Ishelper(10732),10312,10310)))

[state 10730, アニメ変更]
type       = ChangeAnim
triggerAll = time = 0
trigger1   = (IsHelper(10733))||(IsHelper(10734))||(IsHelper(10735))||(IsHelper(10736))
value      = Ifelse(IsHelper(10733),10313, Ifelse(IsHelper(10734),10314,Ifelse(Ishelper(10735),10315,10316)))

;-------------------------------------------------[角度設定]

[State 10730, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 10730, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 0.5,0.5

;-------------------------------------------------[速度設定]

[state 10730, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10733)
x	=  7*Cos(-40*Pi/180)
y	= -7*Sin(-40*Pi/180)

[state 10730, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10732)||IsHelper(10734)
x	=  6.5*ifElse(IsHelper(10732), Cos(-50*Pi/180) , Ifelse(Ishelper(10734), cos(-30*Pi/180), 0))
y	= -6.5*ifElse(IsHelper(10732), Sin(-50*Pi/180) , IfElse(IsHelper(10734), Sin(-30*Pi/180), 0))

[state 10730, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10731)||IsHelper(10735)
x	=  6*ifElse(IsHelper(10731), Cos(-60*Pi/180) , Ifelse(Ishelper(10735), cos(-20*Pi/180), 0))
y	= -6*ifElse(IsHelper(10731), Sin(-60*Pi/180) , IfElse(IsHelper(10735), Sin(-20*Pi/180), 0))

[state 10730, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(10730)||IsHelper(10736)
x	=  5.5*ifElse(IsHelper(10730), Cos(-70*Pi/180) , Ifelse(Ishelper(10736), cos(-10*Pi/180), 0))
y	= -5.5*ifElse(IsHelper(10730), Sin(-70*Pi/180) , IfElse(IsHelper(10736), Sin(-10*Pi/180), 0))


[state 10730, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10733)
x	=  3*Cos(-40*Pi/180)
y	= -3*Sin(-40*Pi/180)

[state 10730, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10732)||IsHelper(10734)
x	=  2.7*ifElse(IsHelper(10732), Cos(-50*Pi/180) , Ifelse(Ishelper(10734), cos(-30*Pi/180), 0))
y	= -2.7*ifElse(IsHelper(10732), Sin(-50*Pi/180) , IfElse(IsHelper(10734), Sin(-30*Pi/180), 0))

[state 10730, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10731)||IsHelper(10735)
x	=  2.5*ifElse(IsHelper(10731), Cos(-60*Pi/180) , Ifelse(Ishelper(10735), cos(-20*Pi/180), 0))
y	= -2.5*ifElse(IsHelper(10731), Sin(-60*Pi/180) , IfElse(IsHelper(10735), Sin(-20*Pi/180), 0))

[state 10730, 速度]
type     = VelSet
trigger1 = time = 20
trigger1 = IsHelper(10730)||IsHelper(10736)
x	=  2.2*ifElse(IsHelper(10730), Cos(-70*Pi/180) , Ifelse(Ishelper(10736), cos(-10*Pi/180), 0))
y	= -2.2*ifElse(IsHelper(10730), Sin(-70*Pi/180) , IfElse(IsHelper(10736), Sin(-10*Pi/180), 0))

;-------------------------------------------------[相殺設定]

[State a, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State a, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
time     = 9999
IgnoreHitPause = 1

[State a, HitOverride]
Type     = HitOverride
Trigger1 = 1
Attr     = SCA,AP,AA,AP,AT
Stateno  = 10731
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 10730, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor(10*root,Fvar(5)), 0
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = s7030
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 17
ground.hittime      = 17
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17
ground.velocity     = -6
guard.velocity      = -6
air.velocity        = -5, -3
airguard.velocity   = -5, -3
air.fall            = 1
fall.recovertime    = Ceil(25*root,FVar(0)*(1+(0.5*root,var(7))))
getpower            = 30, 30
givepower           = Floor(10*root,Fvar(5)), 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
value          = s0, 2
Persistent     = 0
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded
Trigger1       = P2Movetype = H
value          = s1, 0
Persistent     = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードサウンド]
[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 10730, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.99

[State 10730, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 4

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -27.5
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (root,var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;====================================================[グレイズ用処理]

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x)
Trigger3 = EnemyNear,Movetype != H
MoveType = I

[State -1, StateTypeSet]
Type     = StateTypeSet
Trigger1 = EnemyNear,stateno != [100,119]
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
Trigger3 = EnemyNear,Vel X <= EnemyNear,Const(velocity.run.fwd.x)
MoveType = A

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -5,5

[State -1, 乱数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 22
Range    = -5,5

[State -1, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State -1, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(20) = Ifelse(var(21)=0,1, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

[State -1, エフェクト]
Type        = Explod
Trigger1    = (EnemyNear,Stateno = [100,119]) ||(EnemyNear,Vel X > EnemyNear,Const(velocity.run.fwd.x))
Trigger1    = P2BodyDist X >= -5 && P2BodyDist X <= 5
Trigger1    = P2BodyDist Y >= 0  && P2BodyDist Y <= EnemyNear,Const(Size.Height)
Anim        = 7200
ID          = 7200
PosType     = P2
Pos         = 0,-ceil(EnemyNear,Const(Size.Height)*0.7)
OwnPal      = 1
Ontop       = 1
Vel         = Var(20),Var(22)
Scale       = Fvar(20),Fvar(20)
SprPriority = 7
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 3

;-------------------------------------------------[終了]

[State 10730, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 50
value	 = 10731

[State 10730, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
Trigger1 = MoveContact
Trigger2 = FrontEdgeBodyDist <= -50



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] Ｊ６Ｂ射撃クナイ / 消滅
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 10731]
MoveType = I
Anim     = 9999

[State 10731]
type	 = AssertSpecial
trigger1 = 1
flag	 = Noshadow

[State 10731, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA

[State 10731, 透過処理]
type	 = trans
trigger1 = 1
trans	 = add

;-------------------------------------------------[光の粒子]

[State 10731, 変数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = !var(10)
V        = 10
Range    = -3,3

[State 10731, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 11
Range    = 0,3

[State 10731, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(10) = Ifelse(var(11)=0,0.5, Ifelse(var(11)=1,0.45, Ifelse(var(11)=2,0.4, 0.6)))

[state 10731, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10730))||(IsHelper(10731))||(IsHelper(10732))
var(50)    = Ifelse(IsHelper(10730),7330, Ifelse(IsHelper(10731),7331,Ifelse(Ishelper(10732),7332,7320)))

[state 10731, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10733))||(IsHelper(10734))||(IsHelper(10735))||(IsHelper(10736))
var(50)    = Ifelse(IsHelper(10733),7333, Ifelse(IsHelper(10734),7334,Ifelse(Ishelper(10735),7335,7336)))


[State 10731, エフェクト]
Type     = Explod
Trigger1 = Time=1
Anim     = var(50)
ID       = 10731
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 10711, エフェクト]
Type     = Explod
Trigger1 = Time=2
Anim     = var(50)
ID       = 10731
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 10731, ヘルパー消滅]
type	 = Destroyself
trigger1 = time >= 3










;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / Ｃ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 750]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 750
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 750, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 16
fvar(10) = -220

[state 750, 変数]  ;回復停止
type     = varset
trigger1 = time = 16
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 16
value    = 100

;-------------------------------------------------[演出]

[State 750, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 16
value      = s200, 4

;-------------------------------------------------[移動]

[state 750, 速度]
type     = Velmul
trigger1 = !time
X        = 0.1
Y        = 0.1

[State 750, 重力加速]
type     = VelAdd
trigger1 = Animelem = 11, >=0
Y        = 0.425

;-------------------------------------------------[弾幕展開]

[State 750, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Shot JC"
ID          = 10750
postype     = P1
pos         = -20, -40
Stateno     = 10350
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 750, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 11
value    = 1

[State 750, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / ホールドＣ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 755]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 755
sprpriority = 2

;-------------------------------------------------[ホールド処理]

[State 755, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 755, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-50
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[霊力消費]

[state 755, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 23
fvar(10) = -220

[state 755, 変数]  ;回復停止
type     = varset
trigger1 = time = 23
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 23
value    = 100

;-------------------------------------------------[演出]

[State 755, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 23
value      = s200, 4

;-------------------------------------------------[移動]

[State 755, 重力加速]
type     = VelAdd
trigger1 = Animelem = 9, >=0
Y        = 0.425

;-------------------------------------------------[弾幕展開]

[State 755, 弾幕]
type        = Helper
trigger1    = time = 23
name        = "Shot HJC"
ID          = 10755
postype     = P1
pos         = -20, -35
Stateno     = 10355
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 755, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 9
value    = 1

[State 755, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / ６Ｃ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 760]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 760
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 760, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 17
fvar(10) = -220

[state 760, 変数]  ;回復停止
type     = varset
trigger1 = time = 17
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 17
value    = 100

;-------------------------------------------------[演出]

[State 760, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 17
value      = s200, 5

;-------------------------------------------------[移動]

[state 760, 速度]
type     = Velmul
trigger1 = !time
X        = 0.1
Y        = 0.1

[State 760, 重力加速]
type     = VelAdd
trigger1 = Animelem = 17, >=0
Y        = 0.425

;-------------------------------------------------[弾幕展開]

[State 760, 弾幕]
type        = Helper
trigger1    = time = 17
name        = "Shot J6C"
ID          = 10760
postype     = P1
pos         = 20, -45
Stateno     = 10360
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 760, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 17
value    = 1

[State 760, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / ホールドＪ６Ｃ射撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 765]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 765
sprpriority = 2

;-------------------------------------------------[ホールド処理]

[State 765, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 765, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-50
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[霊力消費]

[state 765, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 29
fvar(10) = -220

[state 765, 変数]  ;回復停止
type     = varset
trigger1 = time = 29
fvar(12) = 60

[State a, ゲージ増加]
type     = PowerAdd
Trigger1 = time = 29
value    = 100

;-------------------------------------------------[演出]

[State 765, 効果音]
type       = PlaySnd
TriggerAll = fvar(10) > 0
trigger1   = time = 29
value      = s200, 5

;-------------------------------------------------[移動]

[State 765, 重力加速]
type     = VelAdd
trigger1 = Animelem = 20, >=0
Y        = 0.425

;-------------------------------------------------[弾幕展開]

[State 755, 弾幕]
type        = Helper
trigger1    = time = 29
name        = "Shot HJ6C"
ID          = 10765
postype     = P1
pos         = 20, -45
Stateno     = 10360
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 765, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 20
value    = 1

[State 765, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0

