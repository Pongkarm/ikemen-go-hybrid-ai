
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; |スペルカード ステート|
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩符「彩光風鈴」 / 暗転開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2000]
Type     = S
MoveType = I
Physics  = S
Ctrl     = 0
Anim     = 2000
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2000, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-----------------------------------------------------[ゲージ管理]

[State 2000, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 13
Persistent     = 0
IgnoreHitPause = 1
Value          = -2000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 13
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 13
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2000, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 13
value    = s5,0

[state 2000, nothitby]
type     = nothitby
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

[State 2000, 暗転処理]
type     = SuperPause
trigger1 = time = 13
anim     = -1
sound    = -1
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2000, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 13
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2000, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 13
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;-------------------------------------------------[終了]

[State 2000, ステート移行]
Type     = ChangeState
Trigger1 = !Animtime
Value    = 2001



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩符「彩光風鈴」 / 攻撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2001]
Type     = S
MoveType = A
Physics  = N
Ctrl     = 0
anim     = 2001
SprPriority = 2

[State 2001, 接触判定]
Type     = null;PlayerPush
Trigger1 = 1
Value    = 0

;-------------------------------------------------[演出]

[State 2001, 速度]
type     = VelSet
trigger1 = !time
X        = 1.5

[State 2001, 効果音]
type     = playsnd
trigger1 = !time
value    = s210, 0
channel  = 0


[state 2001, エフェクト]
type      = Explod
trigger1  = (Time%20 = 0)
anim      = 12010
pos       = 10, 0
Scale     = 0.75, 0.75
vel       = 3, 0
id        = 10210
ownpal    = 1
sprpriority = 3
IgnoreHitPause = 1

[state 2001, エフェクト]
type      = Explod
trigger1  = (Time%20 = 0)
anim      = 12010
pos       = -10, 0
Scale     = 0.75, 0.75
vel       = -3, 0
id        = 10210
ownpal    = 1
sprpriority = 3
IgnoreHitPause = 1

[State 2001, 弾幕] ;エフェクト
type        = Helper
trigger1    = (Time%13 = 0)
name        = "Saikou-Hurin"
ID          = 12000
postype     = P1
pos         = 0, -50
Stateno     = 12000
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time
trigger1 = var(2) := 0
trigger1 = var(3) := 0
Persistent = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = VarAdd
Trigger1       = MoveContact = 1
var(2)         = 1
Persistent     = 1
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(3)   = 5;4

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(3) > 0
var(3)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(2) < 11
trigger1 = var(3) = 0

;-------------------------------------------------[ヒット定義]

[State 2001, HitDef]
type                = HitDef
Trigger1            = (var(2)<11) && (var(3)<=0)
Trigger1            = !movecontact
attr                = S, HA
hitflag             = MAF
guardflag           = MA
damage              = Floor(30*Fvar(5)), 5
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 1, 5 ;4, 3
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
ground.velocity     = -1.5, -3.75
guard.velocity      = -6
air.velocity        = -1.5, Ifelse(var(2)<8,-1.4,-2.8)
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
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
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -45) - Random%10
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

[State 2001, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98

[State 2001, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
var(10)        = 1

[State 2001, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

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

[State 2001, ステート移行]
Type     = ChangeState
Trigger1 = time > 62
Value    = 2002


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 彩符「彩光風鈴」 / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2002]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
anim     = 2002
SprPriority = 2

;-------------------------------------------------[演出]

[State 2002, 速度]
type     = Velmul
trigger1 = Animelemtime(8) >= 0
trigger1 = Vel X > 0
X        = 0.98

;-------------------------------------------------[終了]

[State 2002, ステート移行]
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 0
Ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 彩光風鈴 / 渦エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 12000]
Physics     = N
Anim        = 12000
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過]

[State 12000, 変数]
type     = VarAdd
trigger1 = (Root,StateNo != 2001)
trigger2 = (Root,MoveType = H)
var(2)   = 16

[state 12000, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(2), 256

;-------------------------------------------------[座標設定]

[state 12000, 本体に付属]
type     = BindToRoot
trigger1 = IsHelper(12000)
pos      = 0, 0

[state 12000, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 2, 2

;-------------------------------------------------[終了]

[State 12000, ヘルパー消滅]
type     = DestroySelf
trigger1 = Animtime = 0
trigger2 = var(2) > 256
trigger3 = (Root,MoveType = H)



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「星脈弾」 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2200]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2200
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2200, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-------------------------------------------------[終了]

[State 2200, ステート変更]
type     = ChangeState
trigger1 = Time > 4
value    = 2201


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「星脈弾」 / 暗転
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2201]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2201
SprPriority = 2

;-----------------------------------------------------[ゲージ管理]

[State 2201, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 0
Persistent     = 0
IgnoreHitPause = 1
Value          = -3000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 0
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 0
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2201, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 0
value    = s5, 0

[State 2201, 暗転処理]
type     = SuperPause
trigger1 = time = 0
anim     = -1
sound    = -1
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2201, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2201, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;-----------------------------------------------------[演出2]

[State 2201, 効果音]
type     = playsnd
trigger1 = time = 0
value    = s210, 2

[State 2201, エフェクト]
type        = Helper
trigger1    = !Time
name        = "efect"
ID          = 12205
postype     = P1
pos         = 65, -45
Stateno     = 12205
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
PauseMoveTime = 999999
SuperMoveTime = 999999
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 2201, 弾幕]
type        = Helper
trigger1    = !Time
name        = "Skill-Taikyoku"
ID          = 12200
postype     = P1
pos         = 65, -45
Stateno     = 12200
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
PauseMoveTime = 999999
SuperMoveTime = 999999
ignorehitpause = 1


;-----------------------------------------------------[終了]

[State 2201, ステート変更]
type     = ChangeState
trigger1 = Time > 40
value    = 2202



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「星脈弾」 / 攻撃中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2202]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2202
SprPriority = 2

;-----------------------------------------------------[演出]

[State 2202, 効果音]
type     = playsnd
trigger1 = Animelem = 5
value    = s210, 3

[State 2202, エフェクト]
type     = null;Explod
trigger1 = Animelem = 5
anim     =
ID = 4750
pos = -130, 0
postype = Left
bindtime = -1
removetime = -2
ownpal = 1
sprpriority = -1
facing = 1
scale = 0.5, 0.5
ignorehitpause = 1

;-----------------------------------------------------[終了]

[State 2202, ステート変更]
type     = ChangeState
trigger1 = Animtime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈弾 / 暗転中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12200]
MoveType = A
Physics  = N
Anim     = 12200
SprPriority = 6

[state 12200]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12200, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 12200, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[透過処理]

[state 12200, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[演出]

[State 12200, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12200, 設定反映]
type     = AngleDraw
trigger1 = time < 45
scale    = 0.15+(0.015*time), 0.15+(0.015*time)
value    = var(1)
ignorehitpause = 1

[State 12200, 設定反映]
type     = AngleDraw
trigger1 = time >= 45
scale    = 0.85+0.05*sin(time*Pi/180), 0.85+0.05*sin(time*Pi/180)
value    = var(1)
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 12200, ステート変更];発射ステートへ
type     = ChangeState
trigger1 = (root,Anim = 2202) && (root,AnimElemTime(4)=4)
value	 = 12201

[State 12200, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Root,StateNo != [2200,2202]
Trigger2 = Root,Movetype = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈弾 / 攻撃開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12201]
MoveType = A
Physics  = N
SprPriority = 6

[state 12201]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12201, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

;-------------------------------------------------[透過処理]

[state 12201, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12201, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12201, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.85+0.05*sin(time*Pi/180), 0.85+0.05*sin(time*Pi/180)
value    = var(1)
ignorehitpause = 0

[State 12201, 拡散エフェクト]
Type     = Helper
Trigger1 = !Time ;(time%12=0)
Name     = "Effect"
Stateno  = 12210
ID       = 12211
Pos      = 0, 0
PosType  = P1
OwnPal   = 1

;-------------------------------------------------[速度]

[State 12201, 速度]  ;通常版
type     = VelSet
trigger1 = !Time
X        = 7

;-------------------------------------------------[相殺設定]

[State 12201, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 12201, ステート変更]  ;終了(時間経過)
Type     = ChangeState
Trigger1 = Time = 1
value	 = 12202


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈弾 / 攻撃開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12202]
MoveType = A
Physics  = N
SprPriority = 6

[state 12202]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12202, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 12202, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12202, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.85+0.05*sin(time*Pi/180), 0.85+0.05*sin(time*Pi/180)
value    = var(1)
ignorehitpause = 0

;-------------------------------------------------[透過処理]

[state 12202, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12202, 拡散エフェクト]
Type     = Helper
Trigger1 = (time%10=0)
Name     = "Effect"
Stateno  = 12210
ID       = 12210
Pos      = 0, 0
PosType  = P1
OwnPal   = 1
ignorehitpause = 1

;-------------------------------------------------[相殺設定]

[State 12202, 変数] ;相殺強度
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
Stateno  = 12202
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
Trigger1       = MoveContact = 1
var(4)         = 1
Persistent     = 5
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(5)   = 8

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(5) > 0
var(5)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(4) < 5
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 12002, ガード認識]
Type     = AttackDist
Trigger1 = 1
Value    = 100

[State 12202, HitDef]
type                = HitDef
trigger1            = (var(4) < 5) && (var(5)<=0)
trigger1            = MoveType = A
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor(50*root,Fvar(5)), 0   ;Floor(30*root,Fvar(5)),0
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 5, 5
sparkno             = -1
sparkxy             = -10, -20
guard.sparkno       = -1
hitsound            = -1
guardsound          = -1
ground.slidetime    = 1;34
ground.hittime      = 34
guard.slidetime     = 27
guard.hittime       = 27
air.hittime         = 1;34
ground.velocity     = -12.25*Ifelse(var(4)>3,1,0.5), -6.25*Ifelse(var(4)>3,1,0.5)
guard.velocity      = -12
air.velocity        = -12.25*Ifelse(var(4)>3,1,0.5), -6.25*Ifelse(var(4)>3,1,0.5)
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*root,FVar(0)*(1+(0.5*root,var(7))))
getpower            = 0, 0
givepower           = 0, 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
value          = s0, 10
channel        = 7
Persistent     = 5
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded = 1
Trigger1       = P2Movetype = H
value          = s1, 0
channel        = 7
Persistent     = 5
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
Persistent =5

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
Persistent = 5

;-------------------------------------------------[補正]

[State 12200, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 5
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.95

[State 12200, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 12200, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 5
IgnoreHitPause = 1
var(10)        = 4

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -44
persistent     = 5
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 5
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

[State 12202, ステート変更]  ;終了(時間経過)
Type     = ChangeState
;Trigger1 = Time = 200
trigger1 = var(0) > 5
value	 = 12203

[State 10361, ヘルパー消滅]  ;終了(相手に接触)
Type     = ChangeState; DestroySelf
Trigger1 = FrontEdgeBodyDist <= -50
;Trigger2 = Root,Movetype = H
trigger2 = var(4) >= 5
value	 = 12203


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈弾 / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12203]
MoveType = A
Physics  = N
SprPriority = 5

[state 12203]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12203, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12203, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.85-(time*0.25), 0.85-(time*0.25)
value    = var(1)
ignorehitpause = 0

;-------------------------------------------------[演出]

[State 12203, 変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 12203, 変数]
type     = VarAdd
trigger1 = Time
var(2)   = 16

[state 12203, 透過]
type     = trans
trigger1 = 1
trans    = addalpha
Alpha    = 256, 256

[State 12203, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[State 12203, ヘルパー消滅]
Type     = DestroySelf
trigger1 = Time >=15
Trigger2 = var(2) > 255



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈弾 / 暗転時エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 12205]
MoveType    = I
Physics     = N
Anim        = 12202
SprPriority = 2

[State 12205, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------------------------[透過]

[state 12205, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12205, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(10),256-Var(10),256-Var(10)
add      = -(var(10)),-(var(10)),-(var(10))
color    = 256

[state 12205, 変数]
type      = VarAdd
trigger1  = time > 10
var(10)   = 8

[State 12205, 変数]  ;初期サイズ用
Type     = VarSet
Trigger1 = !time
fvar(0)  = 2.4

[State 12205, 変数]  ;サイズ用
Type     = VarAdd
Trigger1 = time > 10
fvar(0)  = -0.02

[State 12205, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = FVar(0), FVar(0)

;-------------------------------------------------[終了]

[State 12205, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time = 40
trigger2 = fvar(0) <= 0






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈弾 / 拡散エフェクト (のようなもの)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 12210]
MoveType    = I
Physics     = N
Anim        = 12204
SprPriority = 2

[State 12210, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 12210, 位置]
type     = PosAdd
trigger1 = !Time
X        = 15

;--------------------------------------------------[透過]

[state 12210, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12210, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(10),256-Var(10),256-Var(10)
add      = -(var(10)),-(var(10)),-(var(10))
color    = 256

[state 12210, 変数]
type      = VarAdd
trigger1  = 1
var(10)   = 12

;---------------------------------------------------[サイズ]

[State 12210, 変数]  ;Xサイズ用
Type     = VarAdd
Trigger1 = 1
fvar(0)  = 0.15

[State 12210, 乱数] ;Yサイズ用
Type     = VarRandom
Trigger1 = !Time
V        = 2
Range    = 400, 900

[State 12210, 変数] ;Yサイズ用
Type     = VarSet
Trigger1 = !Time
fvar(1)  = Var(2)*0.001

[State 12210, 乱数] ;Yサイズ用
Type     = VarAdd
Trigger1 = 1
FV       = 1
Value    = 0.015

[State 12210, 角度]
Type     = AngleSet
Trigger1 = !Time
Value    = 0+Random%359

[State 12210, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = FVar(0)+(Time*0.04), FVar(1)

;-------------------------------------------------[終了]

[State 12210, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Var(10) >= 255 





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 撃符「大鵬拳」
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2300]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2300
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2300, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-----------------------------------------------------[ゲージ管理]

[State 2300, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 9
Persistent     = 0
IgnoreHitPause = 1
Value          = -3000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 9
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 9
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2300, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 9
value    = s5,0

[State 2300, 暗転処理]
type     = SuperPause
trigger1 = time = 9
anim     = -1
sound    = -1
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2300, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 9
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2300, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 9
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;=====================================================================[ここから攻撃]

;-------------------------------------------------[演出]

[State 2300, 効果音]
type     = playsnd
trigger1 = Animelem = 7
value    = s210, 6
channel  = 0

[State 2300, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 7
name        = "Taihou-ken"
ID          = 12300
postype     = P1
pos         = 45, -80
Stateno     = 12300
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2300, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 7
name        = "Taihou-ken"
ID          = 12310
postype     = P1
pos         = 45, -80
Stateno     = 12310
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 2300, HitDef]
type                = HitDef
Trigger1            = Animelem = 7
attr                = S, HA
hitflag             = MAF
guardflag           = M
damage              = Floor(175*Fvar(5)), 44
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0
ground.slidetime    = 34
ground.hittime      = 34
guard.slidetime     = 31
guard.hittime       = 31
air.hittime         = 34
ground.velocity     = -3, -30
guard.velocity      = -6
air.velocity        = -2, -30
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(0)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 0, 0
Guard.Kill          = 0
Ground.CornerPush.VelOff   = -6
Air.CornerPush.VelOff      = -6
Down.CornerPush.VelOff     = -6
Guard.CornerPush.VelOff    = -6
fall.Xvelocity      = -1     ;バウンドの横ベクトル
fall.Yvelocity      = -10    ;バウンドの縦ベクトル

;==============================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit = 1
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -45) - Random%10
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

[State 2300, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.75

[State 2300, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 50

[State 2300, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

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

[State 2300, ステート移行]
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 大鵬拳 / エフェクト(虹)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12300]
Physics     = N
Anim        = 12300
SprPriority = 5

[State 12300]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 12300, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 12300, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,20]
fvar(1)   = 0.2

[State 12300, 透過用変数]
type     = VarAdd
trigger1 = time >= 20
fvar(1)   = 0.04

[State 12300, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.5+fvar(1)/4 , 1+fvar(1)/2
Value    = 48;35

;-------------------------------------------------[透過設定]

[State 12300, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 12300, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 12300, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 6

;-------------------------------------------------[終了]

[State 12300, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 45
trigger2 = var(2) > 256



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 大鵬拳 / エフェクト(中心)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12310]
Physics     = N
Anim        = 12310
SprPriority = 5

[State 12300]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 12310, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 12310, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,25]
fvar(1)   = 0.05

[State 12310, サイズ用変数]
type     = VarAdd
trigger1 = time >= 25
fvar(1)   = 0.01

[State 12310, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.25+fvar(1),0.25+fvar(1)  ;0.125+fvar(1) , 0.125+fvar(1)
Value    = 130

;-------------------------------------------------[透過設定]

[State 12310, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 12310, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 12310, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 6

;-------------------------------------------------[終了]

[State 12310, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 44
trigger2 = var(2) > 256



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「地龍天龍脚」 / 暗転開始 > 踏み込み
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2400]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2400
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2400, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-----------------------------------------------------[ゲージ管理]

[State 2400, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 7
Persistent     = 0
IgnoreHitPause = 1
Value          = -3000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 7
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 7
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2400, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 7
value    = s5,0

[State 2400, 暗転処理]
type     = SuperPause
trigger1 = time = 7
anim     = -1
sound    = -1
darken   = 0
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2400, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 7
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2400, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 7
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;============================================================================
;  踏み込み
;============================================================================

;-------------------------------------------------[演出]

[State 2400, 速度]
type     = PosAdd
trigger1 = Animelem = 5
X        = 20

[State 2400, 速度]
type     = PosAdd
trigger1 = Animelem = 6
X        = 25

[State 2400, 効果音]
type     = Playsnd
trigger1 = Time = 56
value    = s210,11

[State 2400, エフェクト]
type        = Helper
trigger1    = Animelem = 7
name        = "Spell-tenryu"
ID          = 12400
postype     = P1
pos         = 0, 0
Stateno     = 12400
ownpal      = 1
persistent  = 0
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 2400, エフェクト]
type        = Helper
trigger1    = Animelem = 7
name        = "Spell-tenryu"
ID          = 12401
postype     = P1
pos         = 0, 0
Stateno     = 12401
size.Xscale = 0.5
size.Xscale = 0.5
ownpal      = 1
persistent  = 0
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;-------------------------------------------------[ヒット定義]

[State 2400, HitDef]
type                = HitDef
trigger1            = AnimElem = 7
attr                = S, SA
hitflag             = MAF
guardflag           = L
damage              = Floor(100*Fvar(5)), 20
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 34
ground.hittime      = 34
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 31)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 31)
air.hittime         = 34
ground.velocity     = -1, -7
guard.velocity      = -4
air.velocity        = -1, -7
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(1)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 10, 5
Gurad.Kill          = 0
Ground.CornerPush.VelOff   = -2
Air.CornerPush.VelOff      = -2
Down.CornerPush.VelOff     = -2
Guard.CornerPush.VelOff    = -2

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -30, -20)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 0, 10)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 2400, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.96

[State 2400, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

;-------------------------------------------------[終了]

[State 2400, ステート移行]
Type     = ChangeState
Trigger1 = !Animtime
Value    = 2401


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「地龍天龍脚」 / 攻撃中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2401]
Type     = A
MoveType = A
Physics  = N
Ctrl     = 0
Anim     = 2401
SprPriority = 2

[State 2401]
type     = PlayerPush
trigger1 = 1
value    = 0
ignorehitpause = 1

;-------------------------------------------------[演出]

[State 2401, 速度]
type     = PosAdd
trigger1 = !time
Y        = -2

[State 2401, 速度]
type     = Velset
trigger1 = 1
X        = 12*Cos(22*Pi/180)
Y        =-12*Sin(22*Pi/180)

[State 2401, 速度]
type     = Velmul
trigger1 = Var(3) > 0
X        = 0.05
Y        = 0.05

[State 2400, 効果音]
type     = Playsnd
trigger1 = !Time
value    = s210,12

[State 2400, エフェクト]
type        = Helper
trigger1    = Animelem = 2
name        = "Spell-tenryu"
ID          = 12405
postype     = P1
pos         = 0, 0
Stateno     = 12405
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1
SuperMoveTime = 0
PauseMoveTime = 0

;-------------------------------------------------[ヒット定義]

[State 2400, HitDef]
type                = HitDef
;triggerAll          = Time < 54
trigger1            = Time%3 = 0
trigger1            = var(2) < 18 
attr                = A, HA
hitflag             = MAF
guardflag           = H
damage              = Floor(15*Fvar(5)), 3
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 2, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24
ground.velocity     = -12.25, -10
guard.velocity      = -12
air.velocity        = -12.25, -10
airguard.velocity   = -12, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(1)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 5, 5
Gurad.Kill          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


[State 2400, HitDef]
type                = HitDef
trigger1            = (var(2) >= 18) && (Time >= 5)
attr                = A, HA
hitflag             = MAF
guardflag           = H
damage              = Floor(150*Fvar(5)), 30
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0
ground.slidetime    = 24
ground.hittime      = 24
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 21, 27)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 21, 27)
air.hittime         = 24
ground.velocity     = 0, -10
guard.velocity      = -12
air.velocity        = -0, -10
airguard.velocity   = -12, -3
Gurad.Kill          = 0
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(1)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 5, 5
Persistent          = 0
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
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -45) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 3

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
Persistent = 3

;-------------------------------------------------[補正]

[State 2401, 変数]  ;Rate補正
Type           = VarSet
TriggerALL     = (Time < 54) || var(2) < 18
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 2
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.99

[State 2401, 変数]  ;Rate補正
Type           = VarSet
TriggerALL     = (Time = 54) || var(2) >= 18
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 2401, 変数]  ;Rimit
Type           = VarAdd
TriggerALL     = (Time = 54) || var(2) >= 18
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 2
IgnoreHitPause = 1
var(10)        = 100

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time
trigger1 = var(2) := 0
trigger1 = var(3) := 0
Persistent = 0

[State a, 変数] ;セイフティ 解除
type     = varset
trigger1 = !Time
var(0)   = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = VarSet
Trigger1       = MoveContact = 1
var(2)         = Var(2) + 1
Persistent     = 2
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(3)   = 3
ignorehitpause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(3) > 0
var(3)   = -1

[State a, 変数] ;セイフティ [技持続 時間]
Type           = Varadd
Trigger1       = MoveContact = 1
var(0)         = -1
Persistent     = 2
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [技持続 時間]
Type     = Varadd
Trigger1 = 1
var(0)   = 1
IgnoreHitPause = 0

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(2) < 19 && var(3)=0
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

;-------------------------------------------------[終了]

[State 2401, ステート移行]
Type     = ChangeState
;Trigger1 = (time >= 75) && (var(2)>0)
;Trigger2 = (time >= 24) && (Var(2)=0)
Trigger1 = var(0) >= 56
Value    = 2402


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「地龍天龍脚」 / 落下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2402]
Type     = A
MoveType = I
Physics  = N
Ctrl     = 0
anim     = 2402
SprPriority = 2

;-------------------------------------------------[速度]

[State 2402, 速度]
type     = VelMul
trigger1 = time < 10
X        = 0.93
Y        = 0.9

[State 2402, 速度]
type     = VelAdd
trigger1 = 1
Y        = 0.225

;-------------------------------------------------[終了]

[State 2402, ステート移行]
Type     = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = pos Y >= 0
Value    = 2403
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 極彩「彩光乱舞」 / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2403]
Type    = S
Physics = S
velset  = 0,0
Anim    = 2403
ctrl    = 0

[State 2403, 接地]
type     = PosSet
trigger1 = Time = 0
Y        = 0

[State 2403, 効果音]
type     = PlaySnd
trigger1 = Time = 0
value    = s52, 0

[State 2403, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 地龍天龍脚 / 震脚A
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12400]
MoveType = A
Physics  = N
Anim     = 12400
SprPriority = 1

[state 12400]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過処理]

[State 12400, 変数]
Type     = VarSet
Trigger1 = !time
var(1)   = 0

[State 12400, 変数]
Type     = VarAdd
Trigger1 = Time >= 48
var(1)   = 8

[state 12400, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(1), 256

;-------------------------------------------------[各種設定]

[State 12400, 変数]
Type     = VarSet
Trigger1 = !time
fvar(2)   = 0

[State 12400, 変数]
Type     = VarAdd
Trigger1 = Time < 30
fvar(2)  = 0.08

[State 12400, 変数]
Type     = VarAdd
Trigger1 = Time >= 30
fvar(2)   = 0.04

[state 12400, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 1.4+fvar(2), 0.125+(0.015*time)

;-------------------------------------------------[エフェクト]

[State 12400, 乱数]
type     = Varrandom
trigger1 = 1
v        = 10
range    = -40, 40

[State 12400, 乱数]
type     = Varrandom
trigger1 = 1
v        = 11
range    = -40, 40

[State 12400, 乱数]
type     = Varrandom
trigger1 = 1
v        = 12
range    = -40, 40

[State 12400, 乱数]
type     = Varrandom
trigger1 = 1
v        = 13
range    = -40, 40

[State 12400, 乱数]
type     = Varrandom
trigger1 = 1
v        = 20
range    = -30, -5

[State 12400, 乱数]
type     = Varrandom
trigger1 = 1
v        = 21
range    = -30, -5


[State 12400, エフェクト]
type       = Explod
TriggerAll = time < 8
trigger1   = time%4 = 0
anim       = 7340 + random%7
postype    = P1
pos        = 0, 0
random     = 20, 45
scale      = 1 ,1
vel        = var(10)/10, var(20)/10
sprpriority = 3

[State 12400, エフェクト]
type       = Explod
TriggerAll = time < 8
trigger1   = time%4 = 2
anim       = 7340 + random%7
postype    = P1
pos        = 0, 0
random     = 20, 45
scale      = 1 ,1
vel        = var(11)/10, var(21)/10
sprpriority = 3

[State 12400, エフェクト]
type       = Explod
TriggerAll = time < 8
trigger1   = time%4 = 1
anim       = 7340 + random%7
postype    = P1
pos        = 0, 0
random     = 20, 45
scale      = 1 ,1
vel        = var(12)/10, var(20)/10
sprpriority = 3

[State 12400, エフェクト]
type       = Explod
TriggerAll = time < 8
trigger1   = time%4 = 0
anim       = 7340 + random%7
postype    = P1
pos        = 0, 0
random     = 20, 45
scale      = 1 ,1
vel        = var(13)/10, var(21)/10
sprpriority = 3

;-------------------------------------------------[終了]

[State 12400, ヘルパー消滅]
type     = DestroySelf
;Trigger1 = Time = 80
Trigger1 = var(1) >= 256
Trigger2 = Root,Movetype = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 地龍天龍脚 / 震脚B
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12401]
MoveType = A
Physics  = N
Anim     = 12401
SprPriority = 1

[state 12400]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過処理]

[State 12400, 変数]
Type     = VarSet
Trigger1 = !time
var(1)   = 0

[State 12400, 変数]
Type     = VarAdd
Trigger1 = Time >= 50
var(1)   = 8

[state 12400, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(1), 256

;-------------------------------------------------[各種設定]

[State 12400, 変数]
Type     = VarSet
Trigger1 = !time
fvar(2)   = 0

[State 12400, 変数]
Type     = VarAdd
Trigger1 = Time < 30
fvar(2)   = 0.1

[State 12400, 変数]
Type     = VarAdd
Trigger1 = Time >= 30
fvar(2)   = 0.05

[state 12400, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 1.4+fvar(2), 0.125+(0.015*time)

;-------------------------------------------------[終了]

[State 12400, ヘルパー消滅]
type     = DestroySelf
;Trigger1 = Time = 80
Trigger1 = var(1) >= 256
Trigger2 = Root,Movetype = H



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 地龍天龍脚 / 龍の如きシルエット
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12405]
MoveType = A
Physics  = N
Anim     = 11340
SprPriority = 6

[state 12405]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12405, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6


;-------------------------------------------------[透過処理]

[state 12405, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
Alpha    = 256-var(2), 256

[State 12405, 変数]
type     = Varadd
trigger1 = (root,Stateno != 2400) && (root,Stateno != 2401)
var(2)   = 26

;-------------------------------------------------[各種設定]

[State 12405, 本体に付属]
Type     = BindToroot
trigger1 = 1
pos      = 0, 0

[state 12405, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 1, 1

;-------------------------------------------------[相殺設定]

[State 12405, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA

;-------------------------------------------------[エフェクト]

[State 12405, 乱数]
type     = Varrandom
trigger1 = 1
v        = 10
range    = -3,3

[State 12405, 乱数]
type     = Varrandom
trigger1 = 1
v        = 20
range    = -3,3

[State 12405, エフェクト]
type       = Explod
trigger1   = time%4 = 0
anim       = 7320 + random%7
postype    = P1
pos        = 60, -65
random     = 20,20
scale      = 0.8 ,0.8
vel        = var(10), var(20)
sprpriority = 3

;-------------------------------------------------[終了]

[State 12405, ヘルパー消滅]
type     = DestroySelf
Trigger1 = var(2) >= 256
Trigger2 = Root,Movetype = H













;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 極彩「彩光乱舞」 / 暗転開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2500]
Type     = S
MoveType = I
Physics  = S
Ctrl     = 0
Anim     = 2500
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2500, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-----------------------------------------------------[ゲージ管理]

[State 2500, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 13
Persistent     = 0
IgnoreHitPause = 1
Value          = -4000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 13
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 13
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2500, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 13
value    = s5,0

[state 2500, nothitby]
type     = nothitby
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

[State 2500, 暗転処理]
type     = SuperPause
trigger1 = time = 13
anim     = -1
sound    = -1
darken   = 0
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2500, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 13
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2500, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 13
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;-------------------------------------------------[終了]

[State 2500, ステート移行]
Type     = ChangeState
Trigger1 = !Animtime
Value    = 2501


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 極彩「彩光乱舞」 / 攻撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2501]
Type     = A
MoveType = A
Physics  = N
Ctrl     = 0
anim     = 2501
SprPriority = 2

[State 2501, 接触判定]
Type     = null;PlayerPush
Trigger1 = 1
Value    = 0

[state 2501, nothitby]
type     = nothitby
trigger1 = time < 12
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[演出]

[State 2501, 速度]
type     = VelSet
trigger1 = !time
Y        = -5

[State 2501, 速度]
type     = VelSet
trigger1 = time = 10
Y        = -2

[State 2501, 速度]
type     = VelSet
trigger1 = time = 60
Y        = -1

[State 2501, 効果音]
type     = playsnd
trigger1 = !time
value    = s210, 1
channel  = 0

[State 2501, 弾幕] ;エフェクト
type        = Helper
trigger1    = (Time%14 = 0)
name        = "Saikou-ranbu"
ID          = 12500
postype     = P1
pos         = 0, -50
Stateno     = 12500
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time
trigger1 = var(2) := 0
trigger1 = var(3) := 0
Persistent = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = VarAdd
Trigger1       = MoveContact = 1
var(2)         = 1
Persistent     = 3
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(3)   = 3

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(3) > 0
var(3)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(2) < 36
trigger1 = var(3) = 0

;-------------------------------------------------[ヒット定義]

[State 2501, HitDef]
type                = HitDef
Trigger1            = (var(2)<35) && (var(3)<=0)
Trigger1            = !MoveContact
attr                = S, HA
hitflag             = MAF
guardflag           = MA
damage              = Floor(20*Fvar(5)), 5
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 3, 2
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
ground.velocity     = 1, -6
guard.velocity      = -6
air.velocity        = 0, -3 + (-3*(var(2)>32))
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(6000*FVar(0)*(1+(0.5*var(7))))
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
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -45) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 3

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
Persistent = 3

;-------------------------------------------------[補正]

[State 2501, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 3
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98

[State 2501, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 3
IgnoreHitPause = 1
var(10)        = 1

[State 2501, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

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

[State 2501, ステート移行]
Type     = ChangeState
Trigger1 = time > 100;19
Value    = 2502


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 極彩「彩光乱舞」 / 落下
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2502]
Type     = A
MoveType = A
Physics  = N
Ctrl     = 0
anim     = 2502
SprPriority = 2

;-------------------------------------------------[速度]

[State 2502, 速度]
type     = VelAdd
trigger1 = Animelemtime(5) >= 0
Y        = 0.075

[State 2502, 速度]
type     = VelAdd
trigger1 = Animelemtime(7) >= 0
Y        = 0.125

;-------------------------------------------------[終了]

[State 2502, ステート移行]
Type     = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = pos Y >= 0
Value    = 2503
Ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 極彩「彩光乱舞」 / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2503]
Type    = S
Physics = S
velset  = 0,0
Anim    = 2503
ctrl    = 0

[State 2503, 接地]
type     = PosSet
trigger1 = Time = 0
Y        = 0

[State 2503, 効果音]
type     = PlaySnd
trigger1 = Time = 0
value    = s52, 0

[State 2503, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 彩光風鈴 / 渦エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 12500]
Physics     = N
Anim        = 12500
SprPriority = 5

[state a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[透過]

[State 12500, 変数]
type     = VarAdd
trigger1 = (Root,StateNo != 2501)
trigger2 = (Root,MoveType = H)
var(2)   = 16


[state 12500, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(2), 256


;-------------------------------------------------[座標設定]

[state 12500, 本体に付属]
type     = BindToRoot
trigger1 = IsHelper(12500)
pos      = 0, 0

[state 12500, 設定反映]
type     = angleDraw
trigger1 = 1
Scale	 = 2, 2

;-------------------------------------------------[エフェクト-速度設定]

[State 12500, 乱数]; X速度
type     = Varrandom
trigger1 = 1
v        = 10
range    = -50, 50

[State 12500, 乱数]; Y速度
type     = Varrandom
trigger1 = !time
v        = 11
range    = -50,-30

[State 12500, エフェクト]
type       = Explod
trigger1   = time%30 = 0
anim       = 7340+(random%7)
postype    = P1
pos        = 0, -40
random     = 20,20
scale      = 0.75 ,0.75
vel        = var(10)/10, var(11)/10
accel      = 0,0.15
sprpriority = 3
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 12500, ヘルパー消滅]
type     = DestroySelf
trigger1 = Animtime = 0
trigger2 = var(2) > 256
trigger3 = (Root,MoveType = H)




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「猛虎内勁」 / 暗転開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 2700]
Type     = S
MoveType = I
Physics  = S
Ctrl     = 0
Anim     = 2700
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2700, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-----------------------------------------------------[ゲージ管理]

[State 2700, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 9
Persistent     = 0
IgnoreHitPause = 1
Value          = -3000;4000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 9
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 9
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2700, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 9
value    = s5,0

[state 2700, nothitby]
type     = nothitby
trigger1 = time = 9
value    = SCA
time     = 40
ignorehitpause = 1

[State 2700, 暗転処理]
type     = SuperPause
trigger1 = time = 9
anim     = -1
sound    = -1
darken   = 0
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2700, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 9
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2700, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 9
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999


;=================================================
;		こ こ か ら 効 果 発 動
;=================================================

;-------------------------------------------------[変数処理]

[state a, 虎勁 効果時間]
type     = varset
trigger1 = Time = 9
var(16)  = 0

[state a, 虎勁 効果時間]
type     = varset
trigger1 = Time = 9
var(16)  = 480

[State 2700, 変数]
type     = Varset
trigger1 = !time
var(0)   = 0

[State 2700, 変数]
type     = VarAdd
trigger1 = time >= 9
var(0)   = 1

;-------------------------------------------------[演出]

[State 2700, 効果音]
type     = PlaySnd
trigger1 = Time = 49
value    = s210, 10

[State 2700, エフェクト]
type        = Helper
trigger1    = var(0) %10 = 1
trigger1    = (time <= 59)
name        = "Skill-Kokei"
ID          = 11141
postype     = P1
pos         = -10, 0
Stateno     = 11141
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2700, エフェクト]
type        = Helper
trigger1    = (time = 49)
name        = "Skill-Kokei"
ID          = 12702
postype     = P1
pos         = -10, 0
Stateno     = 12702
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2700, エフェクト]
type        = Helper
trigger1    = (time = 49)
name        = "Skill-Kokei"
ID          = 12700
postype     = P1
pos         = -10, 0
Stateno     = 12700
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1
PauseMoveTime = 999999
SuperMoveTime = 999999

;-------------------------------------------------[終了]

[State 2700, ステート移行]
Type     = ChangeState
Trigger1 = time >= 47+40
Value    = 2701


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 気符「猛虎内勁」 / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 2701]
Type     = S
MoveType = I
Physics  = S
Ctrl     = 0
Anim     = 2702
SprPriority = 2

;-------------------------------------------------[終了]

[State 2701, ステート移行]
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 虎勁 / エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 12700]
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

[state 12700, 変数]
type     = VarAdd
trigger1 = (time%4 = 3)
var(1)   = 1

[state 12700, 設定反映]
type     = AngleDraw
trigger1 = 1
Scale	 = 0.5*(1+var(1)*0.1), 0.5

;-------------------------------------------------[透過設定]

[State 12700, 透過処理]
Type     = Trans
Trigger1 = time < 11
trans    = addalpha
Alpha    = 0+floor((256/11)*time), 256

[State 12700, 透過処理]
Type     = Trans
Trigger1 = time = [11,27]
trans    = add

[State 12700, 透過処理]
Type     = Trans
Trigger1 = time > 27
trans    = addalpha
Alpha    = 256-(var(0)), 256

[state 12700, 変数]
type     = VarAdd
trigger1 = time > 27
var(0)   = 7

[State 12700, ヘルパー消滅]
type     = DestroySelf
trigger1 = Var(0) >= 256
trigger2 = Root,Movetype = H
trigger3 = Root,Stateno != [2700,2702]


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 猛虎内勁 / オーラ2
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 12702]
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

[state 12702, 変数]
type     = VarAdd
trigger1 = (time%4 = 3)
var(1)   = 1

[State 12702, サイズ変更]
type     = AngleDraw
trigger1 = 1
scale    = 0.7*(1+((var(1))*0.06)),0.7*(1+((var(1))*0.06))

;-------------------------------------------------[透過設定]

[State 12702, 透過処理]
Type     = Trans
Trigger1 = time < 11
trans    = addalpha
Alpha    = 0+floor((256/11)*time), 256

[State 12702, 透過処理]
Type     = Trans
Trigger1 = time = [11,27]
trans    = add

[State 12702, 透過処理]
Type     = Trans
Trigger1 = time > 27
trans    = addalpha
Alpha    = 256-(var(0)), 256

[state 12702, 変数]
type     = VarAdd
trigger1 = time > 27
var(0)   = 7

[State 12702, ヘルパー消滅]
type     = DestroySelf
trigger1 = Var(0) >= 256
trigger2 = Root,Movetype = H
trigger3 = Root,Stateno != [2700,2702]





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 星気「星脈地転弾」 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 2800]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2800
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2800, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-------------------------------------------------[終了]

[State 2800, ステート変更]
type     = ChangeState
trigger1 = Time > 4
value    = 2801


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 星気「星脈地転弾」 / 暗転
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2801]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2801
SprPriority = 2

;-----------------------------------------------------[ゲージ管理]

[State 2801, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 0
Persistent     = 0
IgnoreHitPause = 1
Value          = -5000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 0
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 0
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2801, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 0
value    = s5, 0

[State 2801, 暗転処理]
type     = SuperPause
trigger1 = time = 0
anim     = -1
sound    = -1
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2801, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2801, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;-----------------------------------------------------[演出2]

[State 2801, 効果音]
type     = playsnd
trigger1 = time = 0
value    = s210, 2

[State 2801, エフェクト]
type        = Helper
trigger1    = !Time
name        = "Skill-Seimyaku"
ID          = 12806
postype     = P1
pos         = 65, -55
Stateno     = 12806
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
PauseMoveTime = 999999
SuperMoveTime = 999999
ignorehitpause = 1

;-------------------------------------------------[弾幕展開]

[State 2801, 弾幕]
type        = Helper
trigger1    = !Time
name        = "Skill-Seimyaku"
ID          = 12800
postype     = P1
pos         = 65, -55
Stateno     = 12800
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
PauseMoveTime = 999999
SuperMoveTime = 999999
ignorehitpause = 1

;-----------------------------------------------------[終了]

[State 2801, ステート変更]
type     = ChangeState
trigger1 = Time > 40
value    = 2802



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 星気「星脈地転弾」 / ホールド中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 2802]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2802
SprPriority = 2

;-----------------------------------------------------[演出]

[State 2802, 効果音]
type     = playsnd
trigger1 = !time
value    = s210, 4

[State 2802, エフェクト]
type        = Helper
trigger1    = (Time%10 = 0)
name        = "Skill-Seimyaku"
ID          = 12807
postype     = P1
pos         = 65, -55
Stateno     = 12807
size.xscale = 1
size.yscale = 1
ownpal      = 1
PauseMoveTime = 999999
SuperMoveTime = 999999
ignorehitpause = 1

;-----------------------------------------------------[終了]

[State 2802, ステート変更]
type     = ChangeState
trigger1 = Animtime = 0
value    = 2803



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 星気「星脈地転弾」 / 攻撃中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 2803]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2803
SprPriority = 2

;-----------------------------------------------------[演出]

[State 2803, 効果音]
type     = playsnd
trigger1 = Animelem = 4
value    = s210, 5

;-----------------------------------------------------[終了]

[State 2803, ステート変更]
type     = ChangeState
trigger1 = Animtime = 0
value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 星脈地転弾 / 暗転中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12800]
MoveType = A
Physics  = N
Anim     = 12800
SprPriority = 6

[state 12800]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12800, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 12800, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[透過処理]

[state 12800, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[演出]

[State 12800, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12800, 設定反映]
type     = AngleDraw
trigger1 = time < 40
scale    = 0.40+(0.015*time), 0.40+(0.015*time)
value    = var(1)
ignorehitpause = 1

[State 12800, 設定反映]
type     = AngleDraw
trigger1 = time >= 40
scale    = 1.15+0.05*sin(time*Pi/180), 1.15+0.05*sin(time*Pi/180)
value    = var(1)
ignorehitpause = 1

;-------------------------------------------------[終了]

[state 12800, ステート変更];ホールドステートへ
type     = ChangeState
trigger1 = (root,StateNo = 2802)
value	 = 12801

[State 12800, ヘルパー消滅]
type     = DestroySelf
Trigger1 = Root,StateNo != [2800,2803]
Trigger2 = Root,Movetype = H


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 星脈地転弾 / ホールド中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12801]
MoveType = A
Physics  = N
SprPriority = 6

[state 12801]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12801, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6
ignorehitpause = 1

;-------------------------------------------------[透過処理]

[state 12801, 透過]
type     = Trans
trigger1 = 1
trans    = Add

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
Stateno  = 12801
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[演出]

[State 12801, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12801, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 1.15+0.05*sin(time*Pi/180), 1.15+0.05*sin(time*Pi/180)
value    = var(1)
ignorehitpause = 0

;-------------------------------------------------[連続ヒット制御]

[State a, 変数] ;セイフティ 解除
type     = null
trigger1 = !Time && (prevstateNo != 12801)
trigger1 = var(4) := 0
trigger1 = var(5) := 0
Persistent = 0

[State a, 変数] ;セイフティ [回数カウント]
Type           = VarAdd
Trigger1       = MoveContact = 1
var(4)         = 1
Persistent     = 1
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(5)   = 8

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(5) > 0
var(5)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(4) < 8
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 12801, ガード認識]
Type     = AttackDist
Trigger1 = 1
Value    = 120

[State 12801, HitDef]
type                = HitDef
trigger1            = (var(4) < 8) && (var(5)<=0)
trigger1            = MoveType = A
attr                = S, HP
hitflag             = MAF
guardflag           = MA
damage              = Floor(10*root,Fvar(5)), 2
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 1, 9
sparkno             = -1
sparkxy             = -10, -20
guard.sparkno       = -1
hitsound            = -1
guardsound          = -1
ground.slidetime    = 1;34
ground.hittime      = 34
guard.slidetime     = 27
guard.hittime       = 27
air.hittime         = 1;34
ground.velocity     = -0.5, -3.25*Ifelse(var(4)>5,1,0.5)
guard.velocity      = -3
air.velocity        = -0.5, -3.25*Ifelse(var(4)>5,1,0.5)
airguard.velocity   = -3, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*root,FVar(0)*(1+(0.5*root,var(7))))
getpower            = 0, 0
givepower           = 0, 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
value          = s0, 10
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

[State 12800, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 1
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.99

[State 12800, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

;-------------------------------------------------[終了]

[state 12801, ステート変更];射出ステートへ
type     = ChangeState
trigger1 = (root,StateNo = 2803)
value	 = 12802

[State 12801, ヘルパー消滅]
type     = ChangeState;DestroySelf
Trigger1 = Root,StateNo != [2800,2803]
Trigger2 = Root,Movetype = H
value    = 12805


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈地転弾 / 攻撃開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12802]
MoveType = A
Physics  = N
Anim     = 12801
SprPriority = 6

[state 12802]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12802, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6
ignorehitpause = 1

[State 12802, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12802, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 1.15+0.05*sin(time*Pi/180), 1.15+0.05*sin(time*Pi/180)
value    = var(1)
ignorehitpause = 0

;-------------------------------------------------[速度]

[State 12201, 速度]  ;通常版
type     = VelSet
trigger1 = !Time
X        = 7

;-------------------------------------------------[透過処理]

[state 12802, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12802, 拡散エフェクト]
Type     = Helper
Trigger1 = (time%10=0)
Name     = "Effect"
Stateno  = 12810
ID       = 12810
Pos      = 0, 0
PosType  = P1
OwnPal   = 1
ignorehitpause = 1

;-------------------------------------------------[相殺設定]

[State 12802, 変数] ;相殺強度
type     = null;Varadd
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
Trigger1 = var(0) < 10
Attr     = SCA,AP,AA,AP,AT
Stateno  = 12803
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
Trigger1       = MoveContact = 1
var(4)         = 1
Persistent     = 5
IgnoreHitPause = 1

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarSet
Trigger1 = MoveContact = 1
var(5)   = 5

[State a, 変数] ;セイフティ [連続ヒット間隔]
Type     = VarAdd
Trigger1 = var(5) > 0
var(5)   = -1

[State a, フラグリセット]
Type     = MoveHitReset
Trigger1 = var(4) < 5
trigger1 = var(5) = 0

;-------------------------------------------------[ヒット定義]

[State 12802, ガード認識]
Type     = AttackDist
Trigger1 = 1
Value    = 110

[State 12802, HitDef]
type                = HitDef
trigger1            = (var(4) < 10) && (var(5)<=0)
trigger1            = MoveType = A
attr                = S, SP
hitflag             = MAF
guardflag           = MA
damage              = Floor(50*root,Fvar(5)), 10
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 5, 4
sparkno             = -1
sparkxy             = -10, -20
guard.sparkno       = -1
hitsound            = -1
guardsound          = -1
ground.slidetime    = 1;34
ground.hittime      = 34
guard.slidetime     = 27
guard.hittime       = 27
air.hittime         = 1;34
ground.velocity     = -12.25*Ifelse(var(4)>5,1,0.5), -6.25*Ifelse(var(4)>5,1,0.5)
guard.velocity      = -12
air.velocity        = -12.25*Ifelse(var(4)>5,1,0.5), -6.25*Ifelse(var(4)>5,1,0.5)
airguard.velocity   = -6, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*root,FVar(0)*(1+(0.5*root,var(7)))) + (6000*(root,var(10)>=95))
getpower            = 0, 0
givepower           = 0, 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;=======================================[ヒット、ガードサウンド]

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
value          = s0, 10
channel        = 7
Persistent     = 5
IgnoreHitPause = 1

[State a];ヒットサウンド
Type           = PlaySnd
Trigger1       = MoveGuarded = 1
Trigger1       = P2Movetype = H
value          = s1, 0
channel        = 7
Persistent     = 5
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
Persistent = 5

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
Persistent = 5

;-------------------------------------------------[補正]

[State 12200, 変数]  ;Rate補正
Type           = ParentVarSet
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 5
IgnoreHitPause = 1
fvar(0)        = Root,FVar(0) * 0.95

[State 12200, 変数]  ;Rift Hit 補正
Type           = ParentVarSet
Trigger1       = MoveHit
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 12200, 変数]  ;Rimit
Type           = ParentVarAdd
Trigger1       = Movehit = 1
Trigger1       = P2Movetype = H
Persistent     = 5
IgnoreHitPause = 1
var(10)        = 4

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = ParentVarAdd
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(20) > 0
fvar(20)       = -33
persistent     = 5
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = ParentVarSet
trigger1       = (MoveGuarded=1) && (P2Movetype = H)
trigger1       = Root,FVar(21) < 60
fvar(21)       = 60
persistent     = 5
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Movetype = H)
trigger1       = Root,fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[相手制御]

[State a, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit = 1
Value      = 8050
;Persistent = 0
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

[State 12802, ステート変更]  ;終了(時間経過)
Type     = ChangeState
;Trigger1 = Time = 200
trigger1 = var(0) > 10
value	 = 12805

[State 10861, ヘルパー消滅]  ;終了(相手に接触)
Type     = ChangeState; DestroySelf
Trigger1 = FrontEdgeBodyDist <= -50
;Trigger2 = Root,Movetype = H
trigger2 = var(4) >= 10
value	 = 12805


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈地転弾 / 相殺
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12803]
type     = A
movetype = A
physics  = N
ctrl     = 0

[state 12803]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12803, 描画優先順位]
Type     = SprPriority
Trigger1 = 1
Value    = 6

[State 12803, 変数] ;角度用
type     = null;Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12803, 設定反映]
type     = null;AngleDraw
trigger1 = 1
scale    = 0.95+0.05*sin(time*Pi/180), 0.95+0.05*sin(time*Pi/180)
value    = var(1)
ignorehitpause = 0

;-------------------------------------------------[透過処理]

[state 12803, 透過]
type     = Trans
trigger1 = 1
trans    = Add

;-------------------------------------------------[相殺設定]

[State 12803, 変数] ;相殺強度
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
Trigger1 = Var(0) < 11
Attr     = SCA,AP,AA,AP,AT
Stateno  = 12803
time     = 9999
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 12803, ステート変更]
type     = ChangeState
trigger1 = Time = 0
value    = 12802
persistent = 1
ignorehitpause = 1

[State 12803, ステート変更]  ;終了(相殺限界)
Type     = ChangeState
trigger1 = var(0) > 10
value	 = 12805

[State 12803, ヘルパー消滅]  ;終了(相手に接触)
Type     = ChangeState
Trigger1 = FrontEdgeBodyDist <= -50
trigger2 = var(4) >= 10
value	 = 12805



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈地転弾 / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12805]
MoveType = A
Physics  = N
SprPriority = 5

[state 12805]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 12805, 変数] ;角度用
type     = Varrandom
trigger1 = 1
v        = 1
range    = 0, 360

[State 12805, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.95-(time*0.25), 0.95-(time*0.25)
value    = var(1)
ignorehitpause = 0

;-------------------------------------------------[演出]

[State 12805, 変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 12805, 変数]
type     = VarAdd
trigger1 = Time
var(2)   = 16

[state 12805, 透過]
type     = trans
trigger1 = 1
trans    = addalpha
Alpha    = 256, 256

[State 12805, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[State 12805, ヘルパー消滅]
Type     = DestroySelf
trigger1 = Time >=15
Trigger2 = var(2) > 255


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈地転弾 / 暗転時エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 12806]
MoveType    = I
Physics     = N
Anim        = 12802
SprPriority = 2

[State 12806, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------------------------[透過]

[state 12806, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12806, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(10),256-Var(10),256-Var(10)
add      = -(var(10)),-(var(10)),-(var(10))
color    = 256

[state 12806, 変数]
type      = VarAdd
trigger1  = time > 10
var(10)   = 8

[State 12806, 変数]  ;初期サイズ用
Type     = VarSet
Trigger1 = !time
fvar(0)  = 2.4

[State 12806, 変数]  ;サイズ用
Type     = VarAdd
Trigger1 = time > 10
fvar(0)  = -0.02

[State 12806, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = FVar(0), FVar(0)

;-------------------------------------------------[終了]

[State 12806, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time = 40
trigger2 = fvar(0) <= 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈地転弾 / ホールド時エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 12807]
MoveType    = I
Physics     = N
Anim        = 12804
SprPriority = 2

[State 12807, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------------------------[透過]

[state 12807, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12807, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(10),256-Var(10),256-Var(10)
add      = -(var(10)),-(var(10)),-(var(10))
color    = 256

[state 12807, 変数]
type      = VarAdd
trigger1  = time > 0
var(10)   = 6

[state 12807, 変数]
type      = Varset
trigger1  = !time
var(11)   = random%360

[State 12807, 変数]  ;初期サイズ用
Type     = VarSet
Trigger1 = !time
fvar(0)  = 2.5

[State 12807, 変数]  ;サイズ用
Type     = VarAdd
Trigger1 = 1
fvar(0)  = -0.06

[State 12807, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = FVar(0), FVar(0)/2
value    = var(11)-time*2

;-------------------------------------------------[終了]

[State 12807, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time = 40
trigger2 = fvar(0) <= 0
trigger3 = (NumHelper(12800)>0) && (Helper(12800),StateNo!=12801)



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 星脈弾 / 拡散エフェクト (のようなもの)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 12810]
MoveType    = I
Physics     = N
Anim        = 12803
SprPriority = 2

[State 12810, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 12810, 位置]
type     = null;PosAdd
trigger1 = !Time
X        = 15

;--------------------------------------------------[透過]

[state 12810, 透過]
type     = Trans
trigger1 = 1
trans    = Add

[State 12810, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(10),256-Var(10),256-Var(10)
add      = -(var(10)),-(var(10)),-(var(10))
color    = 256

[state 12810, 変数]
type      = VarAdd
trigger1  = 1
var(10)   = 12

;---------------------------------------------------[サイズ]

[State 12810, 変数]  ;Xサイズ用
Type     = VarAdd
Trigger1 = 1
fvar(0)  = 0.15

[State 12810, 乱数] ;Yサイズ用
Type     = VarRandom
Trigger1 = !Time
V        = 2
Range    = 400, 900

[State 12810, 変数] ;Yサイズ用
Type     = VarSet
Trigger1 = !Time
fvar(1)  = Var(2)*0.001

[State 12810, 乱数] ;Yサイズ用
Type     = VarAdd
Trigger1 = 1
FV       = 1
Value    = 0.015

[State 12810, 角度]
Type     = AngleSet
Trigger1 = !Time
Value    = 0+Random%359

[State 12810, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = FVar(0)+(Time*0.04), FVar(1)

;-------------------------------------------------[終了]

[State 12810, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Var(10) >= 255 






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 熾撃「大鵬墜撃拳」 / 一段目
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2900]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2900
SprPriority = 2

;-------------------------------------------------[キャンセル補正]

[State 2900, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-----------------------------------------------------[ゲージ管理]

[State 2900, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 15
Persistent     = 0
IgnoreHitPause = 1
Value          = -5000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 15
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 15
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 2900, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 15
value    = s5,0

[State 2900, 暗転処理]
type     = SuperPause
trigger1 = time = 15
anim     = -1
sound    = -1
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 2900, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 15
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2900, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 15
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;=====================================================================[ここから攻撃]


[State 2900, スーパーアーマー]
Type     = Helper
Trigger1 = NumHelper(2920) = 0
Trigger1 = AnimElemTime(8) < 0
PosType  = P1
Pos      = 0, 0
ID       = 2920
StateNo  = 2920
Name     = "Super-Armer"
Persistent    = 0
PauseMoveTime = 0;999999
SuperMoveTime = 0;999999

[State 2900, 無敵処理]
type     = NotHitBy
trigger1 = AnimelemTime(8) < 0
value    = SCA
time     = 1
ignorehitpause = 1

;-------------------------------------------------[演出]

[State 2900, 効果音]
type     = playsnd
trigger1 = Animelem = 7
value    = s210, 6
channel  = 0

[State 2900, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 7
name        = "Taihou-gekitui-ken"
ID          = 12900
postype     = P1
pos         = 57, -50
Stateno     = 12900
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2900, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 7
name        = "Taihou-gekitui-ken"
ID          = 12910
postype     = P1
pos         = 57, -50
Stateno     = 12910
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2900, 画面振動]
type     = EnvShake
trigger1 = Animelem = 7
time     = 35
freq     = 60
ampl     = -5


;-------------------------------------------------[ヒット定義]

[State 2900, HitDef]
type                = HitDef
Trigger1            = Animelem = 7
attr                = S, HA
hitflag             = MAF
guardflag           = H
damage              = Floor(80*Fvar(5)), 20
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0
ground.slidetime    = 34
ground.hittime      = 34
guard.slidetime     = 31
guard.hittime       = 31
air.hittime         = 34
ground.velocity     = -0, -1.25
guard.velocity      = -6
air.velocity        = -0, -1.25
airguard.velocity   = -6, -3
;fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(0)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 0, 0
Kill                = 0
Guard.Kill          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0

[State 2900, 相手ステート奪取]  ;専用やられ
Type       = TargetState
TriggerAll = NumTarget > 0
TriggerAll = Target,IsHelper=0
Trigger1   = MoveHit
Value      = 2910
Persistent = 0
IgnoreHitPause = 1

[State 2900]
type     = TargetBind
TriggerAll = NumTarget > 0
trigger1 = target,Pos X > 60
Trigger1 = MoveHit = 1
Pos      = 50, 0
IgnoreHitPause = 1

;==============================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -45) - Random%10
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = P2Statetype != C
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

[State 2900, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98


;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded) && (P2Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -1100
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded) && (P2Statetype = C)
trigger1       = FVar(21) <90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       = (MoveGuarded) && (P2Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 2900, ステート移行];追撃
Type     = ChangeState
Trigger1 = MoveHit = 1
Value    = 2901
ctrl     = 0

[State 2900, ステート移行];終了
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 熾撃「大鵬墜撃拳」 / 二段目
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2901]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2901
SprPriority = 2

[State 2901]
type     = VelSet
trigger1 = Animelem = 8
X        = 5

;-------------------------------------------------[演出]

[State 2901, 効果音]
type     = playsnd
trigger1 = Animelem = 9
value    = s210, 6
channel  = 0

[State 2901, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 9
name        = "Taihou-ken"
ID          = 12901
postype     = P1
pos         = 40, -70
Stateno     = 12900
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2901, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 9
name        = "Taihou-ken"
ID          = 12911
postype     = P1
pos         = 40, -70
Stateno     = 12910
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2902, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 9
name        = "Taihou-ken"
ID          = 12905
postype     = P1
pos         = 60+20, -105-35
Stateno     = 12901
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2901, 画面振動]
type     = EnvShake
trigger1 = Animelem = 9
time     = 25
freq     = 60
ampl     = -5

;-------------------------------------------------[ヒット定義]

[State 2901, HitDef]
type                = HitDef
Trigger1            = Animelem = 9
attr                = S, HA
hitflag             = MAF
guardflag           = 
damage              = Floor(80*Fvar(5)), 20
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0
ground.slidetime    = 34
ground.hittime      = 34
guard.slidetime     = 31
guard.hittime       = 31
air.hittime         = 34
ground.velocity     = -0.5, -11.25
guard.velocity      = -6
air.velocity        = -0.5, -11.25
airguard.velocity   = -6, -3
Yaccel              = 0.32
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(0)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 0, 0
Kill                = 0
Guard.Kill          = 0
Ground.CornerPush.VelOff   = 0
Air.CornerPush.VelOff      = 0
Down.CornerPush.VelOff     = 0
Guard.CornerPush.VelOff    = 0


;==============================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -45) - Random%10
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

[State 2901, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98

;-------------------------------------------------[終了]

[State 2901, ステート移行];追撃
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 2902
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 熾撃「大鵬墜撃拳」 / 三段目
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 2902]
Type     = S
MoveType = A
Physics  = S
Ctrl     = 0
Anim     = 2902
SprPriority = 2

[State 2902, カメラ固定]
Type       = ScreenBound
Trigger1   = 1
Value      = 1
MoveCamera = 1, 0

;-------------------------------------------------[演出]

[State 2902, 効果音]
type     = playsnd
trigger1 = Animelem = 7
value    = s210, 7
channel  = 0

[State 2902, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 7
name        = "Taihou-ken"
ID          = 12902
postype     = P1
pos         = 45, -80
Stateno     = 12900
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2902, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 7
name        = "Taihou-ken"
ID          = 12912
postype     = P1
pos         = 45, -80
Stateno     = 12910
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

[State 2902, 弾幕] ;エフェクト
type        = Helper
trigger1    = Animelem = 7
name        = "Taihou-ken"
ID          = 12906
postype     = P1
pos         = 60+30, -105-45
Stateno     = 12901
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 2902, HitDef]
type                = HitDef
Trigger1            = Animelem = 7
attr                = S, HA
hitflag             = MAF
guardflag           = 
damage              = Floor(400*Fvar(5)), 100
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0
ground.slidetime    = 34
ground.hittime      = 34
guard.slidetime     = 31
guard.hittime       = 31
air.hittime         = 34
ground.velocity     = -1.5, -30
guard.velocity      = -6
air.velocity        = -1.5, -30
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(0)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 0, 0
Guard.Kill          = 0
Ground.CornerPush.VelOff   = -6
Air.CornerPush.VelOff      = -6
Down.CornerPush.VelOff     = -6
Guard.CornerPush.VelOff    = -6
fall.Xvelocity      = -1     ;バウンドの横ベクトル
fall.Yvelocity      = -10    ;バウンドの縦ベクトル

;==============================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit = 1
Trigger1 = P2Movetype = H
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 0,IfElse(EnemyNear,StateType = A, -40, -45) - Random%10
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

[State 2902, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.5

[State 2902, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 50

[State 2902, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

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

[State 2902, ステート移行]
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 0
ctrl     = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手制御ステート / 「大鵬墜撃拳」 / 専用やられ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 2910]
Type     = U
Movetype = H
Physics  = N
Velset   = 0, 0
Ctrl     = 0

[State 2910, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 2910, ステート変更] ;地上
type     = ChangeState
trigger1 = Time = 1
trigger1 = StateType != A
value    = 2911
ctrl     = 0

[State 2910, ステート変更] ;空中
type     = ChangeState
trigger1 = Time = 1
trigger1 = StateType =  A
value    = 2912
ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手制御ステート / 「大鵬墜撃拳」 / 専用やられ・地上 
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 2911]
Type     = S
Movetype = H
Physics  = S
Velset   = 0, 0
Ctrl     = 0

[State 2911]
type     = ChangeAnim2
trigger1 = !time
value    = 2911

[State 2911]
type     = SelfState
trigger1 = time >= 100
value    = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手制御ステート / 「大鵬墜撃拳」 / 専用やられ・地上 
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 2912]
Type     = A
Movetype = H
Physics  = N
Velset   = 0, 0
Ctrl     = 0

[State 2912]
type     = ChangeAnim
trigger1 = !time
value    = 2912

[State 2912]
type     = SelfState
trigger1 = time >= 100
value    = 5030


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 「大鵬墜撃拳」 / スーパーアーマー処理
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 2920]
Type     = S
Movetype = I
Physics  = S
Velset   = 0, 0
Ctrl     = 0

;-------------------------------------------------[ヘルパー制御]

[State 2920, 特殊効果]
type     = AssertSpecial
trigger1 = 1
flag     = Invisible
Flag2    = NoShadow

[State 2920, 座標]
type     = null;BindtoRoot
trigger1 = 1
pos      = 0,0
ignorehitpause = 1

[State 2920, アニメ変更]
type     = Changeanim
trigger1 = Anim != root,Anim
value    = root,Anim
ignorehitpause = 1

;-------------------------------------------------[アーマー処理]

[State 2920, アーマー処理]
type     = HitOverRide
trigger1 = 1
attr     = SCA, AA, AT, AP
stateno  = 2920
ignorehitpause = 1

[State 2920, ダメージ処理]
type     = VarSet
trigger1 = var(0) > 0
var(0)   = 0
ignorehitpause = 1

[State 2920, ダメージ処理]
type     = Varset
trigger1 = 1
var(0)   = GetHitvar(damage)
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 2920, ヘルパー消滅]
type     = DestroySelf
trigger1 = (root,Anim = 2900) && (root,Animelem = 8)
trigger2 = root,StateNo != 2900









;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 大鵬墜撃拳 / エフェクト(虹)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12900]
Physics     = N
Anim        = 12300
SprPriority = 5

[State 12900]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 12900, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 12900, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,20]
fvar(1)   = 0.2

[State 12900, 透過用変数]
type     = VarAdd
trigger1 = time >= 20
fvar(1)   = 0.04

[State 12900, サイズ変更]
Type     = AngleDraw
Trigger1 = IsHelper(12900)
Scale    = 1+fvar(1)/4 , 2+fvar(1)/2

[State 12900, サイズ変更]
Type     = AngleDraw
Trigger1 = IsHelper(12901)
Scale    = 1+fvar(1)/4 , 2+fvar(1)/2
Value    = 60

[State 12900, サイズ変更]
Type     = AngleDraw
Trigger1 = IsHelper(12902)
Scale    = 1+fvar(1)/4 , 2+fvar(1)/2
Value    = 48

;-------------------------------------------------[透過設定]

[State 12900, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 12900, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 12900, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 6

;-------------------------------------------------[終了]

[State 12900, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 45
trigger2 = var(2) > 256


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 大鵬墜撃拳 / エフェクト(中心)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12910]
Physics     = N
Anim        = 12310
SprPriority = 5

[State 12910]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 12910, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 12910, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,25]
fvar(1)   = 0.05

[State 12910, サイズ用変数]
type     = VarAdd
trigger1 = time >= 25
fvar(1)   = 0.01

[State 12910, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.5+fvar(1),0.5+fvar(1)  ;0.125+fvar(1) , 0.125+fvar(1)
Value    = 130

;-------------------------------------------------[透過設定]

[State 12910, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 12910, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 12910, 透過用変数]
type     = VarAdd
trigger1 = 1
var(2)   = 6

;-------------------------------------------------[終了]

[State 12910, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 44
trigger2 = var(2) > 256



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 大鵬墜撃拳 / エフェクト(輪)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 12901]
Physics     = N
Anim        = 12900
SprPriority = 5

[State 12901]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[サイズ設定]

[State 12901, サイズ用変数]
type     = Varset
trigger1 = !Time
fvar(1)   = 0

[State 12901, サイズ用変数]
type     = VarAdd
trigger1 = time = [1,20]
fvar(1)  = 0.25

[State 12901, 透過用変数]
type     = VarAdd
trigger1 = time = [20,40]
fvar(1)  = 0.05

[State 12901, サイズ変更]
Type     = AngleDraw
Trigger1 = IsHelper(12905)
Scale    = 0.75+fvar(1)/2 , 2.5+fvar(1)
Value    = 60

[State 12901, サイズ変更]
Type     = AngleDraw
Trigger1 = IsHelper(12906)
Scale    = 0.75+fvar(1)/2 , 2.5+fvar(1)
Value    = 48

;-------------------------------------------------[透過設定]
[State 12901, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 12901, 透過用変数]
type     = Varset
trigger1 = !Time
var(2)   = 0

[State 12901, 透過用変数]
type     = VarAdd
trigger1 = time > 8
var(2)   = 16

[State 12901, ヘルパー消滅]
type     = DestroySelf
trigger1 = Time >= 40
trigger2 = var(2) > 256




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 華符「彩光蓮華掌」/ 暗転開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 3000]
type     = S
movetype = I
physics  = S
ctrl     = 0
Anim     = 3000
sprpriority = 2

;-------------------------------------------------[キャンセル補正]

[State 3000, 変数]  ;Chain spell補正
Type           = VarSet
Trigger1       = !time
Trigger1       = PrevStateNo = [200,1900]
Persistent     = 0
IgnoreHitPause = 1
fvar(4)        = 0.925

;-----------------------------------------------------[ゲージ管理]

[State 3000, ゲージ減少]
Type           = PowerAdd
Trigger1       = time = 9
Persistent     = 0
IgnoreHitPause = 1
Value          = -5000

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 9
fvar(12)       = 40

[State a, 霊力回復停止]
Type           = VarAdd
Trigger1       = Time = 9
fvar(21)       = 40

;-----------------------------------------------------[演出]

[State 3000, 効果音]; 暗転音
type     = playsnd
trigger1 = time = 9
value    = s5,0

[state 3000, nothitby]
type     = nothitby
trigger1 = Time >= 9
value    = SCA
time     = 1
ignorehitpause = 1

[State 3000, 暗転処理]
type     = SuperPause
trigger1 = time = 9
anim     = -1
sound    = -1
time     = 40
movetime = 40
P2DefMul = 1

;-----------------------------------------------------[エフェクト]

[State 3000, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = time = 9
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = 7800
StateNo  = 7800
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 3000, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = time = 9
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;-------------------------------------------------[終了]

[State 3000, ステート移行]
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 3001


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 華符「彩光蓮華掌」/ ダッシュ中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 3001]
Type     = S
MoveType = A
Physics  = N
Ctrl     = 0
anim     = 3001
SprPriority = 2

[State 3001, 接触判定]
Type     = PlayerPush
Trigger1 = 1
Value    = 0

;-------------------------------------------------[演出]

[State 3001, 速度]
type     = VelSet
trigger1 = !time
X        = 10

[State 3001, 効果音]
type     = null;playsnd
trigger1 = !time
value    = s210, 0
channel  = 0

[State 3001, エフェクト表示]
type     = Explod
trigger1 = Time = 1
anim     = 4115
ID       = 4115
pos      = 0, 0
postype  = P1
sprpriority = 6
ownpal   = 1
supermovetime = 999999
pausemovetime = 999999

;-------------------------------------------------[ステート移行]

[State 3001, ステート変更] ;相手に接近
type     = ChangeState
trigger1 = (Pos X - EnemyNear,Pos X) = [-65, 65]
value    = 3002

[State 3001, ステート変更] ;失敗
type     = ChangeState
trigger1 = Time >= 60
value    = 3002


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 華符「彩光蓮華掌」/ 攻撃
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 3002]
Type     = S
MoveType = A
Physics  = N
Ctrl     = 0
anim     = 3002
SprPriority = 2

[State 3002, 接触判定]
Type     = null;PlayerPush
Trigger1 = 1
Value    = 0

[State 3002, 減速]
type     = VelMul
trigger1 = Animelemtime(5) > 0
X        = 0.83

;-------------------------------------------------[ヒット定義]

[State 3002, HitDef]
type                = HitDef
Trigger1            = Animelem = 4
attr                = S, HA
hitflag             = MAFD
guardflag           = M
damage              = Floor(10*Fvar(5)), 0
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 3
guardsound          = s1, 0
ground.slidetime    = 34
ground.hittime      = 34
guard.slidetime     = 31
guard.hittime       = 31
air.hittime         = 34
ground.velocity     = -1
guard.velocity      = -2
air.velocity        = -1, -1
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recover        = 0
fall.recovertime    = Ceil(6000*FVar(0)*(1+(0.5*var(7))))
getpower            = 0, 0
givepower           = 0, 0
Kill                = 0
Guard.Kill          = 0
Ground.CornerPush.VelOff   = -4
Air.CornerPush.VelOff      = -4
Down.CornerPush.VelOff     = -4
Guard.CornerPush.VelOff    = -4


;==============================[ヒット、ガードエフェクト]

[State a]
Type     = Helper
Trigger1 = MoveHit
Trigger1 = P2Movetype = H
Name     = "Guard"
Stateno  = 7010
ID       = 7100
Pos      = 0,IfElse(EnemyNear,StateType = A, -50, -55)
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

[State 3002, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit = 1
Trigger1       = P2Movetype = H
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.99


;-------------------------------------------------[補正]

[State a, 相手ステート奪]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveHit=1)
value          = 3020
persistent     = 0
ignorehitpause = 1

[State a, 追撃ステート変更]
type           = ChangeState
TriggerAll     = NumTarget > 0
trigger1       = MoveHit = 1
value          = 3003

;-------------------------------------------------[終了]

[State 3002, ステート移行]
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 0
ctrl     = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 華符「彩光蓮華掌」/ 追撃演出
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 3003]
Type     = S
MoveType = A
Physics  = N
Ctrl     = 0
anim     = 3003
SprPriority = 2

[State 3003, 減速]
type     = VelMul
trigger1 = Vel X > 0
X        = 0.8

[State 3003, 無敵]
type     = Nothitby
trigger1 = 1
value    = SCA,AT,AP,AA

;--------------------------------------------------[特殊演出]

[State 3003, 特殊演出]
type     = AssertSpecial
trigger1 = 1
flag     = NoFG
flag2    = NoMusic

[State 3003, パレット変更] ;自分は黒く
type     = PalFX
trigger1 = 1
time     = 1
color    = 0

[State 3003, 背景パレット]
type     = BGPalFX
trigger1 = 1
time     = 1
color    = 0

;--------------------------------------------------[演出]

[State 3003, 効果音]
type     = PlaySnd
trigger1 = time = 75    ;華符！
trigger2 = time = 135   ;彩光！
trigger3 = time = 195   ;蓮華掌！
value    = s200, 19
volume   = 255

[State -1, エフェクト]
Type        = Explod
Trigger1    = Time = 75
Anim        = 13050
ID          = 13050
PosType     = left
Pos         = 268, 80
facing      = 1
OwnPal      = 1
Ontop       = 1
Vel         = 0,0
Scale       = 0.5, 0.5
SprPriority = 1
IgnoreHitPause = 1

[State -1, エフェクト]
Type        = Explod
Trigger1    = Time = 135
Anim        = 13051
ID          = 13050
PosType     = left
Pos         = 80, 50
facing      = 1
OwnPal      = 1
Ontop       = 1
Vel         = 0,0
Scale       = 0.4, 0.4
SprPriority = 1
IgnoreHitPause = 1

[State -1, エフェクト]
Type        = Explod
Trigger1    = Time = 195
Anim        = 13052
ID          = 13050
PosType     = left
Pos         = 30, 150
facing      = 1
OwnPal      = 1
Ontop       = 1
Vel         = 0,0
Scale       = 0.4, 0.4
SprPriority = 1
IgnoreHitPause = 1

[State 3003, エフェクト] ;画面白幕
type     = Explod
trigger1 = Time = 220
anim     = 9998
ID       = 9998
pos      = 0, 0
postype  = Left
bindtime = -1
ontop    = 1
ownpal   = 1
Scale     = 100, 100
supermovetime = 999999
pausemovetime = 999999
sprpriority = 8

[State 3003, エフェクト消去]
type     = RemoveEXplod
triggerAll = NumExplod(13050)>0
trigger1 = Time = 270+20
Id       = 13050

[State 3003, 効果音]
type     = PlaySnd
trigger1 = time = 190
value    = s210, 14
channel  = 1

[State 3003, 効果音]
type     = PlaySnd
trigger1 = time = 245+30
value    = s210, 15
volume   = 255
channel  = 1

[State 3003, 相手ステート]
Type     = TargetState
Trigger1 = time = 270
value    = 3025

;--------------------------------------------------[相手制御]

[State 3003, 相手ライフ増減]
Type     = TargetLifeAdd
Trigger1 = time = 270
value    = floor(-450*fvar(5))
absolute = 1			;防御力を反映する
kill     = 1


;--------------------------------------------------[終了]

[State 3003, ステート移行]
Type     = ChangeState
Trigger1 = time = 290
Value    = 3004
ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 華符「彩光蓮華掌」/ 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 3004]
Type     = S
MoveType = I
Physics  = S
Ctrl     = 0
anim     = 3004
SprPriority = 2


[State 3004, ステート移行]
Type     = ChangeState
Trigger1 = Animtime = 0
Value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手制御ステート /「彩光蓮華掌」/ 専用やられ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 3020]
Type     = U
Movetype = H
Physics  = N
Velset   = 0, 0
Ctrl     = 0

[State 3020, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 3020, ステート変更] ;地上
type     = ChangeState
trigger1 = Time = 1
trigger1 = StateType != A
value    = 3021
ctrl     = 0

[State 3020, ステート変更] ;空中
type     = ChangeState
trigger1 = Time = 1
trigger1 = StateType =  A
value    = 3022
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手制御ステート /「彩光蓮華掌」/ 専用やられ・地上
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 3021]
Type     = S
Movetype = H
Physics  = S
Velset   = 0, 0
Ctrl     = 0

[State 3021, 相手アニメ]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 3021

;-------------------------------------[演出]

[State 3021, パレット変更]
type     = PalFX
trigger1 = 1
time     = 1
color    = 0

[State 3021, 無敵]
type     = Nothitby
trigger1 = 1
value    = SCA,AT,AP,AA

;-------------------------------------[ステート変更]

[State 3021, ステート返却]
type     = SelfState
trigger1 = Time = 400
value    = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手制御ステート /「彩光蓮華掌」/ 専用やられ・空中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 3022]
Type     = A
Movetype = H
Physics  = N
Velset   = 0, 0
Ctrl     = 0

[State 3022, 相手アニメ]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 3022

;-------------------------------------[演出]

[State 3022, パレット変更]
type     = PalFX
trigger1 = 1
time     = 1
color    = 0

[State 3022, 無敵]
type     = Nothitby
trigger1 = 1
value    = SCA,AT,AP,AA

;-------------------------------------[ステート変更]

[State 3022, ステート返却]
type     = SelfState
trigger1 = Time = 400
value    = 5030


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手制御ステート /「彩光蓮華掌」/ 解放
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 3025]
Type    = A
MoveType= H
PhySics = N
Sprpriority = 2

[State 3025, NotHitBy]
type     = nothitBy
trigger1 = 1
value    = SCA,AA,AP,AT


[State 3025, AssertSpecial]
type     = AssertSpecial
trigger1 = time < 20
flag     = Invisible

[State 3025, 相手速度]
type     = Velset
trigger1 = time = 20
y        = -10

[State 3025, SC-Bound] ;カメラ制御
type     = ScreenBound
trigger1 = 1
value    = 1
movecamera = 1;, 1			;X軸追わない, Y軸追わない

[state 3025];押し戻し判定
type     = playerpush
trigger1 = 1
value    = 0

[State 3025] ;相手のアニメ指定
Type     = ChangeAnim
Trigger1 = !Time
value    = 5050

;------------------------------[臨時解放]

[State 3025] ;これは重力これは毎フレーム事に0.4の力が加わります
Type     = VelAdd
Trigger1 = Time > 20
y        = .44

[State 3025] 
Type       = SelfState
TriggerAll = Vel Y > 0
Trigger1   = Pos Y>=0
value      = 5100