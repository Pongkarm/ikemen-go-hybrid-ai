;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; 必殺技・スキルカード 管理ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝



;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓
; ２３６コマンド
;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 芳波 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1000]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1000, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1000, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1000 + Ifelse(fvar(30)>=1,1,Ifelse(fvar(30)>=3,2,0))

[State 1000, 効果音]
type     = PlaySnd
trigger1 = Animelemtime(9)=0 ;Time = 26
trigger2 = Animelemtime(9)=8 ;Time = 34
trigger3 = Animelemtime(9)=16 ;Time = 42
value    = s200, 21
channel  = 2

;-------------------------------------------------[霊力消費]

[state 1000, 変数]  ;霊力消費
type     = varadd
trigger1 = Animelemtime(9)=0 ;time = 26
fvar(10) = -220    ;Ifelse((var(16)>0&&prevstateNo>=1000),-110,-220)

[state 1000, 変数]  ;回復停止
type     = varset
trigger1 = Animelemtime(9)=0 ;time = 26
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1000, 弾幕]
type        = Helper
trigger1    = Animelemtime(9)=0 ;time = 26
name        = "Skill-Houha"
ID          = 11000
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1000, 弾幕]
type        = Helper
trigger1    = Animelemtime(9)=8 ;time = 34
name        = "Skill-Houha"
ID          = 11000
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1000, 弾幕]
type        = Helper
trigger1    = Animelemtime(9)=16 ;time = 42
name        = "Skill-Houha"
ID          = 11001
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1000, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 芳波 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1010]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1010, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1010, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1010

[State 1010, 効果音]
type     = PlaySnd
trigger1 = Time = 61
trigger2 = Time = 69
trigger3 = Time = 77
trigger4 = Time = 85
trigger5 = Time = 93
value    = s200, 21
channel  = 2

;-------------------------------------------------[霊力消費]

[state 1010, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 61
fvar(10) = -220

[state 1010, 変数]  ;回復停止
type     = varset
trigger1 = time = 61
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1010, 弾幕]
type        = Helper
trigger1    = time = 61
name        = "Skill-Houha"
ID          = 11000
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1010, 弾幕]
type        = Helper
trigger1    = time = 69
name        = "Skill-Houha"
ID          = 11000
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1010, 弾幕]
type        = Helper
trigger1    = time = 77
name        = "Skill-Houha"
ID          = 11000
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1010, 弾幕]
type        = Helper
trigger1    = time = 85
name        = "Skill-Houha"
ID          = 11000
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1010, 弾幕]
type        = Helper
trigger1    = time = 93
name        = "Skill-Houha"
ID          = 11001
postype     = P1
pos         = 45, -45
Stateno     = 11000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1010, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 芳波 / 気功波
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11000]
MoveType = A
Physics  = N
Anim     = 11000
SprPriority = 6

[state 11000]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 11000, 描画優先順位]
Type = SprPriority
Trigger1 = 1
Value = 6

;-------------------------------------------------[透過処理]

[state 11000, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[各種設定]

[State 11000, 本体に付属]
Type     = BindToroot
trigger1 = !time
pos      = 45, -45

[state 11000, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 1, 1

;-------------------------------------------------[相殺設定]

[State 11000, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA,AA,AT
time     = 1
ignorehitpause = 1

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(root,Fvar(30))

;-------------------------------------------------[ヒット定義]

[State 11000, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor((50+(5*fvar(35)))*root,Fvar(5)), Floor(13+(2*Fvar(35)))
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 24 + ((p2movetype=A)*7)
ground.hittime      = 24 + ((p2movetype=A)*7)
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24 + ((p2movetype=A)*7)
ground.velocity     = -10, -4
guard.velocity      = -12
air.velocity        = -10, -2.5
airguard.velocity   = -10, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*root,FVar(1)*(1+(0.5*P2Movetype=A))) + (6000*(root,var(10)>=90))
getpower            = 120, 120
givepower           = Floor(50*root,Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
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

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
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

[State 11000, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.93

[State 11000, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 10

[State 11000, 変数]  ;Smash hit補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = Root,FVar(2) * 0.80

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -88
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

;-------------------------------------------------[相手制御]

[State 11000, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = IsHelper(11001)
TriggerAll = NumTarget > 0
Trigger1   = MoveHit = 1
Value      = 8050 - (10*P2Movetype=A)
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
fvar(20) = Ifelse(var(21)=0,0.5, Ifelse(var(21)=1,0.95, Ifelse(var(21)=2,0.90, 0.85)))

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

[State 11000, ヘルパー消滅]
type     = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,Movetype = H





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 太極拳 / B版 / 構え
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1020]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

[State 1020, 変数] ;専用処理
Type           = VarSet
Trigger1       = !time
Persistent     = 0
IgnoreHitPause = 1
var(12)        = 0	;相殺回数リセット

;-------------------------------------------------[キャンセル補正]

[State 1020, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1020, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1020

[State 1020, 効果音]
type     = PlaySnd
trigger1 = AnimelemTime(2) = 0
trigger2 = AnimelemTime(2) = 35
trigger3 = AnimelemTime(2) = 70
trigger4 = AnimelemTime(2) = 105
value    = s200, 22
channel  = 2

[State 1020, エフェクト] ;手のオーラ１
type        = Helper
trigger1    = !time
name        = "effect-Suikei"
ID          = 11025
postype     = P1
pos         = 45, -45
Stateno     = 11025
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1020, エフェクト] ;手のオーラ２
type        = Helper
trigger1    = !time
name        = "effect-Suikei"
ID          = 11026
postype     = P1
pos         = 45, -45
Stateno     = 11026
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1020, 弾幕] ;エフェクト
type        = Helper
trigger1    = !Time
name        = "Skill-Taikyoku"
ID          = 11020
postype     = P1
pos         = 45, -45
Stateno     = 11020
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 1020, 弾幕] ;飛び道具吸収
type        = Helper
trigger1    = !Time
name        = "Skill-Taikyoku"
ID          = 11023
postype     = P1
pos         = 0, 0
Stateno     = 11023
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
ignorehitpause = 1


[State 1020, 弾幕]
type        = Helper
trigger1    = time%18 = 0
name        = "Skill-Taikyoku"
ID          = 11020
postype     = P1
pos         = 45, -45
Stateno     = 11020
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1020, ステート変更] ;発射へ
type       = ChangeState
triggerAll = Time > 30
trigger1   = Command != "holdb"
trigger2   = Time >= 99;0
value	   = 1021
ctrl	   = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 水形太極拳 / B版 / 発射
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1021]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[演出]

[State 1021, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1021

[State 1021, 効果音]
type     = PlaySnd
trigger1 = Animelem = 3
value    = s210, 3
channel  = 2

;-------------------------------------------------[霊力消費]

[state 1021, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 9
fvar(10) = -220

[state 1021, 変数]  ;回復停止
type     = varset
trigger1 = time = 9
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1021, 弾幕]
type        = Helper
trigger1    = time = 9
name        = "Skill-Taikyoku"
ID          = 11030
postype     = P1
pos         = 45, -45
Stateno     = 11030
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1021, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 水形太極拳 / C版 / 構え
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1030]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

[State 1030, 変数] ;専用処理
Type           = VarSet
Trigger1       = !time
Persistent     = 0
IgnoreHitPause = 1
var(12)        = 0	;相殺回数リセット

;-------------------------------------------------[キャンセル補正]

[State 1030, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1030, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1020

[State 1030, 効果音]
type     = PlaySnd
trigger1 = AnimelemTime(2) = 0
trigger2 = AnimelemTime(2) = 35
trigger3 = AnimelemTime(2) = 70
trigger4 = AnimelemTime(2) = 105
value    = s200, 22
channel  = 2

[State 1030, エフェクト] ;手のオーラ１
type        = Helper
trigger1    = !time
name        = "effect-Suikei"
ID          = 11025
postype     = P1
pos         = 45, -45
Stateno     = 11025
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1030, エフェクト] ;手のオーラ２
type        = Helper
trigger1    = !time
name        = "effect-Suikei"
ID          = 11026
postype     = P1
pos         = 45, -45
Stateno     = 11026
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1030, 弾幕] ;エフェクト
type        = Helper
trigger1    = !Time
name        = "Skill-Taikyoku"
ID          = 11020
postype     = P1
pos         = 45, -45
Stateno     = 11020
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 1030, 弾幕] ;飛び道具吸収
type        = Helper
trigger1    = !Time
name        = "Skill-Taikyoku"
ID          = 11023
postype     = P1
pos         = 0, 0
Stateno     = 11023
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
ignorehitpause = 1


[State 1030, 弾幕]
type        = Helper
trigger1    = time%18 = 0
name        = "Skill-Taikyoku"
ID          = 11020
postype     = P1
pos         = 45, -45
Stateno     = 11020
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1030, ステート変更] ;発射へ
type       = ChangeState
triggerAll = Time > 70
trigger1   = Command != "holdc"
trigger2   = Time >= 190;90
value	   = 1031
ctrl	   = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 水形太極拳 / C版 / 発射
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1031]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[演出]

[State 1031, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1021

[State 1031, 効果音]
type     = PlaySnd
trigger1 = Animelem = 3
value    = s210, 3
channel  = 2

;-------------------------------------------------[霊力消費]

[state 1031, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 9
fvar(10) = -220

[state 1031, 変数]  ;回復停止
type     = varset
trigger1 = time = 9
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1031, 弾幕]
type        = Helper
trigger1    = time = 9
name        = "Skill-Taikyoku"
ID          = 11030
postype     = P1
pos         = 45, -45
Stateno     = 11030
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1031, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 水形太極拳 / 気の流れ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11020]
MoveType = A
Physics  = N
Anim     = 11020
SprPriority = 6

[state 11020]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 11020, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

;-------------------------------------------------[透過処理]

[state 11020, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 11020, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 11020
elem     = 1+(random%36)

;-------------------------------------------------[各種設定]

[State 11020, 本体に付属]
Type     = BindToroot
trigger1 = 1
pos      = 40, -55

[state 11020, 角度設定]
type     = Angleset
trigger1 = 1
value	 = 20

[state 11020, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.75-fvar(1), 1.25-fvar(1)

[State 11020, 縮小用変数]
type     = varAdd
trigger1 = time
fvar(1)  = 0.015

;-------------------------------------------------[終了]

[State 11020, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Root,StateNo != [1020,1039]
Trigger2 = Root,Movetype = H
trigger3 = time > 49 ;Animtime = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 水形太極拳 / 飛び道具吸収
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11023]
Type        = A
Movetype    = I
Physics     = N
Anim        = 11021
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 11023, 本体に付属]
Type     = BindToroot
trigger1 = 1
pos      = 40, -55

;-------------------------------------------------[相殺設定]

[State 11203, Nothitby]
type     = Nothitby
trigger1 = 1
value    = ,AA, AT
time     = 1
ignorehitpause = 1

[state 11203, Hitby]
type     = hitby
trigger1 = 1
value    = SCA, AP
time     = 1
ignorehitpause = 1

[State 11023, 当て身]
type     = HitOverRide
trigger1 = 1
attr     = SCA, AP
stateno  = 11024
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 11023, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Root,StateNo != [1020, 1032] 
Trigger2 = Root,Movetype = H
Trigger3 = (Root,Anim=1021) && (AnimelemTime(3)=0)


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 水形太極拳 / 飛び道具吸収-2
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11024]
Type        = A
Movetype    = I
Physics     = N
Anim        = 11021
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 11024, 本体に付属]
Type     = BindToroot
trigger1 = 1
pos      = 40, -55

;-------------------------------------------------[相殺設定]

[State 11204, Nothitby]
type     = Nothitby
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[変数設定]

[State 11204, 吸収回数]
Type     = ParentVarAdd
Trigger1 = !time
Trigger1 = GetHitVar(hitshaketime) < 24
var(12)  = 1

;-------------------------------------------------[終了]

[State 11024, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Root,StateNo != [1020, 1032] 
Trigger2 = Root,Movetype = H
Trigger3 = (Root,Anim=1021) && (AnimelemTime(3)=0)

[State 11204, ステート変更]
type     = ChangeState
trigger1 = time = 2
value    = 11023



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 水形太極拳 / 手のオーラ１
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11025]
Physics     = N
Anim        = 9999
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 11025, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256, 256

;-------------------------------------------------[エフェクト]

[State 11025, 変数];アニメ設定用
Type     = Varset
trigger1 = !time
var(0)   = 1

[State 11025, 変数];アニメ設定用
Type       = VarAdd
triggerall = time
trigger1   = var(0)  <  6
trigger1   = (time%5) = 0
var(0)     = 1

[State 11025, 変数];アニメ設定用
Type       = VarSet
triggerall = time
trigger1   = var(0)  >= 6
trigger1   = (time%5) = 0
var(0)     = 0

[State 11245, エフェクト]
type       = Explod
trigger1   = Root,AnimelemTime(2) >= 0
anim       = 11022 + var(0)
postype    = P1
pos        = 0, 0
scale      = 0.5 ,0.5
sprpriority = 3

;-------------------------------------------------[座標設定]

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 0
pos      = 20,-52

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 1
pos      = 19,-60

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 2
pos      = 16,-67

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 3
pos      = 14,-69

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 4
pos      = 11,-70

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 5
pos      = 10,-70


[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 0
pos      = 10,-70

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 1
pos      = 8,-73

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 2
pos      = 5,-77

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 3
pos      = 3,-80

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 4
pos      = 2,-85

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 5
pos      = -1,-90


[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 0
pos      = -1,-90

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 1
pos      = -5,-89

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 2
pos      = -8,-88

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 3
pos      = -12,-88

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 4
pos      = -15,-87

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 5
pos      = -17,-87


[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(5) = 0
pos      = -17, -87

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(5) = 2
pos      = -18, -86

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(5) = 4
pos      = -19, -85


[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(6) = 0
pos      = -19, -85

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(6) = 2
pos      = -19, -83

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(6) = 4
pos      = -19, -82


[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 0
pos      = -19, -82

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 1
pos      = -18, -78

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 2
pos      = -17, -73

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 3
pos      = -16, -69

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 4
pos      = -15, -65

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 5
pos      = -14, -60


[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 0
pos      = -19, -82

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 1
pos      = -18, -78

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 2
pos      = -17, -73

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 3
pos      = -16, -69

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 4
pos      = -15, -65

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 5
pos      = -14, -60

[state 11025, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1021)
trigger1 = Root,AnimelemTime(1) = 0
pos      = -4, -57


[State 11025, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Root,StateNo != [1020, 1032] 
Trigger2 = Root,Movetype = H
Trigger3 = (Root,Anim=1021) && (AnimelemTime(2)=0)



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 水形太極拳 / 手のオーラ２
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11026]
Physics     = N
Anim        = 9999
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 11026, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256, 256


;-------------------------------------------------[エフェクト]

[State 11026, 変数];アニメ設定用
Type     = Varset
trigger1 = !time
var(0)   = 1

[State 11026, 変数];アニメ設定用
Type       = VarAdd
triggerall = time
trigger1   = var(0)  <  6
trigger1   = (time%5) = 0
var(0)     = 1

[State 11026, 変数];アニメ設定用
Type       = VarSet
triggerall = time
trigger1   = var(0)  >= 6
trigger1   = (time%5) = 0
var(0)     = 0

[State 11026, エフェクト]
type       = Explod
trigger1   = Root,AnimelemTime(2) >= 0
anim       = 11022 + var(0)
postype    = P1
pos        = 0, 0
scale      = 0.5 ,0.5
sprpriority = 3

;-------------------------------------------------[座標設定]

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 0
pos      = -2,-45

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 1
pos      = -2,-44

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 2
pos      = -1,-43

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 3
pos      = 0,-42

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 4
pos      = 2,-41

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(2) = 5
pos      = 4,-40


[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 0
pos      = 5,-39

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 1
pos      = 6,-38

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 2
pos      = 8,-36

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 3
pos      = 10,-34

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 4
pos      = 11,-33

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(3) = 5
pos      = 12,-32


[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 1
pos      = 13,-32

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 3
pos      = 19,-33

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(4) = 5
pos      = 25,-34


[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(5) = 1
pos      = 25,-34

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(5) = 3
pos      = 26,-35

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(5) = 5
pos      = 27,-35


[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(6) = 1
pos      = 27,-40

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(6) = 3
pos      = 27,-42

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(6) = 5
pos      = 27,-44


[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 0
pos      = 28,-45

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 1
pos      = 24,-47

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 2
pos      = 20,-49

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 3
pos      = 17,-52

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 4
pos      = 16,-54

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(7) = 5
pos      = 14,-55


[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 1
pos      = 14,-53

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 2
pos      = 10,-51

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 3
pos      = 5,-48

[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1020)
trigger1 = Root,AnimelemTime(8) = 5
pos      = -2,-45


[state 11026, 本体に付属]
type     = BindToRoot
trigger1 = (Root,Anim = 1021)
trigger1 = Root,AnimelemTime(1) = 0
pos      = 12, -50


[State 11026, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Root,StateNo != [1020, 1032] 
Trigger2 = Root,Movetype = H
Trigger3 = (Root,Anim=1021) && (AnimelemTime(2)=0)





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 水形太極拳 / エコな弾幕 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11030]
MoveType = A
Physics  = N
Anim     = 11030
SprPriority = 6

[state 11030]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 11030, 透過]
type     = trans
trigger1 = 1
trans    = add

;-------------------------------------------------[演出]

[State 11030, 残像用サイズ] ;通常版
Type     = AngleDraw
Trigger1 = 1
Scale    = 1, 1

[State 11030, 強化段階]  ;吸収強度を受け継ぐ
type     = VarSet
trigger1 = !Time
var(12)  = floor(root,var(12))

;-------------------------------------------------[速度設定]

[State 11030, 角度変更] ;相手との座標が近い
Type     = Varset
Trigger1 = !time
trigger1 = (root,fvar(8)) = [-25, 25]  ;(度)
fvar(2)  = (root,fvar(8))

[State 11030, 角度変更] ;相手が下の方にいる
Type     = Varset
Trigger1 = !time
trigger1 = (root,fvar(8)) > 25  ;(度)
fvar(2)  = 25

[State 11030, 角度変更] ;相手が上の方にいる
Type     = Varset
Trigger1 = !time
trigger1 = (root,fvar(8)) < -25  ;(度)
fvar(2)  = -25

[State 11030, 速度]  ;通常版
type     = VelSet
trigger1 = !Time
X        = 7+(2*(root,Fvar(30)>3))

[State 11030, 速度]  ;方向上方修正
type     = VelAdd
trigger1 = (root,fvar(8)) < -20  ;(度)
trigger1 = Vel Y > -4
Y        = -0.25

[State 11030, 速度]  ;方向下方修正
type     = VelAdd
trigger1 = (root,fvar(8)) > 20  ;(度)
trigger1 = Vel Y <= 4
Y        = 0.25

;-------------------------------------------------[相殺設定]

[State 11030, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 11030, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 1
value	 = 11031


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 水形太極拳 / エコな弾幕 / 攻撃中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11031]
MoveType = A
Physics  = N
Anim     = 11030
SprPriority = 6

[state 11031]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過処理]

[state 11031, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 11031, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 11031, 変数];Timeの代わり
type     = VarAdd
trigger1 = 1
var(3)   = 1

[state 11031, 変数]
type     = VarAdd
Trigger1 = Var(12) < 2
trigger1 = var(3) > 16-5
var(2)   = 26

[state 11031, 変数]
type     = VarAdd
Trigger1 = Var(12) >= 2
trigger1 = var(3) > 32-5
var(2)   = 26

;-------------------------------------------------[演出]

[State 11031, 残像用サイズ] ;通常版
Type     = AngleDraw
Trigger1 = 1
Scale    = 1.25, 1.25

;-------------------------------------------------[エフェクト]

[State 11026, 変数];アニメ設定用
Type     = Varset
trigger1 = !time
var(10)   = 1

[State 11026, 変数];アニメ設定用
Type       = VarAdd
triggerall = time
trigger1   = var(10)  <  6
trigger1   = (time%6) = 0
var(10)     = 1

[State 11026, 変数];アニメ設定用
Type       = VarSet
triggerall = time
trigger1   = var(10)  >= 6
trigger1   = (time%6) = 0
var(10)     = 0

[State 11026, エフェクト]
type       = Explod
trigger1   = Root,AnimelemTime(2) >= 0
anim       = 11022 + var(10)
postype    = P1
pos        = 0, 0
scale      = 0.75 ,0.75
sprpriority = 3

;-------------------------------------------------[速度設定]

[State a]
type     = veladd
trigger1 = p2BodyDist Y < 52
trigger1 = vel Y > -3
Y        = -0.1

[State a]
type     = veladd
trigger1 = p2BodyDist Y > 52
trigger1 = vel Y < 3
Y        = 0.1

;-------------------------------------------------[相殺設定]

[State 11031, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AA,AT
time     = 1
ignorehitpause = 1

[State 11031, 攻撃指定]
Type     = HitBy
Trigger1 = 1
Value    = SCA, AP
IgnoreHitPause = 1

[State 11031, 変数] ;相殺強度
type     = Varadd
Trigger1 = !time
var(0)   = 1

[State 11031, HitOverride]
Type     = HitOverride
Trigger1 = var(0) < 6
Attr     = SCA, AP
Stateno  = 11031
IgnoreHitPause = 1

[State 11031, ヘルパー消滅]
type     = DestroySelf
trigger1 = var(0) >= 6

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(root,Fvar(30))

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time && PrevStateNo != 11031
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

[State a, 変数] ;セイフティ [連続ヒット回数]
Type     = VarSet
Trigger1 = !time && var(12) >= 6
var(6)   = 5

[State a, 変数] ;セイフティ [連続ヒット回数]
Type     = VarSet
Trigger1 = !time && var(12) = [2, 5]
var(6)   = 4

[State a, 変数] ;セイフティ [連続ヒット回数]
Type     = VarSet
Trigger1 = !time && var(12) < 2
var(6)   = 3

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = (var(4) < var(6))
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 11031, HitDef]
type                = HitDef
trigger1            = (var(5)<=0) && (var(4) < var(6))
trigger1            = (MoveType = A)
attr                = A, NP
hitflag             = MAF
guardflag           = MA
damage              = Floor((40+(4*fvar(35)))*root,Fvar(5)) , Floor(8+(0.8*Fvar(35)))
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
ground.slidetime    = 24 + (7*P2movetype=A)
ground.hittime      = 24 + (7*P2movetype=A)
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24 + (7*P2movetype=A)
ground.velocity     = -2.5+(root,var(7)*-1), -5+(root,var(7)*-2)
guard.velocity      = -8
air.velocity        = -2.5+(root,var(7)*-1), -5+(root,var(7)*-2)
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
Gurad.Kill          = 0
fall.recovertime    = Ceil(45*root,FVar(0)*(1+(0.5*P2Movetype=A)))
getpower            = 60, 60
givepower           = Floor(40*root,Fvar(5)), 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
value          = s0, 8
channel        = 7
Persistent     = 1
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded = 1
Trigger1       = P2Movetype = H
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

[State 11031, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.94

[State 11031, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 11031, 変数]  ;Rimit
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
SprPriority = 5
IgnoreHitPause = 1

[State -1, 効果音]
Type       = PlaySnd
Trigger1   = NumExplod(7200)>0
Value      = s10, 0
channel    = 8
Persistent = 3

;-----------------------------------------------------[終了]

[State 11031, ヘルパー消滅]
type     = DestroySelf
trigger1 = var(2) > 255
Trigger2 = Root,Movetype = H
Trigger3 = FrontEdgeBodyDist <= -50
;trigger4 = var(4) >= var(6)



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / B版(地上) / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1040]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1040, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1040, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1040

;-------------------------------------------------[終了]

[state 1040, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1041
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / B版(地上) / 弾幕展開
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1041]
type     = S
movetype = A
physics  = S
anim     = 1041
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 1000, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 0
fvar(10) = -220

[state 1000, 変数]  ;回復停止
type     = varset
trigger1 = time = 0
fvar(12) = 120

;-------------------------------------------------[演出]

[State 1041, 効果音]
type     = PlaySnd
trigger1 = Time = 1
value    = s200, 2
channel  = 2

[State 1041, エフェクト] ;渦
type        = Helper
trigger1    = !time
name        = "effect-saiu"
ID          = 11050
postype     = P1
pos         = 0, -10
Stateno     = 11050
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 1041, 弾幕制御]
Type     = Varset
trigger1 = !time
var(0)   = 0

[State 1041, 弾幕制御]
Type     = VarAdd
trigger1 = Animelem = 1, >= 0
var(0)   = 1


[State 1041, 弾幕]
type        = Helper
trigger1    = fvar(30) < 2			;Lv2未満
trigger1    = (Animelemtime(1) >= 1) && (var(0)<14)
trigger2    = floor(fvar(30)) = 2	;Lv2
trigger2    = (Animelemtime(1) >= 1) && (var(0)<15)
trigger3    = floor(fvar(30)) = 3	;Lv3
trigger3    = (Animelemtime(1) >= 1) && (var(0)<16)
trigger4    = fvar(30)>= 4			;Lv4
trigger4    = (Animelemtime(1) >= 1) && (var(0)<20)
name        = "Skill-Taikyoku"
ID          = 11040
postype     = P1
pos         = 10-random%20, -45
Stateno     = 11040
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1041, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1042
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / B版(地上) / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1042]
type     = S
movetype = A
physics  = S
anim     = 1042
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[終了]

[state 1042, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / C版(地上) / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1050]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1050, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1050, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1050

;-------------------------------------------------[終了]

[state 1050, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1051
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / C版(地上) / 弾幕展開
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1051]
type     = S
movetype = A
physics  = S
anim     = 1051
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 1050, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 0
fvar(10) = -220

[state 1050, 変数]  ;回復停止
type     = varset
trigger1 = time = 0
fvar(12) = 120

;-------------------------------------------------[演出]

[State 1051, 効果音]
type     = PlaySnd
trigger1 = Time = 1
value    = s200, 2
channel  = 2

[State 1051, エフェクト] ;渦
type        = Helper
trigger1    = !time
name        = "effect-saiu"
ID          = 11050
postype     = P1
pos         = 0, -10
Stateno     = 11050
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 1051, 弾幕制御]
Type     = Varset
trigger1 = !time
var(0)   = 0

[State 1051, 弾幕制御]
Type     = VarAdd
trigger1 = Animelem = 1, >= 0
var(0)   = 1


[State 1051, 弾幕]
type        = Helper
trigger1    = fvar(30) < 2			;Lv2未満
trigger1    = (Animelemtime(1) >= 1) && (var(0)<20)
trigger2    = floor(fvar(30)) = 2	;Lv2
trigger2    = (Animelemtime(1) >= 1) && (var(0)<21)
trigger3    = floor(fvar(30)) = 3	;Lv3
trigger3    = (Animelemtime(1) >= 1) && (var(0)<23)
trigger4    = fvar(30)>= 4			;Lv4
trigger4    = (Animelemtime(1) >= 1) && (var(0)<25)
name        = "Skill-Taikyoku"
ID          = 11040
postype     = P1
pos         = 10-random%20, -45
Stateno     = 11040
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1051, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1052
ctrl	 = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / C版(地上) / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1052]
type     = S
movetype = A
physics  = S
anim     = 1052
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[終了]

[state 1052, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / B版(空中) / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1045]
type     = A
movetype = A
physics  = N
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1045, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[移動]

[state 1045, 速度]
type     = Velmul
trigger1 = !time
X        = 0.1
Y        = 0.1

;-------------------------------------------------[演出]

[State 1045, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1045

;-------------------------------------------------[終了]

[state 1045, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1046
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / B版(空中) / 弾幕展開
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1046]
type     = A
movetype = A
physics  = N
anim     = 1046
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 1046, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 0
fvar(10) = -220

[state 1046, 変数]  ;回復停止
type     = varset
trigger1 = time = 0
fvar(12) = 120

;-------------------------------------------------[演出]

[State 1046, 効果音]
type     = PlaySnd
trigger1 = Time = 1
value    = s200, 2
channel  = 2

[State 1046, エフェクト] ;渦
type        = Helper
trigger1    = !time
name        = "effect-saiu"
ID          = 11055
postype     = P1
pos         = 0, -10
Stateno     = 11050
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 1046, 弾幕制御]
Type     = Varset
trigger1 = !time
var(0)   = 0

[State 1046, 弾幕制御]
Type     = VarAdd
trigger1 = Animelem = 1, >= 0
var(0)   = 1


[State 1046, 弾幕]
type        = Helper
trigger1    = fvar(30) < 2			;Lv2未満
trigger1    = (Animelemtime(1) >= 1) && (var(0)<14)
trigger2    = floor(fvar(30)) = 2	;Lv2
trigger2    = (Animelemtime(1) >= 1) && (var(0)<15)
trigger3    = floor(fvar(30)) = 3	;Lv3
trigger3    = (Animelemtime(1) >= 1) && (var(0)<16)
trigger4    = fvar(30)>= 4			;Lv4
trigger4    = (Animelemtime(1) >= 1) && (var(0)<20)
name        = "Skill-Taikyoku"
ID          = 11045
postype     = P1
pos         = 10-random%20, -45
Stateno     = 11040
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 1046, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 1048
Ctrl     = 0

[state 1046, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1047
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / B版(空中) / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1047]
type     = A
movetype = I
physics  = N
anim     = 1047
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[ステート状態]

[State 1047, 重力]
type     = Veladd
trigger1 = Animelemtime(7) >= 0
Y        = 0.42

;-------------------------------------------------[終了]

[State 1047, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 9
value    = 1

[State 1047, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 1048
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / B版(空中) / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 1048]
Type    = S
Physics = S
velset  = 0,0
Anim    = 1048
ctrl    = 0

[State 1048, 接地]
type     = PosSet
trigger1 = Time = 0
Y        = 0

[State 1048, 効果音]
type     = PlaySnd
trigger1 = Time = 0
value    = s52,0

[State 1048, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / C版(空中) / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1055]
type     = A
movetype = A
physics  = N
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1055, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[移動]

[state 1055, 速度]
type     = Velmul
trigger1 = !time
X        = 0.1
Y        = 0.1

;-------------------------------------------------[演出]

[State 1045, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1055

;-------------------------------------------------[終了]

[state 1055, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1056
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / C版(空中) / 弾幕展開
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1056]
type     = A
movetype = A
physics  = N
anim     = 1056
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 1056, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 0
fvar(10) = -220

[state 1056, 変数]  ;回復停止
type     = varset
trigger1 = time = 0
fvar(12) = 120

;-------------------------------------------------[演出]

[State 1056, 効果音]
type     = PlaySnd
trigger1 = Time = 1
value    = s200, 2
channel  = 2

[State 1056, エフェクト] ;渦
type        = Helper
trigger1    = !time
name        = "effect-saiu"
ID          = 11055
postype     = P1
pos         = 0, -10
Stateno     = 11050
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 1056, 弾幕制御]
Type     = Varset
trigger1 = !time
var(0)   = 0

[State 1056, 弾幕制御]
Type     = VarAdd
trigger1 = Animelem = 1, >= 0
var(0)   = 1


[State 1056, 弾幕]
type        = Helper
trigger1    = fvar(30) < 2			;Lv2未満
trigger1    = (Animelemtime(1) >= 1) && (var(0)<19)
trigger2    = floor(fvar(30)) = 2	;Lv2
trigger2    = (Animelemtime(1) >= 1) && (var(0)<21)
trigger3    = floor(fvar(30)) = 3	;Lv3
trigger3    = (Animelemtime(1) >= 1) && (var(0)<23)
trigger4    = fvar(30)>= 4			;Lv4
trigger4    = (Animelemtime(1) >= 1) && (var(0)<25)
name        = "Skill-Taikyoku"
ID          = 11045
postype     = P1
pos         = 10-random%20, -45
Stateno     = 11040
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 1056, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 1058
Ctrl     = 0

[state 1056, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1057
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / C版(空中) / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1057]
type     = A
movetype = I
physics  = N
anim     = 1057
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[ステート状態]

[State 1057, 重力]
type     = Veladd
trigger1 = Animelemtime(7) >= 0
Y        = 0.42

;-------------------------------------------------[終了]

[State 1057, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 9
value    = 1

[State 1057, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 1058
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩雨 / C版(空中) / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 1058]
Type    = S
Physics = S
velset  = 0,0
Anim    = 1058
ctrl    = 0

[State 1058, 接地]
type     = PosSet
trigger1 = Time = 0
Y        = 0

[State 1058, 効果音]
type     = PlaySnd
trigger1 = Time = 0
value    = s52,0

[State 1058, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 彩雨 / クナイ弾
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11040]
MoveType    = A
Physics     = N
Anim        = 9999
SprPriority = 3

[state 11040]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
IgnoreHitPause = 1

;-------------------------------------------------[エフェクト]

[State 11040, 乱数]
type     = Varrandom
trigger1 = 1
v        = 0
range    = 2,10

[State 11040, 変数]
type     = Varset
trigger1 = 1
fvar(0)  = var(2)

[State 11040, 乱数]
type     = Varrandom
trigger1 = 1
v        = 1
range    = -2,2

[state 11040, 変数];アニメ指定
type       = varset
trigger1   = !time
var(50)    = (root,Var(0)%7)  ; 7で割ったあまり(0,1,2,3,4,5,6)

[State 11040, エフェクト]
type       = Explod
trigger1   = time%6 = 0
anim       = 7330+var(50)
postype    = P1
pos        = 0, 0
random     = 20,20
scale      = 0.75 ,0.75
vel        = var(1), var(1)
sprpriority = 3

;-------------------------------------------------[アニメ変更(色)]

[state 11040, アニメ変更]
type       = ChangeAnim
trigger1   = !time
value      = 11040+var(50)

;-------------------------------------------------[角度設定]

[State 11040, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 11040, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 0.5,0.5

;-------------------------------------------------[速度設定]

[State 11040, 乱数]; X速度
type     = Varrandom
trigger1 = !time
v        = 10
range    = -30,30

[State 11040, 変数]; X速度決定(地上)
type     = Varset
trigger1 = IsHelper(11040)
fvar(10) = 0.1 * var(10)

[State 11040, 変数]; X速度決定(空中)
type     = Varset
trigger1 = IsHelper(11045)
fvar(10) = (0.1 * var(10))+(0.1*(10-(random%21)))


[State 11040, 乱数]; Y速度
type     = Varrandom
trigger1 = !time
v        = 11
range    = -65,-45

[State 11040, 変数]; Y速度決定(地上)
type     = Varset
trigger1 = IsHelper(11040)
fvar(11) = 0.1 * var(11)

[State 11040, 変数]; Y速度決定(空中)
type     = Varset
trigger1 = IsHelper(11045)
fvar(11) = (0.1 * var(11))-(0.2*((random%11)))


[state 11040, 速度]
type     = VelSet
trigger1 = !time
X        =  fvar(10)
Y        =  fvar(11) * ifelse(Ishelper(11045), -1, 1)

[State 11040, 速度補正]
type     = Velset
trigger1 = Vel X = 0
X        = 1*(-1*random%2)

[State 11040, 減速]
type      = Velmul
trigger1  = vel X != 0
X         = 0.99

[State 11040, 減速]
type      = VelAdd
trigger1  = time
Y         = 0.15

[State 11040, 座標] ;位置にランダム性 (ただし速度準拠)
type      = PosAdd
trigger1  = !time && IsHelper(11040)
X         = floor((fvar(10))*5)
Y         = floor((fvar(11))*-1)

[State 11040, 座標] ;位置にランダム性 (ただし速度準拠)
type      = PosAdd
trigger1  = !time && IsHelper(11045)
X         = floor((fvar(10))*10)
Y         = floor((fvar(11))*1)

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

[State 11040, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor(22*root,Fvar(5)), Floor(4+(4*root,Fvar(35)))
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = s7030
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 10
guardsound          = s1, 0
ground.slidetime    = 17
ground.hittime      = 17
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17
ground.velocity     = -3
guard.velocity      = -3
air.velocity        = -3, -5
airguard.velocity   = -3, -5
air.fall            = 1
fall.recovertime    = Ceil(30*root,FVar(0)*(1+(0.5*root,var(7))))
getpower            = 30, 30
givepower           = Floor(22*root,Fvar(5)), 0
Gurad.Kill          = 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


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

[State 11040, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit = 1
;Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.97

[State 11040, 変数]  ;Rimit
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
fvar(20)       = -44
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

[State 11040, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 72
trigger2 = pos Y >= 10
value	 = 11041

[State 11040, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
Trigger1 = MoveContact = 1
Trigger2 = FrontEdgeBodyDist <= -50



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] 彩雨 クナイ / 消滅
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 11041]
MoveType = I
Anim     = 9999

[State 11041]
type	 = AssertSpecial
trigger1 = 1
flag	 = Noshadow

[State 11041, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA

[State 11041, 透過処理]
type	 = trans
trigger1 = 1
trans	 = add

;-------------------------------------------------[光の粒子]

[State 11041, 変数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = 1
V        = 20
Range    = -3,3

[State 11041, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State 10311, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(21) = Ifelse(var(21)=0,0.4, Ifelse(var(21)=1,0.35, Ifelse(var(21)=2,0.4, 0.6)))

[State 11040, エフェクト]
type       = Explod
trigger1   = time = 1
trigger2   = time = 2
trigger3   = time = 3
anim       = 7330+var(50)
postype    = P1
pos        = 0, 0
scale      = 1 ,1
Scale      = Fvar(21),Fvar(21)
vel        = var(20), var(21)
sprpriority = 3

[State 11041, ヘルパー消滅]
type	 = Destroyself
trigger1 = time >= 4


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 彩雨 / 渦エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11050]
Physics     = N
Anim        = 11050
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過]

[State 11045, 変数]
type     = VarAdd
trigger1 = (Root,StateNo != 1041)&&(Root,StateNo != 1046)
trigger1 = (Root,StateNo != 1051)&&(Root,StateNo != 1056)
;trigger1 = (Root,StateNo != 1047)&&(Root,StateNo != 1057)
trigger2 = (Root,MoveType = H)
var(2)   = 16

[state 11045, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(2), 256

;-------------------------------------------------[座標設定]

[state 11045, 本体に付属];地上
type     = BindToRoot
trigger1 = IsHelper(11050)
trigger1 = (Root,StateNo = 1041)||(Root,StateNo = 1051)
pos      = 0,-10

[state 11045, 本体に付属];空中
type     = BindToRoot
trigger1 = (Root,StateNo = 1046)||(Root,StateNo = 1056)
trigger1 = IsHelper(11055)
pos      = 0,-16

[state 11045, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 1.25, 1.25

;-------------------------------------------------[終了]

[State 11045, ヘルパー消滅]
type     = DestroySelf
trigger1 = var(2) > 256
trigger2 = (Root,MoveType = H)















;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓
; ６２３コマンド
;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 紅砲 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1100]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2


;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(31))

;-------------------------------------------------[キャンセル補正]

[State 1100, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1100, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1100

[State 1100, 効果音]
type     = PlaySnd
trigger1 = Time = 11
value    = s200, 15
channel  = 2

[State 1100, エフェクト]
Type           = Explod
Trigger1       = time = 10
Anim           = 4115
ID             = 4115
PosType        = P1
Pos            = -10, 0
OwnPal         = 1
Ontop          = 1
Vel            = 0, 0
Scale          = 0.5, 0.5
SprPriority    = 5
IgnoreHitPause = 1

[State 1100, エフェクト];砂煙
type        = Helper
trigger1    = time = 11
name        = "Skill-smoke"
ID          = 4125
postype     = P1
pos         = 45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1100, エフェクト];砂煙
type        = Helper
trigger1    = time = 11
name        = "Skill-smoke"
ID          = 4126
postype     = P1
pos         = -45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1100, エフェクト];砂煙
type        = Helper
trigger1    = time = 11
name        = "Skill-smoke"
ID          = 4127
postype     = P1
pos         = 25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1100, エフェクト];砂煙
type        = Helper
trigger1    = time = 11
name        = "Skill-smoke"
ID          = 4128
postype     = P1
pos         = -25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[霊力消費]

[state 1100, 変数]  ;霊力消費
type     = varadd
trigger1 = AnimElemTime(6) = 0 ;time = 11
fvar(10) = -220

[state 1100, 変数]  ;回復停止
type     = varset
trigger1 = AnimElemTime(6) = 0 ;time = 11
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1100, 弾幕]
type        = Helper
trigger1    = time = 11
name        = "Skill-kouhou"
ID          = 11100
postype     = P1
pos         = 45, -80
Stateno     = 11100
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1100, 弾幕]
type        = Helper
trigger1    = time = 11
name        = "Skill-kouhou"
ID          = 11101
postype     = P1
pos         = 45, -80
Stateno     = 11101
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1100, 弾幕]
type        = Helper
trigger1    = time = 11
name        = "Skill-kouhou"
ID          = 11102
postype     = P1
pos         = 45, -80
Stateno     = 11102
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開-2]

[State 1100, 弾幕] ;Lv2以上の追加弾
type        = Helper
trigger1    = time = 17
Trigger1    = !MoveContact
Trigger1    = fvar(35) >= 2
name        = "Skill-kouhou"
ID          = 11105
postype     = P1
pos         = 45, -80
Stateno     = 11105
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 1100, HitDef]
type                = HitDef
trigger1            = AnimElem = 6
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((120+(12*fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(3*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 31, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 31, 27)
air.hittime         = 34 + (7*var(7))
ground.velocity     = -1.5+(var(7)*-0.7), -11.5+(var(7)*-5)
guard.velocity      = -5
air.velocity        = -1.5+(var(7)*-0.7), -11.5+(var(7)*-5)
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
Gurad.Kill          = 0
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7))))
getpower            = 240, 160
givepower           = Floor(120*Fvar(5)), 0
ID                  = 1100
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -80, -75)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1100, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 1100, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 1100, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[state 1100, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 紅砲 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1110]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(31))

;-------------------------------------------------[キャンセル補正]

[State 1110, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[移動]

[State 1110, 速度]
type     = PosAdd
trigger1 = Animelem = 5
X        = 25

;-------------------------------------------------[演出]

[State 1110, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1110

[State 1110, 効果音]
type     = PlaySnd
trigger1 = Time = 18
value    = s200, 15
channel  = 2

[State 1110, エフェクト]
Type           = Explod
Trigger1       = time = 17
Anim           = 4115
ID             = 4115
PosType        = P1
Pos            = -10, 0
OwnPal         = 1
Ontop          = 1
Vel            = 0, 0
Scale          = 0.5, 0.5
SprPriority    = 5
IgnoreHitPause = 1

[State 1110, エフェクト];砂煙
type        = Helper
trigger1    = time = 18
name        = "Skill-smoke"
ID          = 4125
postype     = P1
pos         = 45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1110, エフェクト];砂煙
type        = Helper
trigger1    = time = 18
name        = "Skill-smoke"
ID          = 4126
postype     = P1
pos         = -45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1110, エフェクト];砂煙
type        = Helper
trigger1    = time = 18
name        = "Skill-smoke"
ID          = 4127
postype     = P1
pos         = 25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1110, エフェクト];砂煙
type        = Helper
trigger1    = time = 18
name        = "Skill-smoke"
ID          = 4128
postype     = P1
pos         = -25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[霊力消費]

[state 1110, 変数]  ;霊力消費
type     = varadd
trigger1 = AnimElemTime(6) = 0 ;time = 18
fvar(10) = -220

[state 1110, 変数]  ;回復停止
type     = varset
trigger1 = AnimElemTime(6) = 0 ;time = 18
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1110, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Skill-kouhou"
ID          = 11100
postype     = P1
pos         = 45, -80
Stateno     = 11100
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1110, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Skill-kouhou"
ID          = 11101
postype     = P1
pos         = 45, -80
Stateno     = 11101
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1110, 弾幕]
type        = Helper
trigger1    = time = 18
name        = "Skill-kouhou"
ID          = 11102
postype     = P1
pos         = 45, -80
Stateno     = 11102
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[弾幕展開-2]

[State 1110, 弾幕] ;Lv2以上の追加弾
type        = Helper
trigger1    = time = 24
Trigger1    = !MoveContact
Trigger1    = fvar(35) >= 2
name        = "Skill-kouhou"
ID          = 11105
postype     = P1
pos         = 45, -80
Stateno     = 11105
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 1110, HitDef]
type                = HitDef
trigger1            = AnimElem = 6
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((120+(12*fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(3*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 31, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 31, 27)
air.hittime         = 34 + (7*var(7))
ground.velocity     = -1.5+(var(7)*-0.7), -11.5+(var(7)*-5)
guard.velocity      = -5
air.velocity        = -1.5+(var(7)*-0.7), -11.5+(var(7)*-5)
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
Gurad.Kill          = 0
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7))))
getpower            = 240, 160
givepower           = Floor(120*Fvar(5)), 0
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -80, -75)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1110, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 1110, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 1110, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[state 1110, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 紅砲 / エフェクト(閃光)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11100]
Physics     = N
Anim        = 11100
SprPriority = 5

[State 11100]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 11100, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 11100, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,8]
fvar(1)   = 0.2

[State 11100, 透過用変数]
type     = VarAdd
trigger1 = time = [9,25]
fvar(1)   = 0.05

[State 11100, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.35+fvar(1)/4 , 0.7+fvar(1)/2
Value    = 35

;-------------------------------------------------[透過設定]
[State 11100, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 11100, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 11100, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 12

[State 11100, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 21
trigger2 = var(2) > 256


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 紅砲 / エフェクト(螺旋)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11101]
Physics     = N
Anim        = 11101
SprPriority = 5

[State 11101]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 11101, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 11101, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,8]
fvar(1)   = 0.2

[State 11101, 透過用変数]
type     = VarAdd
trigger1 = time = [9,25]
fvar(1)   = 0.06

[State 11101, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.35+fvar(1)/4 , 0.7+fvar(1)/2
Value    = 35

;-------------------------------------------------[透過設定]
[State 11101, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 11101, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 11101, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 12

[State 11101, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 21
trigger2 = var(2) > 256


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 紅砲 / エフェクト(輪)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11102]
Physics     = N
Anim        = 11102
SprPriority = 5

[State 11102]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 11102, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 11102, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,10]
fvar(1)   = 0.5

[State 11102, 透過用変数]
type     = VarAdd
trigger1 = time = [11,25]
fvar(1)   = 0.1

[State 11102, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.7+fvar(1)/4 , 1.4+fvar(1)/2
Value    = 35

;-------------------------------------------------[透過設定]
[State 11101, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 11101, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 11101, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 22

[State 11101, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 21
trigger2 = var(2) > 256



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 紅砲 / 飛び道具
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11105]
Physics     = N
MoveType    = A
Anim        = 11105
SprPriority = 5

[State 11105]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[透過処理]

[State 11105, 変数]
type     = Varadd
trigger1 = 1
var(1)   = 16

[state 11105, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
Alpha    = 256-var(1), 256

;-------------------------------------------------[角度セット]

[State 11105, 変数] 
Type     = VarSet
Trigger1 = !Time
fvar(1)  = -45

[State 11105, 速度]
Type     = VelSet
Trigger1 = 1
X        = 20*Cos(Pi*FVar(1)/180)
Y        = 20*Sin(Pi*FVar(1)/180)

[State 11105, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Value    = -FVar(1)
Scale    = 1+fvar(2), 0.5

[state 11105, 変数]
type     = Varadd
trigger1 = fvar(2) < 2
fvar(2)  = 0.05

;-------------------------------------------------[相殺設定]

[State 11105, HitBy]
Type     = notHitBy
Trigger1 = 1
Value    = SCA, AP
IgnoreHitPause = 1

[State 11105, HitOverride]
Type     = null;HitOverride
Trigger1 = 1
Attr     = SCA,AA,AP,AT
Stateno  = 10305
IgnoreHitPause = 1

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(root,Fvar(31))

;-------------------------------------------------[ヒット定義]

[State 11105, HitDef]
type                = HitDef
trigger1            = time > 1
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor((80+(8*fvar(35)))*root,Fvar(5)), Floor(20+(2*Fvar(35)))
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 24 + (7*root,var(7))
ground.hittime      = 24 + (7*root,var(7))
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24 + (7*root,var(7))
ground.velocity     = -10, -4
guard.velocity      = -12
air.velocity        = -10, -2.5
airguard.velocity   = -10, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*root,FVar(1)*(1+(0.5*root,var(7))))
getpower            = 120, 120
givepower           = Floor(80*root,Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
NoChainID           = 1100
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

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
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

[State 11105, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.80

[State 11105, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1


;-------------------------------------------------[各種終了]

[State 11105, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = var(1) > 255
Trigger2 = Time >= 60
Trigger3 = MoveContact
Trigger4 = FrontEdgeBodyDist <= -50










;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 紅寸勁 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1120]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(31))

;-------------------------------------------------[キャンセル補正]

[State 1120, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1120, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = Ifelse(fvar(31)>=4,1123, Ifelse(fvar(31)>=3,1122, Ifelse(fvar(31)>=2,1121,1120)))

[State 1120, 効果音]
type     = PlaySnd
trigger1 = Time = 5
value    = s200, 16
channel  = 2

[State 1120, 効果音]
type     = PlaySnd
trigger1 = Animelemtime(4)=0 ;Time = 30
value    = s200, 17
channel  = 2


[State 1120, エフェクト];砂煙
type        = Helper
trigger1    = Animelemtime(4)=0 ;Time = 30
name        = "Skill-smoke"
ID          = 4125
postype     = P1
pos         = 45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1120, エフェクト];砂煙
type        = Helper
trigger1    = Animelemtime(4)=0 ;Time = 30
name        = "Skill-smoke"
ID          = 4126
postype     = P1
pos         = -45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1120, エフェクト];砂煙
type        = Helper
trigger1    = Animelemtime(4)=0 ;Time = 30
name        = "Skill-smoke"
ID          = 4127
postype     = P1
pos         = 25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1120, エフェクト];砂煙
type        = Helper
trigger1    = Animelemtime(4)=0 ;Time = 30
name        = "Skill-smoke"
ID          = 4128
postype     = P1
pos         = -25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[霊力消費]

[state 1120, 変数]  ;霊力消費
type     = varadd
trigger1 = Animelemtime(4)=0 ;time = 30
fvar(10) = -220

[state 1120, 変数]  ;回復停止
type     = varset
trigger1 = Animelemtime(4)=0 ;time = 30
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1120, 弾幕]
type        = Helper
trigger1    = Animelemtime(4)=0 ;time = 30
name        = "Skill-kouhou"
ID          = 11120
postype     = P1
pos         = 40, -40
Stateno     = 11120
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1120, 弾幕]
type        = Helper
trigger1    = Animelemtime(4)=0 ;time = 30
name        = "Skill-kouhou"
ID          = 11122
postype     = P1
pos         = 40, -40
Stateno     = 11121
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 1120, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((130+(13*fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(32+(3*fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+27
guard.hittime       = 0+27
air.hittime         = 34 + (7*var(7))
ground.velocity     = -15.5, -7.5
guard.velocity      = -10
air.velocity        = -15.5, -7.5
airguard.velocity   = -7, -3
fall                = 1
air.fall            = 1
Gurad.Kill          = 0
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7))))
getpower            = 240, 160
givepower           = Floor(130*Fvar(5)), 0
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -80, -75)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1120, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.70

[State 1120, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1120, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[カウンターヒット]

[State 1120, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[state 1120, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 紅寸勁 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1130]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(31))

;-------------------------------------------------[キャンセル補正]

[State 1130, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1130, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = Ifelse(fvar(31)>=4,1133, Ifelse(fvar(31)>=3,1132, Ifelse(fvar(31)>=2,1131,1130)))

[State 1130, 効果音]
type     = PlaySnd
trigger1 = Time = 5
value    = s200, 16
channel  = 2

[State 1130, 効果音]
type     = PlaySnd
trigger1 = AnimelemTime(4) = 0
value    = s200, 17
channel  = 2

[State 1130, エフェクト];砂煙
type        = Helper
trigger1    = AnimelemTime(4) = 0
name        = "Skill-smoke"
ID          = 4125
postype     = P1
pos         = 45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1130, エフェクト];砂煙
type        = Helper
trigger1    = AnimelemTime(4) = 0
name        = "Skill-smoke"
ID          = 4126
postype     = P1
pos         = -45, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1130, エフェクト];砂煙
type        = Helper
trigger1    = AnimelemTime(4) = 0
name        = "Skill-smoke"
ID          = 4127
postype     = P1
pos         = 25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1130, エフェクト];砂煙
type        = Helper
trigger1    = AnimelemTime(4) = 0
name        = "Skill-smoke"
ID          = 4128
postype     = P1
pos         = -25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[霊力消費]

[state 1130, 変数]  ;霊力消費
type     = varadd
trigger1 = AnimelemTime(4) = 0
fvar(10) = -220

[state 1130, 変数]  ;回復停止
type     = varset
trigger1 = AnimelemTime(4) = 0
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1130, 弾幕]
type        = Helper
trigger1    = AnimelemTime(4) = 0
name        = "Skill-kouhou"
ID          = 11120
postype     = P1
pos         = 40, -40
Stateno     = 11120
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1130, 弾幕]
type        = Helper
trigger1    = AnimelemTime(4) = 0
name        = "Skill-kouhou"
ID          = 11122
postype     = P1
pos         = 40, -40
Stateno     = 11121
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 1130, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = S, SA
hitflag             = MAF
guardflag           = 
damage              = Floor((130+(13*fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(32+(3*fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+27
guard.hittime       = 0+27
air.hittime         = 34 + (7*var(7))
ground.velocity     = -15.5, -7.5
guard.velocity      = -10
air.velocity        = -15.5, -7.5
airguard.velocity   = -7, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(130*Fvar(5)), 0
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -80, -75)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1130, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.70

[State 1130, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1130, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[カウンターヒット]

[State 1130, エフェクト]
Type     = Helper
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[相手制御]

[State a, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8040
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[state 1130, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 紅寸勁 / エフェクト(閃光)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11120]
Physics     = N
Anim        = 11100
SprPriority = 5

[State 11120]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 11120, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 11120, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,8]
fvar(1)   = 0.2

[State 11120, 透過用変数]
type     = VarAdd
trigger1 = time = [9,25]
fvar(1)   = 0.05

[State 11120, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.2+fvar(1)/4 , 0.6+fvar(1)/2
;Value    = 35

;-------------------------------------------------[透過設定]

[State 11120, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 11120, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 11120, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 16

;-------------------------------------------------[エフェクト-パターン1]

[State 10350, 乱数] ;速度用
type     = Varrandom
trigger1 = 1
v        = 10
range    = 3, 5

[State 10350, 乱数] ;速度用
type     = Varrandom
trigger1 = 1
v        = 11
range    = -3, -1

[State 10350, 乱数] ;サイズ用
type     = Varrandom
trigger1 = 1
v        = 20
range    = 0,6

[State 10350, 変数] ;サイズ(大きいの多め)
type     = VarSet
trigger1 = 1
fv       = 21
value    = ifelse(Var(20)!=6, 1, 0.5)

[State 10350, エフェクト]
type       = Explod
trigger1   = Time
anim       = 7320
postype    = P1
pos        = 10-(random%30), 10-(random%30)
random     = 10,30
scale      = fvar(21) ,fvar(21)
vel        = var(10), var(11)/2
IgnoreHitPause = 1
Persistent = 6
sprpriority = 3

[State 10350, エフェクト]
type       = Explod
trigger1   = Time
anim       = 7320
postype    = P1
pos        = 0, -10-(random%30)
random     = 10,30
scale      = fvar(21) ,fvar(21)
vel        = -var(10), var(11)/2
IgnoreHitPause = 1
Persistent = 5
sprpriority = 3

;-------------------------------------------------[終了]

[State 11120, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 21
trigger2 = var(2) > 256
trigger3 = root,MoveType = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 紅寸勁 / エフェクト(輪)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11121]
Physics     = N
Anim        = 11102
SprPriority = 5

[State 11121]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 11121, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 11121, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,10]
fvar(1)   = 0.25

[State 11121, 透過用変数]
type     = VarAdd
trigger1 = time = [11,25]
fvar(1)   = 0.1

[State 11121, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.2+fvar(1)/4 , 0.6+fvar(1)/2


;-------------------------------------------------[透過設定]
[State 11121, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 11121, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 11121, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 22

[State 11121, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 21
trigger2 = var(2) > 256
trigger3 = root,MoveType = H







;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 虎勁 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1140]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1140, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[演出]

[State 1140, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1140

[State 1140, 効果音]
type     = PlaySnd
trigger1 = Time = 7
value    = s200, 18

[State 1140, エフェクト]
type        = Helper
trigger1    = (time = 7)
trigger2    = (time = 15)
trigger3    = (time = 23)
name        = "Skill-Kokei"
ID          = 11141
postype     = P1
pos         = -10, 0
Stateno     = 11141
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1

[State 1140, エフェクト]
type        = Helper
trigger1    = (time = 7)
name        = "Skill-Kokei"
ID          = 11142
postype     = P1
pos         = -10, 0
Stateno     = 11142
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1140, エフェクト]
type        = Helper
trigger1    = (time = 7)
name        = "Skill-Kokei"
ID          = 11140
postype     = P1
pos         = -10, 0
Stateno     = 11140
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[変数処理]

[state a, 虎勁 効果時間]
type     = varset
trigger1 = !time
var(16)  = 0

[state a, 虎勁 効果時間]
type     = varset
trigger1 = AnimelemTime(3)=0
var(16)  = 360+Ifelse(fvar(35)=2,60,Ifelse(fvar(35)=3,120,Ifelse(fvar(35)>=4,240,0)))


;-------------------------------------------------[霊力消費]

[state 1140, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 7
fvar(10) = -220

[state 1140, 変数]  ;回復停止
type     = varset
trigger1 = time = 7
fvar(12) = 120

;-------------------------------------------------[ステート移行]

[state 1140, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 虎勁 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1150]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1150, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[演出]

[State 1150, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1140

[State 1150, 効果音]
type     = PlaySnd
trigger1 = Time = 9
value    = s200, 18

[State 1150, エフェクト]
type        = Helper
trigger1    = (time = 9)
trigger2    = (time = 17)
trigger3    = (time = 25)
name        = "Skill-Kokei"
ID          = 11141
postype     = P1
pos         = -10, 0
Stateno     = 11141
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1

[State 1150, エフェクト]
type        = Helper
trigger1    = (time = 9)
name        = "Skill-Kokei"
ID          = 11142
postype     = P1
pos         = -10, 0
Stateno     = 11142
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1150, エフェクト]
type        = Helper
trigger1    = (time = 9)
name        = "Skill-Kokei"
ID          = 11140
postype     = P1
pos         = -10, 0
Stateno     = 11140
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[変数処理]

[state a, 虎勁 効果時間]
type     = varset
trigger1 = !time
var(16)  = 0

[state a, 虎勁 効果時間]
type     = varset
trigger1 = AnimelemTime(3)=0
var(16)  = 360+Ifelse(fvar(35)=2,60,Ifelse(fvar(35)=3,120,Ifelse(fvar(35)>=4,240,0)))


;-------------------------------------------------[霊力消費]

[state 1150, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 9
fvar(10) = -220

[state 1150, 変数]  ;回復停止
type     = varset
trigger1 = time = 9
fvar(12) = 120

;-------------------------------------------------[ステート移行]

[state 1150, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 虎勁 / エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 11140]
type    = A
physics = N
anim    = 11140
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[サイズ設定]

[state 11140, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.5*(1+time*0.1), 0.5

;-------------------------------------------------[透過設定]

[State 11140, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256-var(0),256

[state 11140, 変数]
type     = VarAdd
trigger1 = 1
var(0)   = 18

[State 11140, ヘルパー消滅]
type     = DestroySelf
trigger1 = Var(0) >= 256
trigger2 = Root,Movetype = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 虎勁 / オーラ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 11141]
type    = A
physics = N
anim    = 11141
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[サイズ設定]

[state 11141, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.85*(1-time*0.04), 0.8*(1+time*0.05)

;-------------------------------------------------[透過設定]
[State 11141, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256-var(0),256

[state 11141, 変数]
type     = VarAdd
trigger1 = 1
v = 0
value = 22

[State 11141, ヘルパー消滅]
type = DestroySelf
trigger1 = Var(0) >= 256
trigger2 = Root,Movetype = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 美鈴ゲイザー / オーラ2
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 11142]
type    = A
physics = N
anim    = 11142
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[サイズ設定]

[State 11141, サイズ変更]
type     = AngleDraw
trigger1 = 1
scale    = 0.7*(1+((time)*0.06)),0.7*(1+((time)*0.06))

;-------------------------------------------------[透過設定]

[State 11142, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256-var(0),256

[state 11142, 変数]
type     = VarAdd
trigger1 = time > 0
var(0)   = 16

[State 11142, ヘルパー消滅]
type     = DestroySelf
trigger1 = var(0) > 256
trigger2 = Root,Movetype = H







;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓
; ２１４コマンド
;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 螺光歩 / B版 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1200]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1200, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[演出]

[State 1200, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1200

[State 1200, 効果音]
type     = PlaySnd
trigger1 = Time = 25
value    = s200, 10
channel  = 2

[State 1200, 速度]
type     = PosAdd
trigger1 = Animelem = 3
X        = 20

[State 1200, 速度]
type     = PosAdd
trigger1 = Animelem = 4
X        = 25

;-------------------------------------------------[エフェクト]

[State 1200, エフェクト]
Type           = Explod
Trigger1       = time = 25
Anim           = 11202
ID             = 11202
PosType        = P1
Pos            = -10, 0
OwnPal         = 1
Ontop          = 1
Vel            = 0, 0
Scale          = 0.75, 0.75
SprPriority    = 5
persistent     = 0
IgnoreHitPause = 1

[State 1200, エフェクト]
type        = Helper
trigger1    = time = 24
name        = "Skill-rakouho"
ID          = 11200
postype     = P1
pos         = 45, 0
Stateno     = 11200
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1201, エフェクト]
Type     = Helper
Trigger1 = Time = 24
Name     = "Skill-rakouo"
Stateno  = 11201
ID       = 11201
Pos      = 40,-50
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1

;-------------------------------------------------[移動]

[state 1200, ステート状態]
Type      = StateTypeSet
trigger1  = animelemtime(8) >= 0
trigger1  = Pos Y < 0
statetype = A
physics   = N

[State 1200, 速度]
Type     = VelSet
Trigger1 = AnimElem = 8
X        = 6
Y        = -2

[State 1200, 速度]
Type     = null;Veladd
Trigger1 = Statetype = A
Y        = 0.25

;-------------------------------------------------[霊力消費]

[state 1200, 変数]  ;霊力消費
type     = varadd
trigger1 = Animelemtime(8)=0 ;time = 25
fvar(10) = -220

[state 1200, 変数]  ;回復停止
type     = varset
trigger1 = Animelemtime(8)=0 ;time = 25
fvar(12) = 120

;-------------------------------------------------[グレイズ処理]

[State 1200, 無敵]
Type     = NotHitBy
Trigger1 = Time > 25
Value    = , AP
Time     = 1

;-------------------------------------------------[ヒット制御]

[State 1200, ヒット判定-変数]
Type           = VarSet
Trigger1       = !time
Persistent     = 0
IgnoreHitPause = 1
var(15)        = 0

[State 1200, ヒット判定-変数]
Type     = VarSet
trigger1 = Movecontact
Trigger1 = AnimElem = 8,>0
var(15)  = 1

[State 1200, フラグリセット]
Type     = MoveHitReset
Trigger1 = MoveContact = 1

;-------------------------------------------------[ヒット定義]

[State 1200, HitDef]
type                = HitDef
triggerAll          = fvar(35) >= 3
trigger1            = AnimElem = 5, <0
attr                = S, SA
hitflag             = MAF
guardflag           = L
damage              = Floor(10*Fvar(5)*(1+(0.33*var(7)))), 2
animtype            = Hard
ground.type         = Low
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -1+(-1*var(7))
guard.velocity      = -5
air.velocity        = -1+(-1*var(7)), -3.2
airguard.velocity   = -4, -3
fall                = 0
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7))))
getpower            = 40, 20
givepower           = Floor(10*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
ID                  = 1200
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7


[State 1200, HitDef]
type                = HitDef
triggerAll          = !var(15)
trigger1            = AnimElem = 8, >=0
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((120+(12*Fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(7*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3+(-6*var(7)), -6.5
guard.velocity      = -10
air.velocity        = -12.3+(-6*var(7)), -6.5
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(120*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
ID                  = 1201
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = AnimElem = 5,<0
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 30,IfElse(EnemyNear,StateType = A, -70, -60)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = AnimElem = 8,>0
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 30,IfElse(EnemyNear,StateType = A, -70, -60)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = AnimElem = 5,<0
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 0, 10)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = AnimElem = 8,>0
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1200, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Trigger1       = NumTarget(1200) > 0
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.99

[State 1200, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Trigger1       = NumTarget(1201) > 0
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.825


[State 1200, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Trigger1       = NumTarget(1201) > 0
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8


[State 1200, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Trigger1       = NumTarget(1201) > 0
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = AnimElem = 8, >0
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = AnimElem = 8, >0
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = AnimElem = 8, >0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State 1200, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[相手制御]

[State 1200, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget(1201) > 0
Trigger1   = MoveHit=1 && var(7) != 0
Value      = 8040
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[ステート移行]

[state 1200, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1201
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 螺光歩 / B版 / 移動中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1201]
type     = A
movetype = A
physics  = N
ctrl     = 0
Anim     = 1201
sprpriority = 2

;-------------------------------------------------[グレイズ処理]

[State 1201, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[速度]

[State 1201, 速度]
Type     = Velset
Trigger1 = 1
X        = 6

[State 1201, 速度]
Type     = Veladd
Trigger1 = 1
Y        = 0.25

;-------------------------------------------------[エフェクト]

[State 1201, エフェクト]
Type     = Helper
Trigger1 = Time%4 = 0
Name     = "Skill-rakouo"
Stateno  = 11201
ID       = 11201
Pos      = 40,-50
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1


;-------------------------------------------------[ヒット定義]

[State 1201, HitDef]
type                = HitDef
trigger1            = !var(15)
attr                = S, SA
hitflag             = MAF
guardflag           = MA
damage              = Floor((100+(10*fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(25+(6*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3+(-6*var(7)), -6.5
guard.velocity      = -10
air.velocity        = -12.3+(-6*var(7)), -6.5
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(100*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
ID                  = 1202
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 45,IfElse(EnemyNear,StateType = A, -70, -60)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1201, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 1201, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 1201, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[ヒット制御]

[State 1201, ヒット判定-変数]
Type     = VarSet
trigger1 = MoveContact
var(15)  = 1

;-------------------------------------------------[カウンターヒット]

[State 1201, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[相手制御]

[State 1201, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget(1202) > 0
Trigger1   = MoveHit=1 && var(7) != 0
Value      = 8040
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1201, ステート変更]
type     = ChangeState
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0 
value    = 1202


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 螺光歩 / B版 / 着地
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1202]
type     = S
movetype = I
physics  = S
velset   = 0, 0
Anim     = 1202
ctrl     = 0
sprpriority = 2

[State 1202, 接地]
type     = PosSet
trigger1 = !Time
Y        = 0

[State 1202, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 螺光歩 / C版 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1210]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1210, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[演出]

[State 1210, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1210

[State 1200, 効果音]
type     = PlaySnd
trigger1 = Time = 25
value    = s200, 10
channel  = 2

[State 1210, 速度]
type     = PosAdd
trigger1 = Animelem = 3
X        = 20

[State 1210, 速度]
type     = PosAdd
trigger1 = Animelem = 4
X        = 25

;-------------------------------------------------[エフェクト]

[State 1210, エフェクト]
Type           = Explod
Trigger1       = time = 25
Anim           = 11202
ID             = 11202
PosType        = P1
Pos            = -10, 0
OwnPal         = 1
Ontop          = 1
Vel            = 0, 0
Scale          = 0.75, 0.75
SprPriority    = 5
persistent     = 0
IgnoreHitPause = 1

[State 1210, エフェクト]
type        = Helper
trigger1    = time = 24
name        = "Skill-rakouho"
ID          = 11200
postype     = P1
pos         = 45, 0
Stateno     = 11200
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1210, エフェクト]
Type     = Helper
Trigger1 = Time = 24
Name     = "Skill-rakouo"
Stateno  = 11201
ID       = 11201
Pos      = 40,-50
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1

;-------------------------------------------------[移動]

[state 1210, ステート状態]
Type      = StateTypeSet
trigger1  = animelemtime(8) >= 0
trigger1  = Pos Y < 0
statetype = A
physics   = N

[State 1210, 速度]
Type     = VelSet
Trigger1 = AnimElem = 8
X        = 9
Y        = -2

[State 1210, 速度]
Type     = null;Veladd
Trigger1 = Statetype = A
Y        = 0.25

;-------------------------------------------------[霊力消費]

[state 1210, 変数]  ;霊力消費
type     = varadd
trigger1 = Animelemtime(8)=0 ;time = 26
fvar(10) = -220

[state 1210, 変数]  ;回復停止
type     = varset
trigger1 = Animelemtime(8)=0 ;time = 26
fvar(12) = 120

;-------------------------------------------------[グレイズ処理]

[State 1210, 無敵]
Type     = NotHitBy
Trigger1 = Time > 26
Value    = , AP
Time     = 1

;-------------------------------------------------[ヒット制御]

[State 1210, ヒット判定-変数]
Type           = VarSet
Trigger1       = !time
Persistent     = 0
IgnoreHitPause = 1
var(15)        = 0

[State 1210, ヒット判定-変数]
Type     = VarSet
trigger1 = Movecontact
Trigger1 = AnimElem = 8,>0
var(15)  = 1

[State 1210, フラグリセット]
Type     = MoveHitReset
Trigger1 = MoveContact = 1

;-------------------------------------------------[ヒット定義]

[State 1210, HitDef]
type                = HitDef
triggerAll          = Fvar(35) >= 3
trigger1            = AnimElem = 5, <0
attr                = S, SA
hitflag             = MAF
guardflag           = L
damage              = Floor(10*Fvar(5)*(1+(0.33*var(7)))), 2
animtype            = Hard
ground.type         = Low
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -1+(-1*var(7))
guard.velocity      = -5
air.velocity        = -1+(-1*var(7)), -3.2
airguard.velocity   = -4, -3
fall                = 0
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7))))
getpower            = 40, 20
givepower           = Floor(10*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
ID                  = 1200
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

[State 1210, HitDef]
type                = HitDef
triggerAll          = !var(15)
trigger1            = AnimElem = 8, >=0
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((125+(12*fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(7*Fvar(35)))
animtype            = Hard
ground.type         = Low
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3+(-6*var(7)), -6.5
guard.velocity      = -10
air.velocity        = -12.3+(-6*var(7)), -6.5
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(125*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
ID                  = 1201
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = AnimElem = 5,<0
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 30,IfElse(EnemyNear,StateType = A, -70, -60)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = AnimElem = 8,>0
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 30,IfElse(EnemyNear,StateType = A, -70, -60)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = AnimElem = 5,<0
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 0, 10)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = AnimElem = 8,>0
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1210, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Trigger1       = NumTarget(1200) > 0
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.99

[State 1210, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Trigger1       = NumTarget(1201) > 0
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.825


[State 1210, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Trigger1       = NumTarget(1201) > 0
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8


[State 1210, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Trigger1       = NumTarget(1201) > 0
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = AnimElem = 8, >0
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = AnimElem = 8, >0
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = AnimElem = 8, >0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[相手制御]

[State 1210, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget(1201) > 0
Trigger1   = MoveHit && var(7) != 0
Value      = 8040
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[ステート移行]

[state 1210, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 1211
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 螺光歩 / C版 / 移動中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1211]
type     = A
movetype = A
physics  = N
ctrl     = 0
Anim     = 1211
sprpriority = 2

;-------------------------------------------------[グレイズ処理]

[State 1201, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[速度]
[State 1211, 速度]
Type     = Velset
Trigger1 = 1
X        = 9

[State 1211, 速度]
Type     = Veladd
Trigger1 = 1
Y        = 0.25

;-------------------------------------------------[エフェクト]

[State 1211, エフェクト]
Type     = Helper
Trigger1 = Time%4 = 0
Name     = "Skill-rakouo"
Stateno  = 11201
ID       = 11201
Pos      = 40,-50
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1


;-------------------------------------------------[ヒット定義]

[State 1211, HitDef]
type                = HitDef
trigger1            = !var(15)
attr                = S, SA
hitflag             = MAF
guardflag           = MA
damage              = Floor((110+(11*fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(25+(6*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3+(-6*var(7)), -6.5
guard.velocity      = -10
air.velocity        = -12.3+(-6*var(7)), -6.5
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(110*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
ID                  = 1202
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 45,IfElse(EnemyNear,StateType = A, -70, -60)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1211, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 1211, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 1211, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[ヒット制御]

[State 1211, ヒット判定-変数]
Type     = VarSet
trigger1 = MoveContact
var(15)  = 1

;-------------------------------------------------[カウンターヒット]

[State 1211, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[相手制御]

[State 1211, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget(1202) > 0
Trigger1   = MoveHit=1 && var(7) != 0
Value      = 8040
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1211, ステート変更]
type     = ChangeState
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0 
value    = 1212


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 螺光歩 / C版 / 着地
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1212]
type     = S
movetype = I
physics  = S
velset   = 0, 0
Anim     = 1212
ctrl     = 0
sprpriority = 2

[State 1212, 接地]
type     = PosSet
trigger1 = !Time
Y        = 0

[State 1212, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 螺光歩 / 練気
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11200]
type     = A
movetype = I
physics  = N
anim     = 11200
ctrl     = 0
sprpriority = 7

[state 11200]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 11200, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[移動設定]

[state 11200, 本体に付属]
type     = BindToRoot
trigger1 = 1
pos      = 65,-55

;-------------------------------------------------[エフェクト-パターン1]

[State 11200, 乱数] ;速度用
type     = Varrandom
trigger1 = 1
v        = 10
range    = -2, -2

[State 11200, 乱数] ;速度用
type     = Varrandom
trigger1 = 1
v        = 11
range    = -3, -1

[State 11200, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 50
range    = 0,6

[State 11200, 乱数] ;サイズ用
type     = Varrandom
trigger1 = 1
v        = 20
range    = 0,6

[State 11200, 変数] ;サイズ(大きいの多め)
type     = VarSet
trigger1 = 1
fv       = 21
value    = ifelse(Var(20)!=6, 1, 0.5)

[State 11200, エフェクト]
type       = Explod
trigger1   = (time%3 = 0)
anim       = 7320 + var(50)
postype    = P1
pos        = -10, 0-(random%10)
random     = 10,40
scale      = fvar(21) ,fvar(21)
vel        = var(10), var(11)/2
Accel      = 0, 0.2
sprpriority = 3

;---------------------[透過用]
[state a]
type = varset
trigger1 = !time
var(1)   = 0

[state a]
type     = varadd
trigger1 = Time%4 = 0
var(1)   = 10

[State 11200, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.3+abs(0.1*Cos(Var(1))), 0.3+abs(0.1*Cos(Var(1)));0.15+abs(0.1*Cos(Var(1))), 0.15+abs(0.1*Cos(Var(1)))

;-------------------------------------------------[終了]

[State 11200, ステート変更]
type     = ChangeState
trigger1 = (root,StateNo=1202)||(root,StateNo=1212)
value    = 11205
ctrl     = 0

[State 11200, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = root,MoveType = H
Trigger2 = Root,stateNo != [1200,1215]


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 螺光歩 / 練気 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11205]
type     = A
movetype = I
physics  = N
ctrl     = 0
sprpriority = 7

[state 11205]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[位置設定]

[state 11200, 本体に付属]
type     = BindToRoot
trigger1 = root,Animelem = 1
pos      = 50,-55

[state 11200, 本体に付属]
type     = BindToRoot
trigger1 = root,Animelem = 2
pos      = 0,-45

;-------------------------------------------------[透過設定]

[State 11205, 変数]
type     = VarAdd
trigger1 = 1
var(2)   = 45

[state 11205, 透過]
type     = Trans
trigger1 = 1
trans    = addalpha
alpha    = 256-var(2), 256

;-------------------------------------------------[サイズ設定]

[state 11205, 変数]
type     = varset
trigger1 = !time
var(3)   = 0

[state 11205, 変数]
type     = varadd
trigger1 = 1
var(3)   = 1

[State 11205, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.15-var(3)*0.01 ,0.15-var(3)*0.01

;-------------------------------------------------[終了]

[State 11205, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time >= 5
Trigger2 = root,MoveType = H
Trigger3 = Root,stateNo != [1200,1215]



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 螺光歩 / 輪
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11201]
type     = A
movetype = I
physics  = N
ctrl     = 0
Anim     = 11201
sprpriority = 7

[state 11201]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過設定]

[State 11201, 変数]
type     = VarAdd
trigger1 = time >= 6
var(2)   = 15

[state 11201, 透過]
type     = Trans
trigger1 = 1
trans    = addalpha
alpha    = 256-var(2), 256

;-------------------------------------------------[サイズ設定]

[State 11205, 設定反映]
type     = AngleDraw
trigger1 = 1
value    = time*1
scale    = 0.125, 0.25

;-------------------------------------------------[終了]

[State 11205, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time >= 66
Trigger2 = var(2) >= 256
Trigger3 = root,MoveType = H









;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 烈虹拳 / B版 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1220]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1220, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1220, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1220

;-------------------------------------------------[終了]

[State 1220, ステート変更]
type     = ChangeState
Trigger1 = AnimTime = 0
value    = 1221
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 烈虹拳 / B版 / 突き
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1221]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 1221, 変数]  ;霊力消費
type     = varadd
trigger1 = !time
fvar(10) = -220

[state 1221, 変数]  ;回復停止
type     = varset
trigger1 = !time
fvar(12) = 120

;-------------------------------------------------[演出-1]

[State 1221, 効果音]
type     = PlaySnd
trigger1 = Time%3 = 0
value    = s200, 11
channel  = 2

[State 1221, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1221

;-------------------------------------------------[演出-2]

[State 1221, 変数];弾幕設定用
type     = VarSet
Trigger1 = !time
var(0)   = 0

[State 1221, 変数];弾幕設定用
type     = VarAdd
Trigger1 = time = 3
Trigger2 = time = 6
Trigger3 = time = 9
Trigger4 = time = 12
Trigger5 = time = 15
var(0)   = 1

;-------------------------------------------------[弾幕展開]

[State 1221, 弾幕] ;上
type        = Helper
trigger1    = time%3 = 0
name        = "rekkou-ken"
ID          = 11220
postype     = P1
pos         = 40, -50
Stateno     = 11220
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1


[State 1221, 弾幕] ;下
type        = Helper
trigger1    = time%3 = 0
name        = "rekkou-ken"
ID          = 11221
postype     = P1
pos         = 40, -50
Stateno     = 11220
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1


;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[終了]

[State 1221, ステート変更]
type     = ChangeState
trigger1 = fvar(35) < 3
Trigger1 = Time = 17
value    = 1222
ctrl     = 0

[State 1221, ステート変更]
type     = ChangeState
trigger1 = fvar(35) >= 3
Trigger1 = Time = 23
value    = 1222
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 烈虹拳 / B版 / 裏拳
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1222]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[演出-1]

[State 1222, 効果音]
type     = PlaySnd
trigger1 = Animelem = 3
value    = s200, 12
channel  = 2

[State 1222, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1222

[State 1222, 画面振動]
type     = EnvShake
trigger1 = Animelem = 3
time     = 10
freq     = 40
ampl     = -5

;-------------------------------------------------[ヒット定義]

[State 1222, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((80+(8*fvar(35)))*Fvar(5)), Floor(20+(2*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24
ground.velocity     = -12.5, -5
guard.velocity      = -10
air.velocity        = -12.5, -5
airguard.velocity   = -10, -2
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 160, 120
givepower           = Floor(80*Fvar(5)), 0
Gurad.Kill          = 0
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

[State 1222, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit=1
Value      = 8050
Persistent = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -60, -55)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1222, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 1222, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1222, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[終了]

[state 1222, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 烈虹拳 / C版 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1230]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1230, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1230, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1230

;-------------------------------------------------[終了]

[State 1230, ステート変更]
type     = ChangeState
Trigger1 = AnimTime = 0
value    = 1231
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 烈虹拳 / C版 / 突き
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1231]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[霊力消費]

[state 1231, 変数]  ;霊力消費
type     = varadd
trigger1 = !time
fvar(10) = -220

[state 1231, 変数]  ;回復停止
type     = varset
trigger1 = !time
fvar(12) = 120

;-------------------------------------------------[演出-1]

[State 1231, 効果音]
type     = PlaySnd
trigger1 = Time%3 = 0
value    = s200, 11
channel  = 2

[State 1231, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1231

;-------------------------------------------------[演出-2]

[State 1231, 変数];弾幕設定用
type     = VarSet
Trigger1 = !time
var(0)   = 0

[State 1231, 変数];弾幕設定用
type     = VarAdd
Trigger1 = time = 3
Trigger2 = time = 6
Trigger3 = time = 9
Trigger4 = time = 12
Trigger5 = time = 15
var(0)   = 1

;-------------------------------------------------[弾幕展開]

[State 1231, 弾幕] ;上
type        = Helper
trigger1    = time%3 = 0
name        = "rekkou-ken"
ID          = 11230
postype     = P1
pos         = 40, -50
Stateno     = 11230
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1


[State 1231, 弾幕] ;下
type        = Helper
trigger1    = time%3 = 0
name        = "rekkou-ken"
ID          = 11231
postype     = P1
pos         = 40, -50
Stateno     = 11230
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1


;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[終了]

[State 1231, ステート変更]
type     = ChangeState
trigger1 = fvar(35) < 3
Trigger1 = Time = 17
value    = 1232
ctrl     = 0

[State 1231, ステート変更]
type     = ChangeState
trigger1 = fvar(35) >= 3
Trigger1 = Time = 23
value    = 1232
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 烈虹拳 / C版 / 裏拳
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1232]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[演出-1]

[State 1232, 効果音]
type     = PlaySnd
trigger1 = Animelem = 3
value    = s200, 12
channel  = 2

[State 1232, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1232

[State 1232, 画面振動]
type     = EnvShake
trigger1 = Animelem = 3
time     = 10
freq     = 40
ampl     = -5

;-------------------------------------------------[ヒット定義]

[State 1232, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((100+(10*fvar(35)))*Fvar(5)), Floor(25+(2*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24
ground.velocity     = -12.5, -5
guard.velocity      = -10
air.velocity        = -12.5, -5
airguard.velocity   = -10, -2
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 160, 120
givepower           = Floor(100*root,Fvar(5)), 0
Gurad.Kill          = 0
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

[State 1232, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit=1
Value      = 8050
Persistent = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -60, -55)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1232, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 1232, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1232, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[終了]

[state 1232, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 烈虹拳 / クナイ弾 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11220]
MoveType    = A
Physics     = N
Anim        = 9999
SprPriority = 3

[state 11220]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
IgnoreHitPause = 1

[state 11220]
type     = Trans
trigger1 = 1
trans    = add

;-------------------------------------------------[アニメ設定]

[State 11220, 変数] ;本体と同期
type     = VarSet
trigger1 = !time
v        = 2
value    = root,var(0)

[state 11220, アニメ変更]
type       = ChangeAnim
trigger1   = !time
value      = 10310 + var(2)

[state 11220, 位置設定]
type       = PosAdd
trigger1   = !time
X          = -0.1*(random%8)
Y          = (random%8)

;-------------------------------------------------[エフェクト]

[State 11220, 乱数]
type     = Varrandom
trigger1 = 1
v        = 0
range    = 2,10

[State 11220, 変数]
type     = Varset
trigger1 = 1
fvar(0)  = var(2)

[State 11220, 乱数]
type     = Varrandom
trigger1 = 1
v        = 1
range    = -2,2

[state 10310, 変数];アニメ指定
type       = varset
trigger1   = !time
var(50)    = 7330 + var(2)

[State 11220, エフェクト]
type       = Explod
trigger1   = time%2 = 0
anim       = var(50)
postype    = P1
pos        = 0, 0
random     = 20,20
scale      = 1 ,1
vel        = var(1), var(1)
sprpriority = 3

;-------------------------------------------------[角度設定]

[State 11220, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 11220, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 0.5,0.5

;-------------------------------------------------[速度設定]

[state 11220, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(11220)
x	= ifElse(var(2)=0, 10*cos(5*Pi/180) ,ifElse(var(2)=1, 12*cos(15*Pi/180), 12*cos((45-var(2))*Pi/180)))
y	= ifElse(var(2)=0,-10*sin(5*Pi/180) ,ifElse(var(2)=1,-12*sin(15*Pi/180),-12*sin((45-var(2))*Pi/180)))

[state 11220, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(11221)
x	=  12*ifElse(var(2)=0, cos(-5*Pi/180) ,ifElse(var(2)=1, cos(-15*Pi/180), cos(-45*Pi/180)))
y	= -12*ifElse(var(2)=0, sin(-5*Pi/180) ,ifElse(var(2)=1, sin(-15*Pi/180), sin(-45*Pi/180)))

[state 11220, 速度]
type     = VelMul
trigger1 = time >= 6
x	=  0.5
y	=  0.5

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
Stateno  = 11221
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(root,Fvar(32))

;-------------------------------------------------[ヒット定義]

[State 11220, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor(5*(root,Fvar(5))), 0
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 5, 2
sparkno             = s7035
sparkxy             = random%10, random%10
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 17
ground.hittime      = 17
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17
ground.velocity     = -0.5;, -3
guard.velocity      = -0.5
air.velocity        = -0.5, -3
airguard.velocity   = -0.5, -3
fall                = 0
air.fall            = 1
fall.recovertime    = Ceil(25*root,FVar(0))
getpower            = 30, 30
givepower           = Floor(5*root,Fvar(5)), 0
Gurad.Kill          = 0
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
value          = s0, 1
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

[State 11220, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.99

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -9
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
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

[State 11220, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 10
Trigger2 = MoveContact
value	 = 11221

[State 11220, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
Trigger1 = FrontEdgeBodyDist <= -50



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] 烈虹拳 / クナイ / 消滅
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11221]
MoveType = I
Anim     = 9999

[State 11221]
type	 = AssertSpecial
trigger1 = 1
flag	 = Noshadow

[State 11221, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA

[State 11221, 透過処理]
type	 = trans
trigger1 = 1
trans	 = add

;-------------------------------------------------[光の粒子]

[State 11221, 変数]  ;エフェクト移動速度用
Type     = VarRandom
Trigger1 = !var(10)
V        = 10
Range    = -3,3

[State 11221, 乱数]  ;エフェクトサイズ X 用
Type     = VarRandom
Trigger1 = 1
V        = 11
Range    = 0,3

[State 11221, 変数]  ;サイズ設定
Type     = VarSet
Trigger1 = 1
fvar(10) = Ifelse(var(11)=0,0.5, Ifelse(var(11)=1,0.45, Ifelse(var(11)=2,0.4, 0.6)))

[state 11221, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10310))||(IsHelper(10311))||(IsHelper(10312))
var(50)    = Ifelse(IsHelper(10310),7330, Ifelse(IsHelper(10311),7331,Ifelse(Ishelper(10312),7332,7320)))

[state 11221, 変数];アニメ指定
type       = varset
triggerAll = !time
trigger1   = (IsHelper(10313))||(IsHelper(10314))||(IsHelper(10315))||(IsHelper(10316))
var(50)    = Ifelse(IsHelper(10313),7333, Ifelse(IsHelper(10314),7334,Ifelse(Ishelper(10315),7335,7336)))


[State 11221, エフェクト]
Type     = Explod
Trigger1 = Time=1
Anim     = var(50)
ID       = 10311
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 11221, エフェクト]
Type     = Explod
Trigger1 = Time=2
Anim     = var(50)
ID       = 10311
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 11221, エフェクト]
Type     = Explod
Trigger1 = Time=1
Anim     = var(50)
ID       = 10311
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 11221, エフェクト]
Type     = Explod
Trigger1 = Time=2
Anim     = var(50)
ID       = 10311
PosType  = P1
Pos      = 0, 0
OwnPal   = 1
Vel      = Var(10),Var(11)
Scale    = Fvar(10),Fvar(10)
SprPriority = 8
Persistent  = 0
IgnoreHitPause = 1

[State 11221, ヘルパー消滅]
type	 = Destroyself
trigger1 = time >= 3



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 烈虹拳 / クナイ弾 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11230]
MoveType    = A
Physics     = N
Anim        = 9999
SprPriority = 3

[state 11230]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow
IgnoreHitPause = 1

[state 11230]
type     = Trans
trigger1 = 1
trans    = add

;-------------------------------------------------[アニメ設定]

[State 11230, 変数] ;本体と同期
type     = VarSet
trigger1 = !time
v        = 2
value    = root,var(0)

[state 11230, アニメ変更]
type       = ChangeAnim
trigger1   = !time
value      = 10310 + var(2)

[state 11230, 位置設定]
type       = PosAdd
trigger1   = !time
X          = -0.1*(random%8)
Y          = (random%8)

;-------------------------------------------------[エフェクト]

[State 11230, 乱数]
type     = Varrandom
trigger1 = 1
v        = 0
range    = 2,10

[State 11230, 変数]
type     = Varset
trigger1 = 1
fvar(0)  = var(2)

[State 11230, 乱数]
type     = Varrandom
trigger1 = 1
v        = 1
range    = -2,2

[state 10230, 変数];アニメ指定
type       = varset
trigger1   = !time
var(50)    = 7330 + var(2)

[State 11230, エフェクト]
type       = Explod
trigger1   = time%2 = 0
anim       = var(50)
postype    = P1
pos        = 0, 0
random     = 20,20
scale      = 1 ,1
vel        = var(1), var(1)
sprpriority = 3

;-------------------------------------------------[角度設定]

[State 11230, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 11230, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 0.5,0.5

;-------------------------------------------------[速度設定]

[state 11230, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(11230)
x	= ifElse(var(2)=0, 10*cos(5*Pi/180) ,ifElse(var(2)=1, 12*cos(15*Pi/180), 12*cos((45-var(2))*Pi/180)))
y	= ifElse(var(2)=0,-10*sin(5*Pi/180) ,ifElse(var(2)=1,-12*sin(15*Pi/180),-12*sin((45-var(2))*Pi/180)))

[state 11230, 速度]
type     = VelSet
trigger1 = !time
trigger1 = IsHelper(11231)
x	=  12*ifElse(var(2)=0, cos(-5*Pi/180) ,ifElse(var(2)=1, cos(-15*Pi/180), cos(-45*Pi/180)))
y	= -12*ifElse(var(2)=0, sin(-5*Pi/180) ,ifElse(var(2)=1, sin(-15*Pi/180), sin(-45*Pi/180)))

[state 11230, 速度]
type     = VelMul
trigger1 = time >= 8
x	=  0.5
y	=  0.5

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
Stateno  = 11221
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 11230, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor(5*root,Fvar(5)), 0
animtype            = Midium
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 5, 2
sparkno             = s7035
sparkxy             = random%10, random%10
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 17
ground.hittime      = 17
guard.slidetime     = 15
guard.hittime       = 15
air.hittime         = 17
ground.velocity     = -0.5;, -3
guard.velocity      = -0.5
air.velocity        = -0.5, -3
airguard.velocity   = -0.5, -3
fall                = 0
air.fall            = 1
fall.recovertime    = Ceil(25*root,FVar(0))
getpower            = 30, 30
givepower           = Floor(5*root,Fvar(5)), 0
Gurad.Kill          = 0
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
value          = s0, 1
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

[State 11230, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.99

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -9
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

[State 11230, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 10
Trigger2 = MoveContact
value	 = 11221

[State 11230, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
Trigger1 = FrontEdgeBodyDist <= -50







;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 降華蹴 / 地上 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1240]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 1240
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1240, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1240, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1240

[State 1240, 効果音] ;「開始」
type     = PlaySnd
trigger1 = Animelem = 7
value    = s200, 13

[State 1240, 効果音] ;「攻撃」
type     = PlaySnd
trigger1 = Animelem = 13
value    = s200, 14


;-------------------------------------------------[演出-2]

[state 1240, エフェクト] ;虹色練気
type      = Helper
trigger1  = animelem = 6
id        = 11245
name      = "gokuto"
sprpriority = 2
pos = 0,0
postype = p1
stateno = 11245
helpertype = normal
pausemovetime = 0
keyctrl = 0 
ownpal = 1

[State 1240, 弾幕] ;蹴りエフェクト
type        = Helper
trigger1    = Animelem = 11
name        = "Skill-Koukasyu"
ID          = 11240
postype     = P1
pos         = 0, 0
Stateno     = 11240
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[速度]

[State 1240, 速度]
type     = PosAdd
trigger1 = Animelem = 4
X        = 15

[State 1240, ステート設定変更]
Type      = StateTypeSet
trigger1  = Animelem = 7
statetype = A
physics   = N

[State 1240, 速度]
Type     = Velset
Trigger1 = Animelem = 7
X        = 8.5
Y        =-5

[State 1240, 速度]
Type     = Velmul
Trigger1 = vel X > 0
X        = 0.96

[State 1240, 速度]
Type     = Veladd
Trigger1 = StateType = A
Y        = 0.4

;-------------------------------------------------[霊力消費]

[state 1240, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 13
fvar(10) = -220

[state 1240, 変数]  ;回復停止
type     = varset
trigger1 = time = 13
fvar(12) = 120

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[ヒット定義]

[State 1240, HitDef]
type                = HitDef
trigger1            = AnimElem = 11
attr                = A, SA
hitflag             = MAF
guardflag           = H
damage              = Floor((120+(12*Fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(7*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3, 12.3
guard.velocity      = -6
air.velocity        = -12.3, 12.3
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(120*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0
fall.Xvelocity      = -3; + (-5*var(7))     ;バウンドの横ベクトル
fall.Yvelocity      = -6; + (-2.5*var(7))   ;バウンドの縦ベクトル

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -50, -45)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1240, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 1240, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1240, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State a, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;=================================================[TargetState処理]

[State 1240, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit = 1
Trigger1   = var(7) = 1
Value      = 8030
Persistent = 0
IgnoreHitPause = 1

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = Var(7) = 0
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1240, ステート変更]
type     = ChangeState
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0 
value    = 1241



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 降華蹴 / B版 / 着地
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1241]
type     = S
movetype = I
physics  = S
velset   = 0, 0
Anim     = 1241
ctrl     = 0
sprpriority = 2

[State 1241, 接地]
type     = PosSet
trigger1 = !Time
Y        = 0

[State 1241, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 降華蹴 / 空中 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1245]
type     = A
movetype = A
physics  = N
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1245, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1245, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1245

[State 1245, 効果音] ;「開始」
type     = PlaySnd
trigger1 = Animelem = 2
value    = s200, 13

[State 1245, 効果音] ;「攻撃」
type     = PlaySnd
trigger1 = Animelem = 8
value    = s200, 14

;-------------------------------------------------[演出-2]

[state 1245, エフェクト] ;虹色練気
type      = Helper
trigger1  = animelem = 2
id        = 11245
name      = "gokuto"
sprpriority = 2
pos = 0,0
postype = p1
stateno = 11245
helpertype = normal
pausemovetime = 0
keyctrl = 0 
ownpal = 1

[State 1245, 弾幕] ;蹴りエフェクト
type        = Helper
trigger1    = Animelem = 6
name        = "Skill-Koukasyu"
ID          = 11240
postype     = P1
pos         = 0, 0
Stateno     = 11240
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[速度]

[State 1245, 速度]
Type     = Velset
Trigger1 = Animelem = 2
X        = 7
Y        =-5

[State 1245, 速度]
Type     = Velmul
Trigger1 = vel X > 0
X        = 0.96

[State 1245, 速度]
Type     = Veladd
Trigger1 = AnimelemTime(2) > 0
Y        = 0.4

;-------------------------------------------------[霊力消費]

[state 1245, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 5
fvar(10) = -220

[state 1245, 変数]  ;回復停止
type     = varset
trigger1 = time = 5
fvar(12) = 120

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[ヒット定義]

[State 1245, HitDef]
type                = HitDef
trigger1            = AnimElem = 6
attr                = A, SA
hitflag             = MAF
guardflag           = HA
damage              = Floor((120+(12*Fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(7*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3, 12.3
guard.velocity      = -6
air.velocity        = -12.3, 12.3
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(120*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0
fall.Xvelocity      = -3; + (-5*var(7))     ;バウンドの横ベクトル
fall.Yvelocity      = -6; + (-2.5*var(7))   ;バウンドの縦ベクトル

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -50, -45)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1245, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 1245, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1245, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[カウンターヒット]

[State a, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;=================================================[TargetState処理]

[State 1240, 相手ステート奪取]  ;叩きつけやられ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = Var(7) = 1
Trigger1   = MoveHit = 1
Value      = 8030
Persistent = 0
IgnoreHitPause = 1

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = Var(7) = 0
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1245, ステート変更] ;着地
type     = ChangeState
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0 
value    = 1241

[State 1245, ステート変更] ;落下
type     = ChangeState
trigger1 = Animtime = 0
value    = 1246



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 降華蹴 / 空中 / 落下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1246]
type     = A
movetype = I
physics  = A
ctrl     = 0
anim     = 1246
sprpriority = 2

;-------------------------------------------------[終了]

[State 1246, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 7
value    = 1

[State 1246, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 降華蹴 / 地上 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1250]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1250, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[グレイズ処理]

[State 1250, 無敵]
Type     = NotHitBy
Trigger1 = Time < 35
Trigger1 = Vel Y < 0	;昇り
Value    = , AP
Time     = 1

;-------------------------------------------------[演出]

[State 1250, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1250

[State 1250, 効果音] ;「開始」
type     = PlaySnd
trigger1 = Animelem = 7
value    = s200, 13
channel  = 0

[State 1250, 効果音] ;「攻撃」
type     = PlaySnd
trigger1 = Animelem = 13
value    = s200, 14
channel  = 0

;-------------------------------------------------[演出-2]

[state 1250, エフェクト] ;虹色練気
type       = Helper
trigger1   = animelem = 6
id         = 11245
postype    = P1
pos        = 0,0
name       = "gokuto"
Stateno     = 11245
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1250, 弾幕] ;蹴りエフェクト
type        = Helper
trigger1    = Animelem = 11
name        = "Skill-Koukasyu"
ID          = 11240
postype     = P1
pos         = 0, 0
Stateno     = 11240
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[速度]

[State 1250, 速度]
type     = PosAdd
trigger1 = Animelem = 4
X        = 15

[State 1250, ステート設定変更]
Type      = StateTypeSet
trigger1  = Animelem = 7
statetype = A
physics   = N

[State 1250, 速度]
Type     = Velset
Trigger1 = Animelem = 7
X        = 4
Y        =-12

[State 1250, 速度]
Type     = Velset
Trigger1 = Animelem = 11
Y        = 6

[State 1250, 速度]
Type     = Velmul
Trigger1 = vel X > 0
X        = 0.96

[State 1250, 速度]
Type     = Veladd
Trigger1 = StateType = A
Y        = 0.5

;-------------------------------------------------[霊力消費]

[state 1250, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 13
fvar(10) = -220

[state 1250, 変数]  ;回復停止
type     = varset
trigger1 = time = 13
fvar(12) = 120

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[ヒット定義]

[State 1250, HitDef]
type                = HitDef
trigger1            = AnimElem = 11
attr                = A, SA
hitflag             = MAF
guardflag           = HA
damage              = Floor((120+(12*Fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(7*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3, 12.3
guard.velocity      = -6
air.velocity        = -12.3, 12.3
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(120*Fvar(5)), 0
Persistent          = 0
Gurad.Kill          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0
fall.Xvelocity      = -3; + (-5*var(7))     ;バウンドの横ベクトル
fall.Yvelocity      = -6; + (-2.5*var(7))   ;バウンドの縦ベクトル


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -50, -45)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1250, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 1250, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1250, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State 1250, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;=================================================[TargetState処理]

[State a, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit=1
trigger1   = var(7)=1
Value      = 8030
Persistent = 0
IgnoreHitPause = 1

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = Var(7) = 0
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1250, ステート変更]
type     = ChangeState
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0 
value    = 1241



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 降華蹴 / 空中 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1255]
type     = A
movetype = A
physics  = N
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1255, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[グレイズ処理]

[State 1255, 無敵]
Type     = NotHitBy
Trigger1 = Time < 25
Trigger1 = Vel Y < 0	;昇り
Value    = , AP
Time     = 1

;-------------------------------------------------[演出]

[State 1255, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1255

[State 1255, 効果音] ;「開始」
type     = PlaySnd
trigger1 = Animelem = 2
value    = s200, 13
channel  = 0

[State 1255, 効果音] ;「攻撃」
type     = PlaySnd
trigger1 = Animelem = 8
value    = s200, 14
channel  = 0

;-------------------------------------------------[演出-2]

[state 1255, エフェクト] ;虹色練気
type       = Helper
trigger1   = animelem = 2
id         = 11245
postype    = P1
pos        = 0,0
name       = "gokuto"
Stateno     = 11245
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1255, 弾幕] ;蹴りエフェクト
type        = Helper
trigger1    = Animelem = 6
name        = "Skill-Koukasyu"
ID          = 11240
postype     = P1
pos         = 0, 0
Stateno     = 11240
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[速度]

[State 1255, 速度]
Type     = Velset
Trigger1 = Animelem = 2
X        = 4
Y        =-11

[State 1255, 速度]
Type     = Velset
Trigger1 = Animelem = 6
Y        = 6

[State 1255, 速度]
Type     = Velmul
Trigger1 = vel X > 0
X        = 0.96

[State 1255, 速度]
Type     = Veladd
Trigger1 = StateType = A
Trigger1 = AnimelemTime(2) > 0
Y        = 0.45

;-------------------------------------------------[霊力消費]

[state 1255, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 5
fvar(10) = -220

[state 1255, 変数]  ;回復停止
type     = varset
trigger1 = time = 5
fvar(12) = 120

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(32))

;-------------------------------------------------[ヒット定義]

[State 1255, HitDef]
type                = HitDef
trigger1            = AnimElem = 6
attr                = A, SA
hitflag             = MAF
guardflag           = H
damage              = Floor((120+(12*Fvar(35)))*Fvar(5)*(1+(0.33*var(7)))), Floor(30+(7*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
air.hittime         = 24 + (7*var(7))
ground.velocity     = -12.3, 12.3
guard.velocity      = -6
air.velocity        = -12.3, 12.3
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*(root,var(10)>=60))
getpower            = 240, 160
givepower           = Floor(120*Fvar(5)), 0
Gurad.Kill          = 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0
fall.Xvelocity      = -3; + (-5*var(7))     ;バウンドの横ベクトル
fall.Yvelocity      = -6; + (-2.5*var(7))   ;バウンドの縦ベクトル


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -50, -45)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1255, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 1255, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1255, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[カウンターヒット]

[State 1255, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;=================================================[TargetState処理]

[State a, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
trigger1   = var(7)=1
Value      = 8030
Persistent = 0
IgnoreHitPause = 1

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = Var(7) = 0
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1255, ステート変更]
type     = ChangeState
trigger1 = Pos Y >= 0
trigger1 = Vel Y > 0 
value    = 1241

[State 1255, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1256


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 降華蹴 / 空中 / 落下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1256]
type     = A
movetype = I
physics  = N
ctrl     = 0
velset   = 0,0
anim     = 1256
sprpriority = 2

[State 1256, 速度]
type     = Veladd
Trigger1 = 1
Y        = 0.25

;-------------------------------------------------[終了]

[State 1256, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 7
value    = 1

[State 1256, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 降華蹴 / 蹴りエフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 11240]
type    = A
physics = N
anim    = 11240
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow


[State 11240, 本体に付属]
Type     = BindToroot
trigger1 = 1
pos      = 15, -40

;-------------------------------------------------[サイズ設定]

[State 11240, サイズ変更]
type     = AngleDraw
trigger1 = 1
scale    = 0.75, 0.75

;-------------------------------------------------[透過設定]

[State 11240, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256, 256

;-------------------------------------------------[終了]

[State 11240, ヘルパー消滅]
type     = DestroySelf
trigger1 = AnimTime = 0
trigger2 = Root,Movetype = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 降華蹴 / 虹色練気
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11245]
Physics     = N
Anim        = 11245
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 11245, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256, 256

;-------------------------------------------------[サイズ設定]
[state a]
type = varset
trigger1 = !time
var(1)   = 0

[state a]
type     = varadd
trigger1 = Time%4 = 0
var(1)   = 10

[State 11200, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.15+abs(0.1*Cos(Var(1))), 0.15+abs(0.1*Cos(Var(1)))

;-------------------------------------------------[座標設定]

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(6) >= 0
pos      = -20,-15

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(7) >= 0
pos      = -22,-33

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(8) >= 0
pos      = -16,-62

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(9) >= 0
pos      = -11,-80

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(10) >= 0
pos      = -8,-82

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(11) >= 0
pos      = 43,-95

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(12) >= 0
pos      = 62,-40

[state 11245, 本体に付属] ;地上版
type     = BindToRoot
trigger1 = (Root,Anim = 1240)||(Root,Anim = 1250)
trigger1 = Root,AnimelemTime(13) >= 0
pos      = 60,-32

;------------------------------------------

[state 11245, 本体に付属] ;空中版
type     = BindToRoot
trigger1 = (Root,Anim = 1245)||(Root,Anim = 1255)
trigger1 = Root,AnimelemTime(2) >= 0
pos      = -25,-30

[state 11245, 本体に付属] ;空中版
type     = BindToRoot
trigger1 = (Root,Anim = 1245)||(Root,Anim = 1255)
trigger1 = Root,AnimelemTime(3) >= 0
pos      = -14,-65

[state 11245, 本体に付属] ;空中版
type     = BindToRoot
trigger1 = (Root,Anim = 1245)||(Root,Anim = 1255)
trigger1 = Root,AnimelemTime(4) >= 0
pos      = -10,-80

[state 11245, 本体に付属] ;空中版
type     = BindToRoot
trigger1 = (Root,Anim = 1245)||(Root,Anim = 1255)
trigger1 = Root,AnimelemTime(5) >= 0
pos      = -9,-83

[state 11245, 本体に付属] ;空中版
type     = BindToRoot
trigger1 = (Root,Anim = 1245)||(Root,Anim = 1255)
trigger1 = Root,AnimelemTime(6) >= 0
pos      = -8,-82

[state 11245, 本体に付属] ;空中版
type     = BindToRoot
trigger1 = (Root,Anim = 1245)||(Root,Anim = 1255)
trigger1 = Root,AnimelemTime(7) >= 0
pos      = 63,-42

[state 11245, 本体に付属] ;空中版
type     = BindToRoot
trigger1 = (Root,Anim = 1245)||(Root,Anim = 1255)
trigger1 = Root,AnimelemTime(8) >= 0
pos      = 58,-30


;-------------------------------------------------[エフェクト]

[State 11245, 乱数]
type     = Varrandom
trigger1 = 1
v        = 0
range    = 2,10

[State 11245, 変数]
type     = Varset
trigger1 = 1
fvar(0)  = var(2)

[State 11245, 乱数]
type     = Varrandom
trigger1 = 1
v        = 1
range    = -2,2

[State 11245, エフェクト]
type       = Explod
trigger1   = time%2 = 0
anim       = 7330 + (Random%7)
postype    = P1
pos        = 0, 0
random     = 20,20
scale      = 1.2 ,1.2
vel        = var(1), var(1)
sprpriority = 3

[State 11245, エフェクト]
type       = Explod
trigger1   = time%5 = 0
anim       = 11250 + (Random%7)
postype    = P1
pos        = 0, 0-(random%10)
random     = 30,30
scale      = 0.5 ,0.5
vel        = (2-(Random%4)), (2-(Random%4))
sprpriority = 3

;-------------------------------------------------[終了]

[State 11245, ステート変更]
Type     = ChangeState
Trigger1 = root,MoveType = H
Trigger2 = Root,stateNo != [1240,1256]
trigger3 = Root,stateNo  = 1241
trigger4 = Root,stateNo  = 1246
trigger5 = Root,stateNo  = 1256
value    = 11246


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 降華蹴 / 虹色練気 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 11246]
type     = A
movetype = I
physics  = N
ctrl     = 0
anim     = 9999
sprpriority = 7

[state 11246]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[エフェクト-パターン1]

[State 11246, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 50
range    = 0,6

[State 11246, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 51
range    = 0,6

[State 11246, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 52
range    = 0,6

[State 11246, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 53
range    = 0,6

[State 11246, 乱数] ;アニメ指定
type     = Varrandom
trigger1 = 1
v        = 54
range    = 0,6

[State 11246, エフェクト]
type       = Explod
trigger1   = !time
anim       = 11250 + var(50)
postype    = P1
pos        = -10, 0-(random%10)
random     = 10,40
scale      = 0.5 ,0.5
vel        = (4-(Random%8)), (4-(Random%8))
sprpriority = 3

[State 11246, エフェクト]
type       = Explod
trigger1   = !time
anim       = 11250 + var(51)
postype    = P1
pos        = -10, 0-(random%10)
random     = 10,40
scale      = 0.5 ,0.5
vel        = (4-(Random%8)), (4-(Random%8))
sprpriority = 3

[State 11246, エフェクト]
type       = Explod
trigger1   = !time
anim       = 11250 + var(52)
postype    = P1
pos        = -10, 0-(random%10)
random     = 10,40
scale      = 0.6 ,0.6
vel        = (4-(Random%8)), (4-(Random%8))
sprpriority = 3

[State 11246, エフェクト]
type       = Explod
trigger1   = !time
anim       = 11250 + var(53)
postype    = P1
pos        = -10, 0-(random%10)
random     = 10,40
scale      = 0.75, 0.75
vel        = (4-(Random%8)), (4-(Random%8))
sprpriority = 3

[State 11246, エフェクト]
type       = Explod
trigger1   = !time
anim       = 11250 + var(54)
postype    = P1
pos        = -10, 0-(random%10)
random     = 10,40
scale      = 0.75 ,0.75
vel        = (4-(Random%8)), (4-(Random%8))
sprpriority = 3

;-------------------------------------------------[終了]

[State 11245, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time = 2
Trigger2 = root,MoveType = H







;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓
; ２２コマンド
;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 黄震脚 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1300]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1300, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1300, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1300

[State 1300, 効果音]
type     = PlaySnd
trigger1 = Time = 16
value    = s200, 19
channel  = 2

[State 1305, 画面振動]
type     = EnvShake
trigger1 = Time = 16
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1300, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 16
fvar(10) = -220

[state 1300, 変数]  ;回復停止
type     = varset
trigger1 = time = 16
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1300, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Skill-kousinkyaku"
ID          = 11300+(fvar(33)>=1)
postype     = P1
pos         = 35, 0
Stateno     = 11300
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1300, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Skill-kousinkyaku"
ID          = 11301
postype     = P1
pos         = 35, 0
Stateno     = 11301
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 0
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1300, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 黄震脚 / B版 / ホールド版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1305]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2
;-------------------------------------------------[ホールド処理]

[State 1305, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 1305, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-45
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[演出]

[State 1305, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1305

[State 1305, 効果音]
type     = PlaySnd
trigger1 = Time = 20
value    = s200, 19
channel  = 2

[State 1305, 画面振動]
type     = EnvShake
trigger1 = Time = 20
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1305, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 20
fvar(10) = -220

[state 1305, 変数]  ;回復停止
type     = varset
trigger1 = time = 20
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1305, 弾幕]
type        = Helper
trigger1    = time = 20
name        = "Skill-kousinkyaku"
ID          = 11305+(fvar(33)>=1)
postype     = P1
pos         = 40, 0
Stateno     = 11300
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1300, 弾幕]
type        = Helper
trigger1    = time = 20
name        = "Skill-kousinkyaku"
ID          = 11306
postype     = P1
pos         = 40, 0
Stateno     = 11301
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1305, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 黄震脚 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1310]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1310, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1310, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1310

[State 1310, 効果音]
type     = PlaySnd
trigger1 = Time = 24
value    = s200, 19
channel  = 2

[State 1310, 画面振動]
type     = EnvShake
trigger1 = Time = 24
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1310, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 24
fvar(10) = -220

[state 1310, 変数]  ;回復停止
type     = varset
trigger1 = time = 24
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1310, 弾幕]
type        = Helper
trigger1    = time = 24
name        = "Skill-kousinkyaku"
ID          = 11300+(fvar(33)>=1)
postype     = P1
pos         = 35, 0
Stateno     = 11300
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1310, 弾幕]
type        = Helper
trigger1    = time = 24
name        = "Skill-kousinkyaku"
ID          = 11301
postype     = P1
pos         = 35, 0
Stateno     = 11301
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 0
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1310, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 黄震脚 / C版 / ホールド版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1315]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2
;-------------------------------------------------[ホールド処理]

[State 1315, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 1315, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-45
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[演出]

[State 1315, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1315

[State 1315, 効果音]
type     = PlaySnd
trigger1 = Time = 19
value    = s200, 19
channel  = 2

[State 1315, 画面振動]
type     = EnvShake
trigger1 = Time = 19
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1315, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 19
fvar(10) = -220

[state 1315, 変数]  ;回復停止
type     = varset
trigger1 = time = 19
fvar(12) = 120

;-------------------------------------------------[弾幕展開]

[State 1315, 弾幕]
type        = Helper
trigger1    = time = 19
name        = "Skill-kousinkyaku"
ID          = 11305+(fvar(33)>=1)
postype     = P1
pos         = 40, 0
Stateno     = 11300
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1315, 弾幕]
type        = Helper
trigger1    = time = 19
name        = "Skill-kousinkyaku"
ID          = 11306
postype     = P1
pos         = 40, 0
Stateno     = 11301
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1315, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 黄震脚 / 衝撃波
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11300]
MoveType = A
Physics  = N
Anim     = 11300
SprPriority = -1

[state 13000]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(root,Fvar(33))

;-------------------------------------------------[演出]

[State 11300, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = ifelse(IsHelper(11300),11300, 11305)

;-------------------------------------------------[透過処理]

[State 11300, 変数]
Type     = VarSet
Trigger1 = !time
var(1)   = 0

[State 11300, 変数]
Type     = VarAdd
Trigger1 = Time; >= 20
var(1)   = 6;8

[state 11300, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(1), 256

;-------------------------------------------------[各種設定]

[State 11300, 変数]
Type     = VarSet
Trigger1 = !time
fvar(2)   = 0

[State 11300, 変数]
Type     = VarAdd
Trigger1 = Time < 20
fvar(2)   = 0.007

[State 11300, 変数]
Type     = VarAdd
Trigger1 = Time >= 20
fvar(2)   = 0.002

[state 11300, 設定反映]
type     = AngleDraw
trigger1 = IsHelper(11300)||IsHelper(11301)
Scale	 = 1.2+fvar(2), 0.15

[state 11300, 設定反映]  ;ホールド版
type     = AngleDraw
trigger1 = IsHelper(11305)||IsHelper(11306)
Scale	 = 1.6+fvar(2), 0.15

;-------------------------------------------------[相殺設定]

[State 11300, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 11300, HitDef]
type                = HitDef
trigger1            = Ishelper(11300)
trigger1            = (!MoveContact) && (!MoveReversed)
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor(90+(9*fvar(35))*root,Fvar(5)), Floor(22+(2*Fvar(35)))
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 24 + (7*(P2MoveType=A))
ground.hittime      = 24 + (7*(P2MoveType=A))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24 + (7*(P2MoveType=A))
ground.velocity     = 0, 4-(12*(P2MoveType=A))
guard.velocity      = -5
air.velocity        = 0, 4-(12*(P2MoveType=A))
airguard.velocity   = 0, -1
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(1)*(1+(0.5*P2Movetype=A)))
getpower            = 200, 200
givepower           = Floor(90*root,Fvar(5)), 0
Gurad.Kill          = 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


[State 11300, HitDef];ホールド版
type                = HitDef
trigger1            = Ishelper(11305)
trigger1            = (!MoveContact) && (!MoveReversed)
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor(100+(10*fvar(35))*root,Fvar(5)), Floor(25+(2*Fvar(35)))
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 24 + (7*P2Movetype=A)
ground.hittime      = 24 + (7*P2Movetype=A)
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24 + (7*P2Movetype=A)
ground.velocity     = 0, 5-(13*(P2MoveType=A))
guard.velocity      = -5
air.velocity        = 0, 5-(13*(P2MoveType=A))
airguard.velocity   = 0, -1
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(1)*(1+(0.5*P2Movetype=A)))
getpower            = 200, 200
givepower           = Floor(100*root,Fvar(5)), 0
Gurad.Kill          = 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


[State 11300, HitDef];レベルアップ
type                = HitDef
trigger1            = Ishelper(11301)
trigger1            = (!MoveContact) && (!MoveReversed)
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor(90+(9*fvar(35))*root,Fvar(5)), Floor(22+(2*Fvar(35)))
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 24 + (7*(P2MoveType=A))
ground.hittime      = 24 + (7*(P2MoveType=A))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24 + (7*(P2MoveType=A))
ground.velocity     = 0, -6-(3*(P2MoveType=A))
guard.velocity      = -5
air.velocity        = 0, -6-(3*(P2MoveType=A))
airguard.velocity   = 0, -1
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(1)*(1+(0.5*P2Movetype=A)))
getpower            = 200, 200
givepower           = Floor(90*root,Fvar(5)), 0
Gurad.Kill          = 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


[State 11300, HitDef];ホールド版(レベルアップ)
type                = HitDef
trigger1            = Ishelper(11306)
trigger1            = (!MoveContact) && (!MoveReversed)
attr                = S, SA
hitflag             = MAF
guardflag           = M
damage              = Floor(100+(10*fvar(35))*root,Fvar(5)), Floor(25+(2*Fvar(35)))
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 24 + (7*P2Movetype=A)
ground.hittime      = 24 + (7*P2Movetype=A)
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24 + (7*P2Movetype=A)
ground.velocity     = 0, -7-(3*(P2MoveType=A))
guard.velocity      = -5
air.velocity        = 0, -7-(3*(P2MoveType=A))
airguard.velocity   = 0, -1
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(1)*(1+(0.5*P2Movetype=A)))
getpower            = 200, 200
givepower           = Floor(100*Fvar(5)), 0
Gurad.Kill          = 0
Persistent          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 0, IfElse(EnemyNear,StateType = A, -30, -20) - Random%10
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
Pos      = 25, IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 11300, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.85

[State 11300, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

[State 11300, 変数]  ;Rift attack補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = Root,FVar(1) * 0.80

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = Root,FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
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

;-------------------------------------------------[終了]

[State 11300, ヘルパー消滅]
type     = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = var(1) >= 256
Trigger3 = Root,Movetype = H



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 黄震脚 / 地震
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11301]
MoveType = A
Physics  = N
Anim     = 4600
SprPriority = -1

[state 13001]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過処理]

[State 11300, 変数]
Type     = VarSet
Trigger1 = !time
var(1)   = 0

[State 11300, 変数]
Type     = VarAdd
Trigger1 = Time; >= 20
var(1)   = 9

[state 11301, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(1), 256

;-------------------------------------------------[各種設定]

[State 11301, 変数]
Type     = VarSet
Trigger1 = !time
fvar(2)   = 0

[State 11301, 変数]
Type     = VarAdd
Trigger1 = Time < 20
fvar(2)   = 0.005

[State 11301, 変数]
Type     = VarAdd
Trigger1 = Time >= 20
fvar(2)   = 0.001

[state 11301, 設定反映]
type     = AngleDraw
trigger1 = IsHelper(11301)
Scale	 = 2.8+fvar(2), 0.3

[state 11300, 設定反映]  ;ホールド版
type     = AngleDraw
trigger1 = IsHelper(11306)
Scale	 = 3.4+fvar(2), 0.3

;-------------------------------------------------[終了]

[State 11301, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Time = 50
Trigger2 = var(1) >= 256
Trigger3 = Root,Movetype = H








;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地龍波 / B版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1320]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1320, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1320, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1320

[State 1320, 効果音]
type     = PlaySnd
trigger1 = Time = 16
value    = s200, 19
channel  = 2

[State 1320, 効果音]
type     = PlaySnd
trigger1 = Time = 16
value    = s200, 20

[State 1320, 画面振動]
type     = EnvShake
trigger1 = Time = 16
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1320, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 16
fvar(10) = -220

[state 1320, 変数]  ;回復停止
type     = varset
trigger1 = time = 16
fvar(12) = 120

[state 1320, エフェクト]  ;地震エフェクト
type        = Helper
trigger1    = Time = 16
id          = 4600
name        = "earth"
sprpriority = 3
pos         = 30,0
postype     = p1
ontop       = 1
stateno     = 4600
helpertype  = normal
keyctrl     = 0
ownpal      = 1
Persistent  = 0

;-------------------------------------------------[弾幕展開]

[State 1320, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Skill-tiryuha"
ID          = 11320
postype     = P1
pos         = 40, 0
Stateno     = 11320
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1320, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地龍波 / B版 / ホールド版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1325]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2
;-------------------------------------------------[ホールド処理]

[State 1325, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 1325, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-45
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[演出]

[State 1325, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1325

[State 1325, 効果音]
type     = PlaySnd
trigger1 = Time = 19
value    = s200, 19
channel  = 2

[State 1325, 効果音]
type     = PlaySnd
trigger1 = Time = 19
value    = s200, 20

[State 1325, 画面振動]
type     = EnvShake
trigger1 = Time = 19
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1325, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 19
fvar(10) = -220

[state 1325, 変数]  ;回復停止
type     = varset
trigger1 = time = 19
fvar(12) = 120

[state 1325, エフェクト]  ;地震エフェクト
type        = Helper
trigger1    = Time = 19
id          = 4600
name        = "earth"
sprpriority = 3
pos         = 30,0
postype     = p1
ontop       = 1
stateno     = 4600
helpertype  = normal
keyctrl     = 0
ownpal      = 1
Persistent  = 0

;-------------------------------------------------[弾幕展開]

[State 1325, 弾幕]
type        = Helper
trigger1    = time = 19
name        = "Skill-tiryuha"
ID          = 11325
postype     = P1
pos         = 40, 0
Stateno     = 11320
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1325, 弾幕]
type        = Helper
trigger1    = time = 19
name        = "Skill-tiryuha"
ID          = 11325
postype     = P1
pos         = 40, 0
Stateno     = 11320
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
Facing      = -1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1325, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地龍波 / C版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1330]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1330, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1330, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1320

[State 1330, 効果音]
type     = PlaySnd
trigger1 = Time = 16
value    = s200, 19
channel  = 2

[State 1330, 効果音]
type     = PlaySnd
trigger1 = Time = 16
value    = s200, 20

[State 1330, 画面振動]
type     = EnvShake
trigger1 = Time = 16
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1330, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 16
fvar(10) = -220

[state 1330, 変数]  ;回復停止
type     = varset
trigger1 = time = 16
fvar(12) = 120

[state 1330, エフェクト]  ;地震エフェクト
type        = Helper
trigger1    = Time = 16
id          = 4600
name        = "earth"
sprpriority = 3
pos         = 30,0
postype     = p1
ontop       = 1
stateno     = 4600
helpertype  = normal
keyctrl     = 0
ownpal      = 1
Persistent  = 0

;-------------------------------------------------[弾幕展開]

[State 1330, 弾幕]
type        = Helper
trigger1    = time = 16
name        = "Skill-tiryuha"
ID          = 11330
postype     = P1
pos         = 40, 0
Stateno     = 11320
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1330, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地龍波 / C版 / ホールド版
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1335]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2
;-------------------------------------------------[ホールド処理]

[State 1335, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 1335, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-45
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[演出]

[State 1335, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1325

[State 1335, 効果音]
type     = PlaySnd
trigger1 = Time = 19
value    = s200, 19
channel  = 2

[State 1335, 効果音]
type     = PlaySnd
trigger1 = Time = 19
value    = s200, 20

[State 1335, 画面振動]
type     = EnvShake
trigger1 = Time = 19
time     = 6
freq     = 40
ampl     = -5

;-------------------------------------------------[霊力消費]

[state 1335, 変数]  ;霊力消費
type     = varadd
trigger1 = time = 19
fvar(10) = -220

[state 1335, 変数]  ;回復停止
type     = varset
trigger1 = time = 19
fvar(12) = 120

[state 1335, エフェクト]  ;地震エフェクト
type        = Helper
trigger1    = Time = 19
id          = 4600
name        = "earth"
sprpriority = 3
pos         = 30,0
postype     = p1
ontop       = 1
stateno     = 4600
helpertype  = normal
keyctrl     = 0
ownpal      = 1
Persistent  = 0

;-------------------------------------------------[弾幕展開]

[State 1335, 弾幕]
type        = Helper
trigger1    = time = 19
name        = "Skill-tiryuha"
ID          = 11335
postype     = P1
pos         = 40, 0
Stateno     = 11320
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1335, 弾幕]
type        = Helper
trigger1    = time = 19
name        = "Skill-tiryuha"
ID          = 11335
postype     = P1
pos         = 40, 0
Stateno     = 11320
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
Facing      = -1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 1335, ステート変更]
type     = ChangeState
trigger1 = animtime = 0
value	 = 0
ctrl	 = 1








;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 地龍波 / 気質
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11320]
MoveType = A
Physics  = N
Anim     = 11320
SprPriority = 6

[state 11320]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 11320, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(root,Fvar(33))

;-------------------------------------------------[透過処理]

[state 11320, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 11320, 乱数]
type     = Varrandom
trigger1 = 1
v        = 10
range    = 0, 20

[State 11320, 乱数]
type     = VarSet
trigger1 = 1
fv       = 10
value    = var(10)*0.01

[State 11320, エフェクト]
type       = Explod
trigger1   = time%6 = 0
anim       = 11325
postype    = P1
pos        = -5, 0
random     = 5, 0
bindtime   = 2
scale      = 0.2+fvar(10), 0.25+fvar(10)
vel        = 0, 0
sprpriority = 3

;-------------------------------------------------[移動]

[state 11320, 速度]
type     = VelSet
trigger1 = IsHelper(11320) || IsHelper(11325)
X        = 5

[state 11320, 速度]
type     = VelSet
trigger1 = IsHelper(11330) || IsHelper(11335)
X        = 11

;-------------------------------------------------[演出]

[State 11320, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = Ifelse(fvar(35)>=4,11322, Ifelse(fvar(35)>=3,11321, 11320))

[state 11320, 変数]
type     = VarSet
trigger1 = !time
fvar(1)  = Ifelse(root,Fvar(33)>=4,1, Ifelse(root,Fvar(33)>=3, 0.75, 0.6))

[state 11320, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = Fvar(1), Fvar(1)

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
Stateno  = 10321
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 11320, HitDef]
type                = HitDef
trigger1            = (MoveType = A) && (!MoveContact) && (!MoveReversed)
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor(80+(8*fvar(35))*root,Fvar(5)), Floor(20+(2*fvar(35)))
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 0, 2
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = -1;s0, 2
guardsound          = -1;s1, 0
ground.slidetime    = 24 + (7*P2Movetype=A)
ground.hittime      = 24 + (7*P2Movetype=A)
guard.slidetime     = 21
guard.hittime       = 21
air.hittime         = 24 + (7*P2Movetype=A)
ground.velocity     = -3.5, -4.25
guard.velocity      = -5
air.velocity        = -3.5, -4.25
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*root,FVar(0)*(1+(0.5*P2Movetype=A)))
getpower            = 200, 200
givepower           = Floor(80*root,Fvar(5)), 0
Gurad.Kill          = 0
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
channel        = 2
Persistent     = 0
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded
Trigger1       = P2Movetype = H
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
Stateno  = 7010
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

[State 11320, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.85

[State 11320, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 11320, 変数]  ;Rimit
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

[State 11320, ヘルパー消滅]  ;終了(相手に接触)
Type     = DestroySelf
Trigger1 = Time >= 200
Trigger2 = MoveContact;Guarded
Trigger3 = FrontEdgeBodyDist <= -50



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] 地龍波 / 消滅パート
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11321]
MoveType = I

[State 11321, 完全無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA

[State 11321]
type	 = AssertSpecial
trigger1 = 1
flag	 = Noshadow

;-------------------------------------------------[透過処理]

[state 11321, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 11321, エフェクト消去]
type     = RemoveExplod
trigger1 = !time
ID       = 11325

;-------------------------------------------------[終了]

[State 10321, ヘルパー消滅]
type	 = Destroyself
trigger1 = time = 2



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] 地龍波 / 残像
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11325]
MoveType = I
Physics  = N
Anim     = 11325

[state 11325]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 11325, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 5

[state 11325, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[相殺設定]

[State 11325, notHitBy]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
IgnoreHitPause = 1

;-------------------------------------------------[移動]

[state 11325, 速度]
type     = VelSet
trigger1 = IsHelper(11320) || IsHelper(11325)
X        = parent,vel X - 3

[state 11325, 速度]
type     = VelSet
trigger1 = IsHelper(11330) || IsHelper(11335)
X        = parent,vel X - 3

;-------------------------------------------------[サイズ設定]

[state 11325, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.25-(time*0.04),  0.25-(time*0.04)

;-------------------------------------------------[終了]

[State 10325, ヘルパー消滅]
type	 = Destroyself
trigger1 = time = 8





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 天龍脚 / B版(地上)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1340]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1340, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1340, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1340

[state 1340, ステート状態]
type      = StateTypeSet
trigger1  = Animelem = 3
statetype = A
physics   = N

[State 1340, 効果音]
type     = PlaySnd
trigger1 = Time = 14
value    = s200, 23
channel  = 2

[State 1340, エフェクト]
type        = Helper
trigger1    = time = 14
name        = "Skill-tenryu"
ID          = 11340
postype     = P1
pos         = 0, 0
Stateno     = 11340
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1
SuperMoveTime = 0
PauseMoveTime = 0

;-------------------------------------------------[霊力消費]

[state 1340, 変数]  ;霊力消費
type     = varadd
trigger1 = Animelemtime(4)=0 ;time = 14
fvar(10) = -220

[state 1340, 変数]  ;回復停止
type     = varset
trigger1 = Animelemtime(4)=0 ;time = 14
fvar(12) = 120

;-------------------------------------------------[移動制御]

[State 1340, 速度]
type     = Posset
trigger1 = Animelem = 3
Y        = -1

[State 1340, 速度]
type     = Velset
trigger1 = Animelem = 4
X        = 10*Cos(25*Pi/180)
Y        =-10*Sin(25*Pi/180)

[State 1340, 速度]
type     = Velset
trigger1 = Animelem = 5
X        = 8.5*Cos(25*Pi/180)
Y        =-8.5*Sin(25*Pi/180)

[State 1340, 減速]
type     = Velmul
trigger1 = time = 28
X        = 0.7

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(33))

;-------------------------------------------------[ヒット制御]

[State 1340, ヒット判定-変数]
Type           = VarSet
Trigger1       = !time
Persistent     = 0
IgnoreHitPause = 1
var(0)         = 0

[State 1340, ヒット判定-変数]
Type     = VarSet
trigger1 = Movecontact
var(0)   = 1

;-------------------------------------------------[ヒット定義]

[State 1340, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = A, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((100+(10*Fvar(35)))*Fvar(5)), Floor(25+(7*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 31, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 31, 27)
air.hittime         = 34 + (7*var(7))
ground.velocity     = -12.3+(-6*var(7)), -6.3
guard.velocity      = -6
air.velocity        = -12.3+(-6*var(7)), -6.3
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*(root,var(10)>=60))
getpower            = 240, 160
givepower           = Floor(100*Fvar(5)), 0
Gurad.Kill          = 0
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
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -50, -45)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1340, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 1340, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1340, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[カウンターヒット]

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

;-------------------------------------------------[相手制御]

[State 1340, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit=1
Value      = 8050 - (10*var(7))
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1340, 減速]
type     = Velmul
trigger1 = time > 30
X        = 0.97
Y        = 0.97

[state 1340, ステート変更]
type     = ChangeState
trigger1 = time = 38;13+16 ;3
value    = 1341



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 天龍脚 / B版(地上) / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1341]
type     = A
movetype = A
physics  = N
anim     = 1341
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[移動]

[State 1341, 減速]
type     = Velmul
trigger1 = !time
X        = 0.6

[State 1341, 減速]
type     = Velmul
trigger1 = 1
X        = 0.98

[State 1341, 減速]
type     = Veladd
trigger1 = 1
Y        = 0.42

;-------------------------------------------------[終了]

[State 1341, 行動可能]
type     = CtrlSet
trigger1 = Var(0) > 0
trigger1 = Time = 0+(Ifelse(fvar(33)>=4,6,Ifelse(fvar(33)>=3,14, 22)))
value    = 1

[state 1341, 終了];着地
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 1342



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 天龍脚 / B版(地上) / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1342]
type     = S
movetype = I
physics  = S
anim     = 1342
velset   = 0,0
ctrl     = 0
sprpriority = 2

[State 1342, 接地]
type     = Posset
trigger1 = !time
Y        = 0

[State 1342, 効果音]
type     = PlaySnd
trigger1 = !time
value    = s52,0

[State 1342, 操作受付]
type     = CtrlSet
trigger1 = Time = 5
value    = 1

[state 1342, 終了]
type     = ChangeState
trigger1 = Animtime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 天龍脚 / C版(地上)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1350]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 1350, 変数]  ;Chain Arts補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,800]
Persistent     = 0
IgnoreHitPause = 1
fvar(3)        = 0.85

;-------------------------------------------------[演出]

[State 1350, アニメ変更]
Type     = ChangeAnim
Trigger1 = !time
value    = 1340

[state 1350, ステート状態]
type      = StateTypeSet
trigger1  = Animelem = 3
statetype = A
physics   = N

[State 1350, 効果音]
type     = PlaySnd
trigger1 = Time = 14
value    = s200, 23
channel  = 2

[State 1350, エフェクト]
type        = Helper
trigger1    = time = 14
name        = "Skill-tenryu"
ID          = 11340
postype     = P1
pos         = 0, 0
Stateno     = 11340
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1
SuperMoveTime = 0
PauseMoveTime = 0

;-------------------------------------------------[霊力消費]

[state 1350, 変数]  ;霊力消費
type     = varadd
trigger1 = Animelemtime(4)=0 ;time = 14
fvar(10) = -220

[state 1350, 変数]  ;回復停止
type     = varset
trigger1 = Animelemtime(4)=0 ;time = 14
fvar(12) = 120

;-------------------------------------------------[移動制御]

[State 1350, 速度]
type     = Posset
trigger1 = Animelem = 3
Y        = -1

[State 1350, 速度]
type     = Velset
trigger1 = Animelem = 4
X        = 10*Cos(30*Pi/180)
Y        =-10*Sin(30*Pi/180)

;-------------------------------------------------[スキルレベル設定]

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = 0

[state a, レベル設定]
type     = varset
trigger1 = !time
fvar(35) = Floor(Fvar(33))

;-------------------------------------------------[ヒット制御]

[State 1350, ヒット判定-変数]
Type           = VarSet
Trigger1       = !time
Persistent     = 0
IgnoreHitPause = 1
var(0)         = 0

[State 1350, ヒット判定-変数]
Type     = VarSet
trigger1 = Movecontact
var(0)   = 1

;-------------------------------------------------[ヒット定義]

[State 1350, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = A, SA
hitflag             = MAF
guardflag           = M
damage              = Floor((100+(10*Fvar(35)))*Fvar(5)), Floor(25+(7*Fvar(35)))
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 31, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 31, 27)
air.hittime         = 34 + (7*var(7))
ground.velocity     = -12.3+(-6*var(7)), -6.3
guard.velocity      = -6
air.velocity        = -12.3+(-6*var(7)), -6.3
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*(root,var(10)>=60))
getpower            = 240, 160
givepower           = Floor(100*Fvar(5)), 0
Gurad.Kill          = 0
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
Stateno  = 7010
ID       = 7000
Pos      = 60,IfElse(EnemyNear,StateType = A, -50, -45)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 1350, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 1350, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.8

[State 1350, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[カウンターヒット]

[State 1350, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 0,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;------------------------------------------------[相手制御]

[State 1350, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8050 - (10*var(7))
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 1350, 減速]
type     = Velmul
trigger1 = time > 30
X        = 0.97
Y        = 0.97

[state 1350, ステート変更]
type     = ChangeState
trigger1 = time = 38;13+16 ;3
value    = 1346



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 天龍脚 / C版(地上) / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1346]
type     = A
movetype = A
physics  = N
anim     = 1341
ctrl     = 0
sprpriority = 2

;-------------------------------------------------[移動]

[State 1346, 減速]
type     = Velmul
trigger1 = 1
X        = 0.98

[State 1346, 減速]
type     = Veladd
trigger1 = 1
Y        = 0.42

;-------------------------------------------------[終了]

[State 1346, 行動可能]
type     = CtrlSet
trigger1 = Var(0) > 0
trigger1 = Time = 0+(Ifelse(fvar(33)>=4,6,14))
value    = 1

[state 1346, 終了];着地
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 1347


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 天龍脚 / C版(地上) / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 1347]
type     = S
movetype = I
physics  = S
anim     = 1342
velset   = 0,0
ctrl     = 0
sprpriority = 2

[State 1347, 接地]
type     = Posset
trigger1 = !time
Y        = 0

[State 1347, 効果音]
type     = PlaySnd
trigger1 = !time
value    = s52,0

[state 1347, 終了]
type     = ChangeState
trigger1 = Animtime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 天龍脚 / 龍の如きシルエット
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 11340]
MoveType = A
Physics  = N
Anim     = 11340
SprPriority = 6

[state 11340]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 11340, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6


;-------------------------------------------------[透過処理]

[state 11340, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
Alpha    = 256-var(2), 256

[State 11340, 変数]
type     = Varadd
trigger1 = (root,Stateno != 1340) && (root,Stateno != 1350)
var(2)   = 26

;-------------------------------------------------[各種設定]

[State 11340, 本体に付属]
Type     = BindToroot
trigger1 = 1
pos      = 0, 0

[state 11340, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 1, 1

;-------------------------------------------------[相殺設定]

[State 11340, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA

;-------------------------------------------------[エフェクト]

[State 11340, 乱数]
type     = Varrandom
trigger1 = 1
v        = 10
range    = -3,3

[State 11340, 乱数]
type     = Varrandom
trigger1 = 1
v        = 20
range    = -3,3

[State 11340, エフェクト]
type       = Explod
trigger1   = time%5 = 0
anim       = 7320 + random%7
postype    = P1
pos        = 60, -65
random     = 20,20
scale      = 0.8 ,0.8
vel        = var(10), var(20)
sprpriority = 3

;-------------------------------------------------[終了]

[State 11340, ヘルパー消滅]
type     = DestroySelf
Trigger1 = var(2) >= 256
Trigger2 = Root,Movetype = H



;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; 特殊技 管理ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 霊撃札 / 霊撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 800]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 800
SprPriority = 1

;-----------------------------------------------------[ゲージ管理]

[State 800, カード消費]
type     = PowerAdd
trigger1 = !time
value    = -1000

;-------------------------------------------------[演出]

[State 800, 効果音] ;霊撃
Type     = PlaySnd
Trigger1 = AnimElem = 4
Value    = S5, 2

[State 800, 完全無敵]
Type     = NotHitBy
Trigger1 = time = [0,12]
Value    = SCA

;-------------------------------------------------[演出-2]

[State 800, エフェクト] ;霊撃エフェクトA
Type       = Helper
Trigger1   = AnimElem = 4
Pos        = 0, -55
PosType    = P1
ID         = 10800
StateNo    = 10800
Name       = "Reigeki"
OwnPal     = 1
Persistent = 0

[State 800, エフェクト] ;霊撃エフェクトB1
Type       = Helper
Trigger1   = AnimElem = 4
Pos        = 0, -55
PosType    = P1
ID         = 10801
StateNo    = 10801
Name       = "Reigeki"
OwnPal     = 1
Persistent = 0

[State 800, エフェクト] ;霊撃エフェクトB2
Type       = Helper
Trigger1   = AnimElem = 4
Pos        = 0, -55
PosType    = P1
ID         = 10802
StateNo    = 10801
Name       = "Reigeki"
OwnPal     = 1
Persistent = 0

[State 800, エフェクト] ;霊撃エフェクトC
Type       = Helper
Trigger1   = AnimElem = 4
Pos        = 0, 0
PosType    = P1
ID         = 10802
StateNo    = 10802
Name       = "Reigeki"
OwnPal     = 1
Persistent = 0

;-------------------------------------------------[ヒット定義]

[State 800, HitDef]
Type                = HitDef
trigger1            = AnimElem = 4
attr                = S, HA
hitflag             = MAF
guardflag           = MA
damage              = 0, 0
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
air.hittime         = 24 + (7*var(7))
guard.slidetime     = 21
guard.hittime       = 21
ground.velocity     = -10+(var(7)*-2), -8.5+(var(7)*-2)
guard.velocity      = -10
air.velocity        = -10+(var(7)*-2), -8.5+(var(7)*-2)
airguard.velocity   = -3, -6
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(40*FVar(0)*(1+(0.5*var(7)))) + (6000*(root,var(10)>=60))
getpower            = 0, 0
givepower           = 0, 0
ID                  = 8000
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

[State 800, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8050 - (10*var(7))
Persistent = 0
IgnoreHitPause = 1


;==============================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7005
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -60, -50)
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

[State 800, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.50

[State 800, 変数]  ;Smash Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 800, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 60

;-------------------------------------------------[カウンターヒット]

[State 800, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
Name     = "counter-hit"
Stateno  = 4500
ID       = 4500
Pos      = 10,-50
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[終了]

[State 800, ステート変更]
Type     = ChangeState
Trigger1 = AnimTime = 0
Value    = 0
Ctrl     = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [エフェクト] 霊撃 / エフェクト / 水平方向
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 10800]
Type     = A
MoveType = I
Physics  = N
Anim     = 4170
SprPriority = 9

[State 10800, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 10800, AngleDraw]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.75*(time*0.3) , 0.35*(time*0.3)

;-------------------------------------------------[透過設定]
[State 10800, Trans]
Type     = Trans
Trigger1 = 1
Trans    = Add

[State 10800, PalFX]
Type     = PalFX
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 10800, 変数]
type     = VarAdd
trigger1 = 1
var(2)   = 5

;-------------------------------------------------[終了]

[State 10800, DestroySelf]
Type     = DestroySelf
Trigger1 = Var(2) >= 256
trigger2 = time > 50


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [エフェクト] 霊撃 / エフェクト / 斜め方向
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 10801]
Type     = A
MoveType = I
Physics  = N
Anim     = 4170
SprPriority = 9

[State 10801, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 10801, AngleDraw]
Type     = AngleDraw
Trigger1 = IsHelper(10801)
value    = 45
Scale    = 0.75*(time*0.3) , 0.35*(time*0.3)

[State 10801, AngleDraw]
Type     = AngleDraw
Trigger1 = IsHelper(10802)
value    = -45
Scale    = 0.75*(time*0.3) , 0.35*(time*0.3)

;-------------------------------------------------[透過設定]
[State 10801, Trans]
Type     = Trans
Trigger1 = 1
Trans    = Add

[State 10801, PalFX]
Type     = PalFX
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 10801, 変数]
type     = VarAdd
trigger1 = 1
var(2)   = 5

;-------------------------------------------------[終了]

[State 10801, DestroySelf]
Type     = DestroySelf
Trigger1 = Var(2) >= 256
trigger2 = time > 50



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [エフェクト] 霊撃 / エフェクト / 足下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 10802]
Type     = A
MoveType = I
Physics  = N
Anim     = 4500
SprPriority = 9

[State 10802, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 10802, AngleDraw]
Type     = AngleDraw
Trigger1 = IsHelper(10802)
Scale    = 1*(time*0.3) , 0.25*(time*0.3)

;-------------------------------------------------[透過設定]

[State 10802, Trans]
Type     = Trans
Trigger1 = 1
Trans    = Add

[State 10802, PalFX]
Type     = PalFX
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 10802, 変数]
type     = VarAdd
trigger1 = 1
var(2)   = 17

;-------------------------------------------------[終了]

[State 10802, DestroySelf]
Type     = DestroySelf
Trigger1 = Var(2) >= 256
trigger2 = time > 20



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 龍魚の羽衣 / ガード反撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 810]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 850
SprPriority = 1

[State 810, カード消費]
type     = PowerAdd
trigger1 = !time
value    = -1000

;-------------------------------------------------[演出-1]

[State 810, 完全無敵]
Type     = NotHitBy
Trigger1 = time = [0,27]
Value    = SCA

[State 810, Superpause];暗転処理
type     = Superpause
trigger1 = !time
time     = 10
sound    = S3, 2
movetime = 10

;-------------------------------------------------[演出-2]

[State 810, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 5
value    = s2, 2

[State 810, 赤色エフェクト]
Type        = Helper
trigger1    = !time
name        = "Guard-Counter"
ID          = 8700
postype     = P1
pos         = 0, -45
Stateno     = 8700
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1
supermovetime  = 99999
pausemovetime  = 99999

;-------------------------------------------------[ヒット定義]

[State 810, HitDef]
type                = HitDef
trigger1            = Animelem = 5
attr                = S, SA
hitflag             = MAF
guardflag           = MA
damage              = 0, 0
animtype            = Hard
air.animtype        = Back
ground.type         = Low
priority            = 3, Hit
pausetime           = 4, 4
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21)
air.hittime         = 24 + (7*var(7))
ground.velocity     = -18, -1
guard.velocity      = -5
air.velocity        = -18, -1
airguard.velocity   = -4, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(60*FVar(0)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 0, 0
Guard.Kill          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;==============================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit = 1
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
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
Trigger1 = MoveGuarded = 1
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 810, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 810, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 100

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 810, ステート変更]
Type     = ChangeState
Trigger1 = AnimTime = 0
Value    = 0
Ctrl     = 1













