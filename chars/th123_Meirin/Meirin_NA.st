;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; 通常攻撃 管理ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / 遠距離Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 210]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 210
sprpriority = 2

;-------------------------------------------------[演出]

[State 210, 速度]
type     = Velset
trigger1 = AnimElem = 1
X        = 6.5

[State 210, 速度]
type     = Velmul
trigger1 = AnimElemtime(4) >= 0
X        = 0.83

[State 210, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = s2, 2

;-------------------------------------------------[ヒット定義]
[State 210, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = S, NA
hitflag             = MAF
guardflag           = H
damage              = Floor(60*Fvar(5)*(1+(0.3*var(7)))),0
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
ground.velocity     = -5
guard.velocity      = -5
air.velocity        = -3, -5
airguard.velocity   = -3, -5
air.fall            = 1
fall.recovertime    = Ceil(15*FVar(1)*(1+(0.5*var(7))))
getpower            = 80, 40
givepower           = Floor(60*Fvar(5)), 0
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
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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

[State 210, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.90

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

[State 210, エフェクト]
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

;-------------------------------------------------[終了]

[State 210, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / Ａ１
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 200]
type     = S
movetype = A
physics  = N
ctrl     = 0
anim     = 200
sprpriority = 2

;-------------------------------------------------[演出]

[State 200, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s2, 0

[State 200, 速度]
type     = Velmul
trigger1 = Vel X > 0
X        = Ifelse((PrevstateNo=[101,102]),0.92,0.83)

;-------------------------------------------------[ヒット定義]
[State 200, HitDef]
type                = HitDef
trigger1            = AnimElem = 3
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(20*Fvar(5)),0
animtype            = Light
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 0
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 0)
ground.slidetime    = 10 + (7*var(7))
ground.hittime      = 10 + (7*var(7))
guard.slidetime     = 9
guard.hittime       = 9
air.hittime         = 10 + (7*var(7))
ground.velocity     = -3
guard.velocity      = -3
air.velocity        = -3, -5
airguard.velocity   = -3, -5
air.fall            = 1
fall.recovertime    = Ceil(15*FVar(1)*(1+(0.5*var(7))))
getpower            = 80, 40
givepower           = Floor(20*Fvar(5)), 0
Ground.CornerPush.VelOff   = -4
Air.CornerPush.VelOff      = -4
Down.CornerPush.VelOff     = -4
Guard.CornerPush.VelOff    = -4


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7000
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 0, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[カウンターヒット]

[State 200, エフェクト]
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

;-------------------------------------------------[補正]

[State 200, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98

;-------------------------------------------------[終了]

[State 200, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / Ａ２
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 201]
type     = S
movetype = A
physics  = S
ctrl     = 0
anim     = 201
sprpriority = 2

;-------------------------------------------------[演出]

[State 201, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s2, 0

;-------------------------------------------------[ヒット定義]
[State 201, HitDef]
type                = HitDef
trigger1            = AnimElem = 3
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(20*Fvar(5)),0
animtype            = Light
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 0
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 0)
ground.slidetime    = 10
ground.hittime      = 10
guard.slidetime     = 9
guard.hittime       = 9
air.hittime         = 10 + (7*var(7))
ground.velocity     = -3
guard.velocity      = -4
air.velocity        = -3, -5
airguard.velocity   = -3, -5
air.fall            = 1
fall.recovertime    = Ceil(15*FVar(1))
getpower            = 80, 40
givepower           = Floor(20*Fvar(5)), 0
Ground.CornerPush.VelOff   = -4
Air.CornerPush.VelOff      = -4
Down.CornerPush.VelOff     = -4
Guard.CornerPush.VelOff    = -4


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7000
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 0, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 201, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98

;-------------------------------------------------[終了]

[State 201, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / Ａ３
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 202]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 202
sprpriority = 2

;-------------------------------------------------[演出]

[State 202, 速度]
type     = Velset
trigger1 = AnimElem = 3
X        = 6

[State 202, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = s2, 1

;-------------------------------------------------[ヒット定義]
[State 202, HitDef]
type                = HitDef
trigger1            = AnimElem = 3
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(45*Fvar(5)),0
animtype            = Midium
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 1
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 17 + (7*var(7))
ground.hittime      = 17 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 19, 15)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 19, 15)
air.hittime         = 17 + (7*var(7))
ground.velocity     = -3.2
guard.velocity      = -4.2
air.velocity        = -3.5, -5
airguard.velocity   = -3.5, -5
air.fall            = 1
fall.recovertime    = Ceil(25*FVar(1)*(1+(0.5*var(7))))
getpower            = 160, 120
givepower           = Floor(45*Fvar(5)), 0
Ground.CornerPush.VelOff   = -5
Air.CornerPush.VelOff      = -5
Down.CornerPush.VelOff     = -5
Guard.CornerPush.VelOff    = -5


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7005
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 00)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 202, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.92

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
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 202, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / Ａ４
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 203]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 203
sprpriority = 2

;-------------------------------------------------[演出]

[State 203, 速度]
type     = Velset
trigger1 = AnimElem = 1
X        = 6.5

[State 203, 速度]
type     = Velmul
trigger1 = AnimElemtime(4) >= 0
X        = 0.83

[State 203, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = s2, 2

;-------------------------------------------------[ヒット定義]
[State 203, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(65*Fvar(5)),0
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
ground.velocity     = -8.75
guard.velocity      = -8.75
air.velocity        = -8.75, -5
airguard.velocity   = -8.75, -5
air.fall            = 1
fall.recovertime    = Ceil(35*FVar(1)*(1+(0.5*var(7))))
getpower            = 240, 160
givepower           = Floor(65*Fvar(5)), 0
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
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 00)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 203, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.90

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

;-------------------------------------------------[終了]

[State 203, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / ６+Ａ４
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 204]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 204
sprpriority = 2

;-------------------------------------------------[演出]

[State 204, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = s2, 2

[State 204, 効果音]  ;地震
type     = PlaySnd
trigger1 = AnimElem = 5
value    = s200, 19

[State 2040, 画面振動]
type     = EnvShake
trigger1 = animelem = 5
time     = 5
freq     = 60
ampl     = -5

[state 204, エフェクト]  ;地震エフェクト
type        = Helper
trigger1    = Animelem = 5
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
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]
[State 204, HitDef]
type                = HitDef
trigger1            = AnimElem = 5
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(80*Fvar(5)),0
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
ground.velocity     = -12.3, -7.5
guard.velocity      = -12.3
air.velocity        = -12.3, -7.5
airguard.velocity   = -12.3, -7.5
fall                = 1
air.fall            = 1
P2Facing            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(80*Fvar(5)), 0
ID                  = 8040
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
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 00)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 204, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.90

[State 204, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 204, 変数]  ;Rimit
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
fvar(20)       = -440
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 60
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

;================================================[TargetState処理]

[State 204, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8050
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 204, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / ２要素+Ａ４
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 205]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 205
sprpriority = 2

;-------------------------------------------------[演出]

[State 205, 速度]
type     = Velset
trigger1 = AnimElem = 5
X        = 3

[State 205, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 5
value    = s2, 2

;-------------------------------------------------[ヒット定義]
[State 205, HitDef]
type                = HitDef
trigger1            = AnimElem = 6
attr                = S, NA
hitflag             = MAF
guardflag           = L
damage              = Floor(75*Fvar(5)),0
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
ground.velocity     = -2, -6
guard.velocity      = -2
air.velocity        = -2, -6
airguard.velocity   = -2, -6
yaccel              = 0.4
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(75*Fvar(5)), 0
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
Pos      = 50,IfElse(EnemyNear,StateType = A, -20, -10)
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

;-------------------------------------------------[カウンターヒット]

[State 205, エフェクト]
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

;-------------------------------------------------[補正]

[State 205, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.90

[State 205, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 205, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = FVar(20) > 0
fvar(20)       = -440
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = FVar(21) < 60
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = fvar(20)  <= 0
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

;-------------------------------------------------[終了]

[State 205, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / ４Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 206]
type     = S
movetype = A
physics  = N
ctrl     = 0
anim     = 200
sprpriority = 2

;-------------------------------------------------[演出]

[State 206, 速度]
type     = Velmul
trigger1 = Vel X > 0
X        = Ifelse((PrevstateNo=[101,102]),0.92,0.83)

[State 206, 減速]
type     = VelSet
trigger1 = !time && (PrevstateNo != [101,102])
X = 0
Y = 0

[State 206, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s2, 0

;-------------------------------------------------[ヒット定義]
[State 206, HitDef]
type                = HitDef
trigger1            = AnimElem = 3
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(20*Fvar(5)),0
animtype            = Light
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 0
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 0)
ground.slidetime    = 10
ground.hittime      = 10
guard.slidetime     = 9
guard.hittime       = 9
air.hittime         = 10
ground.velocity     = -3
guard.velocity      = -3
air.velocity        = -3, -5
airguard.velocity   = -3, -5
air.fall            = 1
fall.recovertime    = Ceil(15*FVar(1))
getpower            = 80, 40
givepower           = Floor(20*Fvar(5)), 0
Ground.CornerPush.VelOff   = -4
Air.CornerPush.VelOff      = -4
Down.CornerPush.VelOff     = -4
Guard.CornerPush.VelOff    = -4


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7000
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 0, 0)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[補正]

[State 206, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98

;-------------------------------------------------[終了]

[State 206, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / ６Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 220]
type     = S
movetype = A
physics  = N
ctrl     = 0
anim     = 220
sprpriority = 2

;-------------------------------------------------[演出]

[State 220, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 6
value    = s2, 2

[State 220, 速度]
type     = Velset
trigger1 = !time
X        = 2

[State 220, 速度]
type     = Velset
trigger1 = AnimElem = 6
X        = 8.6

[State 220, 速度]
type     = Velmul
trigger1 = AnimElemTime(6)>0
X        = 0.83

;-------------------------------------------------[ヒット定義]
[State 220, HitDef]
type                = HitDef
trigger1            = AnimElem = 6
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(80*Fvar(5)*(1+(0.33*var(7)))),0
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
ground.velocity     = -12.3+(var(7)*-6), -7.5+(var(7)*-2)
guard.velocity      = -12.3
air.velocity        = -12.3+(var(7)*-6), -7.5+(var(7)*-2)
airguard.velocity   = -12.3, -7.5
fall                = 1
air.fall            = 1
P2Facing            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(80*Fvar(5)), 0
ID                  = 8040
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
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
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
Stateno  = 7100 + ifelse(enemynear,statetype = C, 10, 00)
ID       = 7100
Pos      = 25,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P2
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

;-------------------------------------------------[カウンターヒット]

[State 220, エフェクト]
Type     = Helper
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

;-------------------------------------------------[補正]

[State 220, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 220, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 220, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;=================================================[TargetState処理]

[State 220, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8050 - (10*var(7))
Persistent = 0
IgnoreHitPause = 1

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

;-------------------------------------------------[終了]

[State 220, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 立ち / Ｈ６Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 225]
type     = S
movetype = A
physics  = N
ctrl     = 0
anim     = 225
sprpriority = 2

;-------------------------------------------------[ホールド処理]

[State 225, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 225, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = 0,-25
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[演出]

[State 225, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = s2, 2


[State 225, 速度]
type     = Velset
trigger1 = !time
X        = 0

[State 225, 速度]
type     = Velset
trigger1 = AnimElem = 2
X        = 8.6

[State 220, 速度]
type     = Velmul
trigger1 = AnimElemTime(2)>0
X        = 0.83

;-------------------------------------------------[ボーダークラッシュ処理]

[State 220, 変数] 
Type       = VarSet
Trigger1   = !time
var(9)     = 0
IgnoreHitPause = 1

[State 220, 変数] 
Type       = VarSet
TriggerAll = NumEnemy > 0
Trigger1   = !Var(9)
Trigger1   = MoveGuarded=1
Trigger1   = EnemyNear,StateType = C
var(9)     = 1
IgnoreHitPause = 1

[State 220, エフェクト]
Type           = Helper
TriggerAll     = NumTarget > 0
Trigger1       = NumHelper(8005) = 0
;Trigger1       = MoveGuarded
Trigger1       = Var(9) = 1
StateNo        = 8005
PosType        = P2
Pos            = 0, const(size.mid.pos.y)
Ownpal         = 1
ID             = 8005
Persistent     = 0
IgnoreHitPause = 1

[State 220, 相手ステート奪取]  ;地上ガードクラッシュ
Type       = TargetState
TriggerAll = NumTarget > 0
;Trigger1   = MoveGuarded
Trigger1   = Var(9) = 1
Value      = 8000
Persistent = 0
IgnoreHitPause = 1

[State 220, 変数]  ;接触後、変数無力化
type     = Varset
trigger1 = movecontact
var(9)   = 999
persistent     = 0
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 225, HitDef]
type                = HitDef
trigger1            = AnimElem = 2
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(100*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Hard
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, -1, 0)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 31, 27) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 31, 27) + (7*var(7))
air.hittime         = 34 + (7*var(7))
ground.velocity     = -15+(var(7)*-6), -7.5+(var(7)*-2)
guard.velocity      = -15
air.velocity        = -15+(var(7)*-6), -7.5+(var(7)*-2)
airguard.velocity   = -15, -7.5
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(100*Fvar(5)), 0
ID                  = 8040
P2Facing            = 1
Ground.CornerPush.VelOff   = -8
Air.CornerPush.VelOff      = -8
Down.CornerPush.VelOff     = -8
Guard.CornerPush.VelOff    = -8

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -70, -60)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = enemynear,statetype = S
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

[State 225, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 225, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 225, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[カウンターヒット]

[State 220, エフェクト]
Type     = Helper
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

[State 225, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8040
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 225, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 屈 / ２Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 400]
type     = C
movetype = A
physics  = N
ctrl     = 0
anim     = 400
sprpriority = 2

;-------------------------------------------------[演出]

[state a];デバッグ
type = varset
trigger1 = !time
var(35) = prevstateno

[State 400, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s2, 0

[State 400, 速度]
type     = Velmul
trigger1 = Vel X > 0
X        = 0.92

;-------------------------------------------------[ヒット定義]
[State 400, HitDef]
type                = HitDef
trigger1            = AnimElem = 3
attr                = C, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(20*Fvar(5)),0
animtype            = Light
ground.type         = Low
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 0
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 10
ground.hittime      = 10
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 9, 11)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 9, 11)
air.hittime         = 10
ground.velocity     = -3
guard.velocity      = -4
air.velocity        = -3, -5
airguard.velocity   = -3, -5
air.fall            = 1
fall.recovertime    = Ceil(15*FVar(1))
getpower            = 80, 40
givepower           = Floor(20*Fvar(5)), 0
Ground.CornerPush.VelOff   = -4
Air.CornerPush.VelOff      = -4
Down.CornerPush.VelOff     = -4
Guard.CornerPush.VelOff    = -4


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7000
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -50, -40)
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

;-------------------------------------------------[カウンターヒット]

[State 400, エフェクト]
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

;-------------------------------------------------[補正]

[State 400, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.98

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 400, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 屈 / ３Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 410]
type     = C
movetype = A
physics  = C
ctrl     = 0
anim     = 410
sprpriority = 2

;-------------------------------------------------[演出]

[State 410, 速度]
type     = Velset
trigger1 = AnimElem = 5
X        = 3

[State 410, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 5
value    = s2, 2

;-------------------------------------------------[ヒット定義]
[State 410, HitDef]
type                = HitDef
trigger1            = AnimElem = 6
attr                = C, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(75*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Midium
ground.type         = Low
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, 1)
ground.slidetime    = 17 + (7*var(7))
ground.hittime      = 17 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 15, 19) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 15, 19) + (7*var(7))
air.hittime         = 17 + (7*var(7))
ground.velocity     = -1.5, -5
guard.velocity      = -8;-2
air.velocity        = -2, -6
airguard.velocity   = -2, -2.5
yaccel              = 0.48
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(75*Fvar(5)), 0
Ground.CornerPush.VelOff   = -5
Air.CornerPush.VelOff      = -5
Down.CornerPush.VelOff     = -5
Guard.CornerPush.VelOff    = -5


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 50,IfElse(EnemyNear,StateType = A, -20, -10)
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

;-------------------------------------------------[カウンターヒット]

[State 410, エフェクト]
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

;-------------------------------------------------[補正]

[State 410, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.90

[State 410, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 410, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded=1) && (EnemyNear,Statetype = S)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded) && (EnemyNear,Statetype = S)
trigger1       = fvar(20)  <= 0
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

;-------------------------------------------------[終了]

[State 410, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 屈 / Ｈ３Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 415]
type     = C
movetype = A
physics  = C
ctrl     = 0
anim     = 415
sprpriority = 2

;-------------------------------------------------[ホールド処理]

[State 415, 効果音]
Type     = PlaySnd
Trigger1 = Time = 1
Value    = S3, 3

[State 415, エフェクト]
Type     = Helper
Trigger1 = Time = 1
StateNo  = 4300
ID       = 4300
Name     = "Hold-Effect"
Pos      = -20,-15
PosType  = P1
Ownpal   = 1
IgnoreHitPause = 1
Persistent     = 0
Size.XScale    = 1
Size.YScale    = 1

;-------------------------------------------------[演出]

[State 415, 速度]
type     = Velset
trigger1 = AnimElem = 3
X        = 3

[State 415, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = s2, 2

;-------------------------------------------------[ボーダークラッシュ処理]

[State 415, 変数] 
Type       = VarSet
Trigger1   = !time
var(9)     = 0
IgnoreHitPause = 1

[State 415, 変数] 
Type       = VarSet
TriggerAll = NumEnemy > 0
Trigger1   = !Var(9)
Trigger1   = MoveGuarded
Trigger1   = EnemyNear,StateType = S
var(9)     = 1
IgnoreHitPause = 1

[State 415, エフェクト]
Type           = Helper
TriggerAll     = NumTarget > 0
Trigger1       = NumHelper(8005) = 0
;Trigger1       = MoveGuarded
Trigger1       = Var(9) = 1
StateNo        = 8005
PosType        = P1
Pos            = 0, 0
Ownpal         = 1
ID             = 8005
Persistent     = 0
IgnoreHitPause = 1

[State 415, 相手ステート奪取]  ;地上ガードクラッシュ
Type       = TargetState
TriggerAll = NumTarget > 0
;Trigger1   = MoveGuarded
Trigger1   = Var(9) = 1
Value      = 8000
Persistent = 0
IgnoreHitPause = 1

[State 415, 変数]  ;接触後、変数無力化
type     = Varset
trigger1 = movecontact
var(9)   = 999
persistent     = 0
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]
[State 415, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = C, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(85*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Hard
ground.type         = Low
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 0, -1)
ground.slidetime    = 34 + (7*var(7))
ground.hittime      = 34 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 49) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 49) + (7*var(7))
air.hittime         = 34 + (7*var(7))
ground.velocity     = -1 + (var(7)*-0.5), -12.5 + (var(7)*-3)
guard.velocity      = -10
air.velocity        = -1.5 * (ifelse(var(7)=1, 1.5, 1)), -10 * (ifelse(var(7)=1, 1.5, 1))
airguard.velocity   = -1.5, -2.5
yaccel              = 0.44
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(85*Fvar(5)), 0
Ground.CornerPush.VelOff   = -8
Air.CornerPush.VelOff      = -8
Down.CornerPush.VelOff     = -8
Guard.CornerPush.VelOff    = -8

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 50,IfElse(EnemyNear,StateType = A, -20, -10)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a]
Type     = Helper
Trigger1 = MoveGuarded
Trigger1 = enemynear,statetype = C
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

;-------------------------------------------------[カウンターヒット]

[State 415, エフェクト]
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

;-------------------------------------------------[補正]

[State 415, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.80

[State 415, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 415, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;-------------------------------------------------[相手制御]

[State 415, 相手ステート奪取]  ;回転やられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8060
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[終了]

[State 415, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ダッシュ / Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 230]
type     = S
movetype = A
physics  = N
ctrl     = 0
anim     = 230
sprpriority = 2

;-------------------------------------------------[演出]

[State 230, 速度]
type     = Velset
trigger1 = !time
X        = 9

[State 230, 速度]
type     = Velmul
trigger1 = AnimElemTime(3)>0
X        = 0.83

[State 230, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = s2, 1

;-------------------------------------------------[ヒット定義]
[State 230, HitDef]
type                = HitDef
trigger1            = AnimElem = 4
attr                = S, NA
hitflag             = MAF
guardflag           = M
damage              = Floor(75*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Midium
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 17 + (7*var(7))
ground.hittime      = 17 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 19, 15)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 19, 15)
air.hittime         = 17 + (7*var(7))
ground.velocity     = -3.2
guard.velocity      = -4
air.velocity        = -3.5, -5
airguard.velocity   = -2, -2.5
air.fall            = 1
fall.recovertime    = Ceil(25*FVar(1)*(1+(0.5*var(7))))
getpower            = 160, 120
givepower           = Floor(75*Fvar(5)), 0
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7005
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -50, -40)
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

;-------------------------------------------------[カウンターヒット]

[State 230, エフェクト]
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

;-------------------------------------------------[補正]

[State 230, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.92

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
trigger1       =(MoveGuarded=1) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 230, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ダッシュ / Ｂ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 240]
type     = S
movetype = A
physics  = N
ctrl     = 0
anim     = 240
sprpriority = 2

[State 240, 速度]
type     = Velset
trigger1 = !time
X        = 5

[State 240, 速度]
type     = Velmul
trigger1 = AnimElemTime(4)>0
X        = 0.83

[State 240, 速度]
type     = Velset
trigger1 = AnimElem = 5
X        = 0.2

;-------------------------------------------------[演出]

[State 240, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = s2, 2

[State 240, 効果音]  ;地震
type     = PlaySnd
trigger1 = AnimElem = 5
value    = s200, 19

[State 240, 画面振動]
type     = EnvShake
trigger1 = animelem = 5
time     = 5
freq     = 60
ampl     = -5

[state 240, エフェクト]  ;地震エフェクト
type        = Helper
trigger1    = Animelem = 5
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
IgnoreHitPause = 1

;-------------------------------------------------[ヒット定義]

[State 240, HitDef]
type                = HitDef
trigger1            = AnimElem = 5
attr                = S, NA
hitflag             = MAF
guardflag           = H
damage              = Floor(80*Fvar(5)*(1+(0.33*var(7)))),0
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
ground.velocity     = -12.3+(-2*var(7)), -7.5+(-2*var(7))
guard.velocity      = -12.3
air.velocity        = -12.3+(-2*var(7)), -7.5+(-2*var(7))
airguard.velocity   = -12.3, -7.5
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(80*Fvar(5)), 0
ID                  = 8040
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
Pos      = 40,IfElse(EnemyNear,StateType = A, -60, -50)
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

;-------------------------------------------------[カウンターヒット]

[State 240, エフェクト]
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

;-------------------------------------------------[補正]

[State 240, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 240, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 240, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;=================================================[TargetState処理]

[State 240, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8050 + (-10*var(7))
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = C)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = C)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded) && (EnemyNear,Statetype = C)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 240, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / ダッシュ / Ｃ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 250]
type     = S
movetype = A
physics  = N
ctrl     = 0
anim     = 250
sprpriority = 2

;-------------------------------------------------[演出]

[State 250, 速度]
type     = null;Velset
trigger1 = AnimElem = 5
X        = 3

[State 240, 速度]
type     = Velmul
trigger1 = AnimElemTime(7)>0
X        = 0.83

[State 250, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 5
value    = s2, 2

[State 250, 接触判定]  ;カウンター時のみ一時的にoff
type     = playerpush
Trigger1 = Var(7) = 1
Trigger1 = MoveHit
value    = 0

;-------------------------------------------------[ヒット定義]
[State 250, HitDef]
type                = HitDef
trigger1            = AnimElem = 5
attr                = S, NA
hitflag             = MAF
guardflag           = L
damage              = Floor(85*Fvar(5)*(1+(0.33*var(7)))),0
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
ground.velocity     = -2, -6+(-2*var(7))
guard.velocity      = -5
air.velocity        = -2, -6+(-2*var(7))
airguard.velocity   = -2, -6
yaccel              = 0.4
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(85*Fvar(5)), 0
Ground.CornerPush.VelOff   = -8
Air.CornerPush.VelOff      = -8
Down.CornerPush.VelOff     = -8
Guard.CornerPush.VelOff    = -8

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 50,IfElse(EnemyNear,StateType = A, -20, -10)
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

;-------------------------------------------------[カウンターヒット]

[State 250, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
;Trigger1 = P2StateNo = [5000,5099]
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

;-------------------------------------------------[補正]

[State 250, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.90

[State 250, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 250, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;=================================================[TargetState処理]

[State 250, 相手ステート奪取]  ;回転やられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8060
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = S)
trigger1       = FVar(20) > 0
fvar(20)       = -220
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = S)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded) && (EnemyNear,Statetype = S)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1



;-------------------------------------------------[終了]

[State 250, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 /  ＪＡ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 600]
type     = A
movetype = A
physics  = A
ctrl     = 0
anim     = 600
sprpriority = 2

;-------------------------------------------------[演出]

[State 600, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = s2, 1

;-------------------------------------------------[ヒット定義]
[State 600, HitDef]
type                = HitDef
trigger1            = AnimElem = 3
attr                = A, NA
hitflag             = MAF
guardflag           = HA
damage              = Floor(45*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Midium
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 0, 0
guard.sparkno       = -1
hitsound            = s0, 1
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 17 + (7*var(7))
ground.hittime      = 17 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 19, 15)
guard.hittime       = 0+ifelse(enemynear,statetype = C, 19, 15)
air.hittime         = 17 + (7*var(7))
ground.velocity     = -4
guard.velocity      = -5
air.velocity        = -5, -4
airguard.velocity   = -3, -3
air.fall            = 1
fall.recovertime    = Ceil(25*FVar(1)*(1+(0.5*var(7))))
getpower            = 160, 120
givepower           = Floor(45*Fvar(5)), 0
Ground.CornerPush.VelOff   = -5
Air.CornerPush.VelOff      = -5
Down.CornerPush.VelOff     = -5
Guard.CornerPush.VelOff    = -5


;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = MoveHit
Name     = "hit"
Stateno  = 7005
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

;-------------------------------------------------[カウンターヒット]

[State 600, エフェクト]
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

;-------------------------------------------------[補正]

[State 600, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.92

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(21) < 60
fvar(21)       = 60
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 600, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 8
value    = 1

[State 600, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 /  Ｊ６Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 610]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 610
sprpriority = 2

;-------------------------------------------------[演出]

[State 610, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = s2, 2

;-------------------------------------------------[移動]

[State 610, 速度]
type     = velset
trigger1 = AnimElem = 6
X        =  0
Y        =  0

[State 610, 速度]
type     = velset
trigger1 = AnimElem = 7
X        =  6.2
Y        = -4

[State 610, 速度]
type       = velmul
triggerAll = vel x > 0
trigger1   = AnimElemTime(10) >=0
X          = 0.88

[State 610, 速度]
type     = veladd
trigger1 = 1
Y        = 0.25

;-------------------------------------------------[ヒット定義]
[State 610, HitDef]
type                = HitDef
trigger1            = AnimElem = 7
attr                = A, NA
hitflag             = MAF
guardflag           = HA
damage              = Floor(90*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Hard
air.animtype        = Back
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
ground.velocity     = -11.5+(var(7)*-2), -7.5+(var(7)*-2)
guard.velocity      = -8
air.velocity        = -11.5+(var(7)*-2), -7.5+(var(7)*-2)
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*var(10)>=60)
getpower            = 240, 160
givepower           = Floor(90*Fvar(5)), 0
ID                  = 8040
Ground.CornerPush.VelOff   = -8
Air.CornerPush.VelOff      = -8
Down.CornerPush.VelOff     = -8
Guard.CornerPush.VelOff    = -8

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

;-------------------------------------------------[カウンターヒット]

[State 610, エフェクト]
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

;-------------------------------------------------[補正]

[State 610, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 610, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 610, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = MoveHit
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 40

;================================================[TargetState処理]

[State 610, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit
Value      = 8050 - (10*var(7))
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 610, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 13
value    = 1

[State 610, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 /  Ｊ２Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 620]
type     = A
movetype = A
physics  = A
ctrl     = 0
anim     = 620
sprpriority = 2

;-------------------------------------------------[演出]

[State 620, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 3
trigger2 = AnimElem = 7
value    = s2, 2


[State 620, エフェクト]
type        = Helper
trigger1    = time = 3
name        = "Effect"
ID          = 621
postype     = P1
pos         = 0,0
Stateno     = 621
size.xscale = 1
size.yscale = 1
ownpal      = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[ヒット定義]

[State 620, HitDef]
type                = HitDef
trigger1            = AnimElem = 5
attr                = A, NA
hitflag             = MAF
guardflag           = HA
damage              = Floor(60*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 6, 6
sparkno             = -1
sparkxy             = 25, -50
;guard.sparkno       = s7100
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
air.hittime         = 24 + (7*var(7))
ground.velocity     = -2.5, -8.5
guard.velocity      = -5
air.velocity        = -2.5, -7.5
airguard.velocity   = -3, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*(var(10)>=75))
getpower            = 160, 120
givepower           = Floor(60*Fvar(5)), 0
Ground.CornerPush.VelOff   = -6
Air.CornerPush.VelOff      = -6
Down.CornerPush.VelOff     = -6
Guard.CornerPush.VelOff    = -6


[State 620, HitDef]
type                = HitDef
trigger1            = AnimElem = 8
attr                = A, NA
hitflag             = MAF
guardflag           = HA
damage              = Floor(60*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Hard
air.animtype        = Back
ground.type         = High
priority            = 3, Hit
pausetime           = 10, 10
sparkno             = -1
sparkxy             = 25, -50
guard.sparkno       = -1
hitsound            = s0, 2
guardsound          = s1, 0+ifelse(enemynear,statetype = C, 1, 0)
ground.slidetime    = 24 + (7*var(7))
ground.hittime      = 24 + (7*var(7))
guard.slidetime     = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
guard.hittime       = 0+ifelse(enemynear,statetype = C, 27, 21) + (7*var(7))
air.hittime         = 24 + (7*var(7))
ground.velocity     = -11.5+(var(7)*-2), -7.5+(var(7)*-2)
guard.velocity      = -8
air.velocity        = -11.5+(var(7)*-2), -7.5+(var(7)*-2)
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*(var(10)>=75))
getpower            = 160, 120
givepower           = Floor(60*Fvar(5)), 0
ID                  = 8040
Ground.CornerPush.VelOff   = -8
Air.CornerPush.VelOff      = -8
Down.CornerPush.VelOff     = -8
Guard.CornerPush.VelOff    = -8

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = ((HitCount = 1)&&(Movehit))
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 40,IfElse(EnemyNear,StateType = A, -50, -40)
PosType  = P1
OwnPal   = 1
SuperMoveTime = 99999
PauseMoveTime = 99999
IgnoreHitPause = 1
Persistent = 0

[State a];ヒットスパーク
Type     = Helper
Trigger1 = ((HitCount = 2)&&(Movehit))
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

;-------------------------------------------------[カウンターヒット]

[State 620, エフェクト]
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

;-------------------------------------------------[補正]

[State 620, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = ((HitCount = 1)&&(Movehit))
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 620, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = ((HitCount = 2)&&(Movehit))
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 630, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = fvar(1) = 1
Trigger1       = (HitCount=1)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.80

[State 630, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = (HitCount=1)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 620, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = ((HitCount = 1)&&(Movehit))
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 25

[State 620, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = ((HitCount = 2)&&(Movehit))
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 25

;================================================[TargetState処理]

[State 620, 相手ステート奪取]  ;壁吹き飛びやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = MoveHit = 1
Value      = 8050 - (10*var(7))
Persistent = 0
IgnoreHitPause = 1

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 620, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 19
value    = 1

[State 620, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] / エフェクト / Ｊ２Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 621]
Physics     = N
Anim        = 621
SprPriority = 5

[state 621, 影消し]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 621, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1.5, 1.5

;-------------------------------------------------[透過]
[state 621, 透過設定]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256,256

;-------------------------------------------------[ヘルパー用]

[State 621, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1
ignorehitpause = 1

[State 621, 本体に付属]
Type     = BindToroot
trigger1 = 1
pos      = 0, 0

;-------------------------------------------------[終了]
[state 621, ヘルパー消滅]
type     = DestroySelf
trigger1 = AnimTime = 0
trigger2 = root,Movetype = H
trigger3 = root,StateNo != 620


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 /  Ｊ８Ａ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 630]
type     = A
movetype = A
physics  = N
ctrl     = 0
anim     = 630
sprpriority = 2

;-------------------------------------------------[演出]

[State 630, 効果音]
type     = PlaySnd
trigger1 = AnimElem = 4
trigger2 = Animelem = 9
value    = s2, 2

;-------------------------------------------------[移動]

[State 630, 速度]
type     = velset
trigger1 = AnimElem = 4
X        =  0
Y        =  0

[State 630, 速度]
type     = velset
trigger1 = AnimElem = 5
X        =  3
Y        = -6

[State 630, 速度]
type       = velmul
triggerAll = vel x > 0
trigger1   = AnimElemTime(7) >=0
X          = 0.88

[State 630, 速度]
type     = veladd
trigger1 = 1
Y        = 0.25

;-------------------------------------------------[ヒット定義]
[State 630, HitDef]
type                = HitDef
trigger1            = AnimElem = 5
attr                = A, NA
hitflag             = MAF
guardflag           = HA
damage              = Floor(60*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Hard
air.animtype        = Back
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
ground.velocity     = -2.5+(var(7)*-1), -5+(var(7)*-2)
guard.velocity      = -5
air.velocity        = -2.5+(var(7)*-1), -5+(var(7)*-2)
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(45*FVar(1)*(1+(0.5*var(7)))) + (6000*(var(10)>=75))
getpower            = 160, 120
givepower           = Floor(60*Fvar(5)), 0
Ground.CornerPush.VelOff   = -6
Air.CornerPush.VelOff      = -6
Down.CornerPush.VelOff     = -6
Guard.CornerPush.VelOff    = -6


[State 630, HitDef]
type                = HitDef
trigger1            = AnimElem = 9
attr                = A, NA
hitflag             = MAF
guardflag           = HA
damage              = Floor(60*Fvar(5)*(1+(0.33*var(7)))),0
animtype            = Hard
air.animtype        = Back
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
ground.velocity     = -10+(var(7)*-2), 10+(var(7)*2)
guard.velocity      = -8
air.velocity        = -10+(var(7)*-2), 10+(var(7)*2)
airguard.velocity   = -5, -3
fall                = 1
air.fall            = 1
fall.recovertime    = Ceil(60*FVar(1)*(1+(0.5*var(7)))) + (6000*(var(10)>=75))
getpower            = 160, 120
givepower           = Floor(60*Fvar(5)), 0
Ground.CornerPush.VelOff   = -7
Air.CornerPush.VelOff      = -7
Down.CornerPush.VelOff     = -7
Guard.CornerPush.VelOff    = -7

;================================================[強制ダウン]

[State a, Limit Over]  ;Limitやられへ
Type       = TargetState
TriggerAll = NumTarget > 0
Trigger1   = (MoveHit = 1) && (var(10) >= 100)
Trigger1   = (Target,StateNo != [8070,8071])
Value      = 8070
Persistent = 0
IgnoreHitPause = 1

;=======================================[ヒット、ガードエフェクト]

[State a];ヒットスパーク
Type     = Helper
Trigger1 = (HitCount=1)&&(MoveHit)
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

[State a];ヒットスパーク
Type     = Helper
Trigger1 = (HitCount=2)&&(MoveHit)
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = 30,IfElse(EnemyNear,StateType = A, -30, -20)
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

[State 630, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = (HitCount=1)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 630, 変数]  ;Rate補正
Type           = VarSet
Trigger1       = (HitCount=2)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
fvar(0)        = FVar(0) * 0.85

[State 630, 変数]  ;Rift Attack補正
Type           = VarSet
Trigger1       = fvar(1) = 1
Trigger1       = (HitCount=1)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
fvar(1)        = 0.8

[State 630, 変数]  ;Smash Hit 補正
Type           = VarSet
Trigger1       = (HitCount=1)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
fvar(2)        = 0.80

[State 630, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = (HitCount=1)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 25

[State 630, 変数]  ;Rimit
Type           = VarAdd
Trigger1       = (HitCount=2)&&(MoveHit)
Persistent     = 0
IgnoreHitPause = 1
var(10)        = 25

;-------------------------------------------------[ボーダークラッシュ]

[State a, ボーダークラッシュ]
type           = VarAdd
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(20) > 0
fvar(20)       = -110
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = VarSet
trigger1       = (MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = FVar(21) < 90
fvar(21)       = 90
persistent     = 0
ignorehitpause = 1

[State a, ボーダークラッシュ]
type           = TargetState
TriggerAll     = NumTarget > 0
trigger1       =(MoveGuarded) && (EnemyNear,Statetype = A)
trigger1       = fvar(20)  <= 0
value          = 8000
persistent     = 0
ignorehitpause = 1

;-------------------------------------------------[カウンターヒット]

[State 630, エフェクト]
Type     = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(7) = 1
Trigger1 = MoveHit = 1
Trigger1 = P2MoveType = H
;Trigger1 = P2StateNo = [5000,5099]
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

[State 630, 行動可能]
type     = CtrlSet
trigger1 = Animelem = 13
value    = 1

[State 630, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value    = 52
Ctrl     = 0






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;地上・投げ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 260]
type    = S
movetype= A
physics = S
ctrl    = 0
anim    = 260

[State 260, 座標]
type     = PosSet
Trigger1 = !Time
Y        = 0

[State 260, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s2, 1

[State 260, 攻撃範囲]
Type     = AttackDist
Trigger1 = 1
value    = 0


;-------------------------------------------------[ヒット定義]

[State 260, HitDef]
type          = HitDef
Trigger1      = AnimElem = 3
Trigger1      = P2StateNo!=150&&151&&152&&153&&130&&131&&140
Trigger1      = P2StateType=S
attr          = S, NT
damage        = 0
hitflag       = M-
priority      = 3, miss
pausetime     = 10, 10
sparkno       = -1
sparkxy       = 0,0
hitsound      = s0, 2
guard.sparkno = -1
guardsound    = s0, 12
P1facing      = 1
P2facing      = 1
Fall          = 1
Kill          = 0


;-------------------------------------------------[終了]

[State 260, ステート変更] ;成功時
Type     = ChangeState
Trigger1 = MoveHit
value    = 265

[State 260, ステート変更] ;失敗
type 		= ChangeState
trigger1 	= AnimTime = 0
value 		= 0
ctrl 		= 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;地上・投げ / 成功
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 265]
type     = S
movetype = A
physics  = S
ctrl     = 0
anim     = 265
sprpriority = 5

[State 265, 無敵]
Type     = NotHitby
trigger1 = 1
value    = SCA
Type     = 1

;-------------------------------------------------[演出]

[State 265, エフェクト] ;ヒットスパーク
Type           = Explod
Trigger1       = AnimElem = 8
Trigger2       = AnimElem = 9
Trigger3       = AnimElem = 10
Trigger4       = AnimElem = 11
Name           = "hit"
anim           = 7005
ID             = 7000
scale          = .5, .5
Pos            = -15, -20
PosType        = P2
OwnPal         = 1
SuperMoveTime  = 99999
PauseMoveTime  = 99999
IgnoreHitPause = 1
Persistent     = 4

[State 265, エフェクト] ;ヒットスパーク
Type     = Helper
Trigger1 = AnimElem = 15
Name     = "hit"
Stateno  = 7010
ID       = 7000
Pos      = -15, -20
PosType  = P2
OwnPal   = 1
IgnoreHitPause = 1
Persistent     = 0
SuperMoveTime  = 99999
PauseMoveTime  = 99999

[State 265, 効果音]
Type     = PlaySnd
Trigger1 = AnimElem = 8
Trigger2 = AnimElem = 10
value    = s190, 1

[State 265, 効果音]
Type     = PlaySnd
Trigger1 = AnimElem = 9
Trigger2 = AnimElem = 11
value    = s190, 2

[State 265, 効果音]
Type     = PlaySnd
Trigger1 = AnimElem = 15
value    = s0, 2

;------------------------------------[相手制御]

[State 265, 相手制御-座標]
Type     = TargetBind
Trigger1 = AnimElem = 1
Pos      = 40, 0

[State 265, 相手制御-座標]
Type     = TargetBind
Trigger1 = AnimElem = 3
Pos      = 40, 0

[State 265, 相手制御-座標]
Type     = TargetBind
Trigger1 = AnimElem = 7
Pos      = 55, 0

;------------------------------------[相手制御2]

[State 265, 相手ステート奪取]
Type     = TargetState
Trigger1 = AnimElem = 1
value    = 266

[State 265, 相手ステート奪取]
Type     = TargetState
Trigger1 = AnimElem = 9
value    = 267

[State 265, 相手ステート奪取]
Type     = TargetState
Trigger1 = AnimElem = 15
value    = 268


;------------------------------------[ダメージ処理]

[State 265, ヒット回数制御]
Type     = HitAdd
Trigger1 = AnimElem=8
Trigger2 = AnimElem=9
Trigger3 = AnimElem=10
Trigger4 = AnimElem=11
Trigger5 = AnimElem=15
value    = 1

[State 265, ダメージ処理]
Type = TargetLifeAdd
Trigger1 = AnimElem=8
Trigger2 = AnimElem=9
Trigger3 = AnimElem=10
Trigger4 = AnimElem=11
value    = -18
absolute = 1			;防御力を反映する
kill     = 0

[State 265, ダメージ処理]
Type     = TargetLifeAdd
Trigger1 = AnimElem=15
value    = -25

;------------------------------------[終了]

[State 265, ステート変更] 
Type     = ChangeState
Trigger1 = !AnimTime
value    = 0
Ctrl     = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[相手制御] 投げ / 掴まれている
;━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 266]
Type     = S
MoveType = H
PhySics  = N
VelSet   = 0,0
Sprpriority = -1

[State 266, アニメ変更]
Type     = ChangeAnim2
Trigger1 = !Time
value    = 266

[State 266, 方向]
Type     = turn
Trigger1 = AnimElem=3

[State 266, カメラ固定]
Type       = screenbound
Trigger1   = 1
value      = 1
Movecamera = 1

[State 266, 無敵] 			;邪魔されないように
type     = NotHitBy
trigger1 = 1
value    = SCA

[State 266, ステート返却]	;もしものために
Type     = SelfState
Trigger1 = Time >= 200
value    = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[相手制御] 投げ / 掴まれている
;━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 267]
Type     = S
MoveType = H
PhySics  = N
VelSet   = 0,0
Sprpriority = -1

[State 267, アニメ変更]
Type     = ChangeAnim2
Trigger1 = !Time
value    = 267

[State 267, カメラ固定]
Type       = screenbound
Trigger1   = 1
value      = 1
Movecamera = 1

[State 266, ステート返却]	;もしものために
Type     = SelfState
Trigger1 = Time >= 200
value    = 0

;━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[相手制御] 投げ / 掴まれている
;━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 268]
Type     = A
MoveType = H
PhySics  = N
VelSet   = 0,0
Sprpriority = -1

[State 268, 表示優先度]
Type     = Sprpriority
Trigger1 = AnimElem = 5
value    = 5

[State 268, 無敵]
Type     = NotHitBy
Trigger1 = 1
value    = SCA

[State 268, アニメ変更]
Type     = ChangeAnim
Trigger1 = !Time
value    = 5050

[State 268, カメラ固定]
Type       = screenbound
Trigger1   = 1
value      = 1
Movecamera = 1

[State 268, 速度]
Type     = VelSet
Trigger1 = AnimElem = 1
X        = 5.5
Y        = 6

[State 268, 速度]
Type     = VelAdd
Trigger1 = 1
Y        = 0.4

[State 268, ステート返却]
Type       = SelfState
TriggerAll = Vel Y > 0
Trigger1   = Pos Y >= 0
value      = 5100