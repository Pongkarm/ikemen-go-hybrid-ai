
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; イントロ 勝利 管理ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 勝利 / 分岐
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 180]
Type   = S
Ctrl   = 0
VelSet = 0,0

[State 180, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SAC
Time     = 1

[State 180, 変数];分岐用変数
type     = VarSet
trigger1 = !Time
var(0)   = 0

[State 180, 変数] ;分岐用変数
type     = Varrandom
trigger1 = 1
v = 0
range = 1, 3

;--------------------------------------[通常勝利]

[State 180, ステート変更]
Type     = ChangeState
Trigger1 = !Time
value    = 180+var(0)



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 勝利 / 迎え撃つ！
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 181]
Type     = S
Movetype = I
Physics  = N
anim     = 181
Ctrl     = 0
sprpriority = 5

[State 181, 無敵]
Type     = NotHitBy
Trigger1 = 1
value    = SCA
Time     = 1

[State 181, 座標]
Type     = PosSet
Trigger1 = !Time
Y        = 0

[State 181, 効果音]
type     = PlaySnd
Trigger1 = Animelem = 3
value    = s200, 12

[State 181, ラウンド継続]
Type     = AssertSpecial
Trigger1 = Time = [0,100]
flag     = roundnotover


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 勝利 / 腕組み
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 182]
Type     = S
Movetype = I
Physics  = N
anim     = 182
Ctrl     = 0
sprpriority = 5

[State 182, 無敵]
Type     = NotHitBy
Trigger1 = 1
value    = SCA
Time     = 1

[State 182, 座標]
Type     = PosSet
Trigger1 = !Time
Y        = 0

[State 182, ラウンド継続]
Type     = AssertSpecial
Trigger1 = Time = [0,100]
flag     = roundnotover



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 勝利 / スペル宣言ポーズ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 183]
Type     = S
Movetype = I
Physics  = N
anim     = 183
Ctrl     = 0
sprpriority = 5

[State 183, 無敵]
Type     = NotHitBy
Trigger1 = 1
value    = SCA
Time     = 1

[State 183, 座標]
Type     = PosSet
Trigger1 = !Time
Y        = 0

[State 183, 効果音]
type     = PlaySnd
Trigger1 = Animelem = 4
value    = s5, 1

[State 181, ラウンド継続]
Type     = AssertSpecial
Trigger1 = Time = [0,100]
flag     = roundnotover


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 登場 / 分岐
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 190]
Type = S

[State 190, 変数] ;分岐用変数
type     = Varrandom
trigger1 = 1
v = 0
range = 0, 10


;-------------------------------------------------[専用イントロ]

[State 190, ステート変更] ;VS 咲夜
Type       = ChangeState
TriggerAll = !Time
Trigger1   = (NumEnemy=1)||(NumEnemy>=2)
Trigger1   = (EnemyNear(0),Name = "Sakuya_Izayoi")&&(EnemyNear(0),authorname = "barai")
Trigger2   = NumEnemy >= 2
Trigger2   = (EnemyNear(1),Name = "Sakuya_Izayoi")&&(EnemyNear(1),authorname = "barai")
value      = 198

;-------------------------------------------------[イントロへ移行]

[State 190, ステート変更] ;ゴクト 編
Type     = ChangeState
Trigger1 = Time = 1
trigger1 = var(0)=[7,10]
value    = 197

[State 190, ステート変更] ;歴代主人公 編
Type     = ChangeState
Trigger1 = Time = 1
trigger1 = var(0)=0
value    = 191

[State 190, ステート変更] ;虎勁 編
Type     = ChangeState
Trigger1 = Time = 1
trigger1 = var(0)=[1,3]
value    = 195

[State 190, ステート変更] ;睨み 編
Type     = ChangeState
Trigger1 = Time = 1
trigger1 = var(0)=[4,6]
value    = 196




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 登場 / 歴代主人公 総攻撃編
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 191]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 191
sprpriority = 2

[State 191, イントロ設定] 
type     = AssertSpecial
trigger1 = 1
flag     = Intro


[State 191, 効果音]
type     = PlaySnd
Trigger1 = Time = 45
Trigger2 = Time = 100
Trigger3 = Time = 170
value    = 210, 6

[State 191, 変数] ;分岐用変数
type     = Varrandom
trigger1 = !time
v = 0
range = 0, 20

[State 191, 効果音] ;デデーン
type     = PlaySnd
Trigger1 = Time = 200
Trigger1 = var(0) = 0
value    = 190,100
channel  = 2

[State 191, 効果音] ;勝利
type     = PlaySnd
Trigger1 = Time = 200
Trigger1 = var(0) != 0
value    = 190,101
channel  = 2

;-------------------------------------------------[演出(バイト)]

[State 191, 早苗さん]
type        = Helper
trigger1    = time = 45
name        = "Intro-Sanae"
ID          = 10194
postype     = P1
pos         = -300, -40
Stateno     = 10190
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1


[State 191, 射命丸]
type        = Helper
trigger1    = time = 100
name        = "Intro-Aya"
ID          = 10193
postype     = P1
pos         = -400, -90
Stateno     = 10190
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 191, 魔理沙]
type        = Helper
trigger1    = time = 180
name        = "Intro-marisa"
ID          = 10191
postype     = P1
pos         = -300, -20
Stateno     = 10190
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 191, 咲夜]
type        = Helper
trigger1    = time = 180
name        = "Intro-sakuya"
ID          = 10192
postype     = P1
pos         = -300, -60
Stateno     = 10190
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 191, 霊夢]
type        = Helper
trigger1    = time = 190
name        = "Intro-reimu"
ID          = 10190
postype     = P1
pos         = -300, -10
Stateno     = 10190
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 191, 美鈴]
type        = Helper
trigger1    = time = 190
name        = "Intro-Meirin"
ID          = 10195
postype     = P1
pos         = -220, -90
Stateno     = 10192
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1


;-------------------------------------------------[終了]

[State 191, ステート変更] 
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 登場用 / 歴代主人公達
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 10190]
type     = A
movetype = I
physics  = N
sprpriority = 5

[State 10190, 効果音] ;ﾋﾟﾁｭｰﾝ
type     = PlaySnd
Trigger1 = Time = 1
value    = 190, 0
channel  = 2

;-------------------------------------------------[アニメ設定]

[State 10190, アニメ変更]  ;早苗
type     = ChangeAnim
trigger1 = !time && IsHelper(10194)
value    = 10194

[State 10190, アニメ変更]  ;文
type     = ChangeAnim
trigger1 = !time && IsHelper(10193)
value    = 10193

[State 10190, アニメ変更]  ;咲夜
type     = ChangeAnim
trigger1 = !time && IsHelper(10192)
value    = 10192

[State 10190, アニメ変更]  ;魔理沙
type     = ChangeAnim
trigger1 = !time && IsHelper(10191)
value    = 10191

[State 10190, アニメ変更]  ;霊夢
type     = ChangeAnim
trigger1 = !time && IsHelper(10190)
value    = 10190

;-------------------------------------------------[速度設定]

[State 10190, 速度]  ;早苗
type     = Velset
trigger1 = !time && IsHelper(10194)
X        = 9
Y        = -5.5

[State 10190, 速度]  ;射命丸
type     = Velset
trigger1 = !time && IsHelper(10193)
X        = 11
Y        = -4

[State 10190, 速度]  ;咲夜
type     = Velset
trigger1 = !time && IsHelper(10192)
X        = 6.5
Y        = -8

[State 10190, 速度]  ;魔理沙
type     = Velset
trigger1 = !time && IsHelper(10191)
X        = 10
Y        = -7.5

[State 10190, 速度]  ;霊夢
type     = Velset
trigger1 = !time && IsHelper(10190)
X        = 13
Y        = -6

;-------------------------------------------------[速度設定2]

[State 10190, 速度]  ;早苗
type     = VelAdd
trigger1 = IsHelper(10194)
Y        = 0.4

[State 10190, 速度]  ;文
type     = VelAdd
trigger1 = IsHelper(10193)
Y        = 0.5

[State 10190, 速度]  ;咲夜
type     = VelAdd
trigger1 = IsHelper(10192)
Y        = 0.5

[State 10190, 速度]  ;魔理沙
type     = VelAdd
trigger1 = IsHelper(10191)
Y        = 0.5

[State 10190, 速度]  ;霊夢
type     = VelAdd
trigger1 = IsHelper(10190)
Y        = 0.4

;-------------------------------------------------[終了]

[state 10190, ステート変更]
type     = ChangeState
trigger1 = (Vel Y > 0) && (Pos Y >= 0)
value	 = 10191
ctrl	 = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 登場用 / 歴代主人公達-消滅
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 10191]
type     = S
movetype = I
physics  = N
velset   = 16, 0
sprpriority = 5

[State 10191, アニメ変更]
type     = ChangeAnim
trigger1 = !time
value    = Anim + 5

[state 10191, 座標]
type     = velmul
trigger1 = time
X        = 0.80

[state 10191, 座標]
type     = PosSet
trigger1 = !time
Y        = 0

[State 10191, 効果音]
type     = PlaySnd
Trigger1 = !Time
value    = 52, 1

;-------------------------------------------------[透過]

[State 10191, 透過] 
Type     = Trans 
Trigger1 = time > 75
Trans    = Sub 

[State Pal] 
type     = PalFX 
trigger1 = time > 75 
time     = 1 
add      = 0,0,0 
mul      = 256-(time-75)*10,256-(time-75)*10,256-(time-75)*10 
invertall = 0 
color    = 0

;-------------------------------------------------[終了]

[State 10191, ヘルパー消滅] 
type     = destroyself
trigger1 = time = 100


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 登場用 / 美鈴
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 10192]
type     = A
movetype = I
physics  = N
Anim     = 192
sprpriority = 6

[State 10192, 効果音]
type     = PlaySnd
Trigger1 = Time = 10
value    = 210, 12

;-------------------------------------------------[速度設定]

[state 10192, 移動]
type     = VelSet
trigger1 = Time = 10
X        = 10
Y        = 2

[state 10192, 移動]
type     = VelAdd
trigger1 = Time >= 10
y        = 0.4

[State 10192, ヘルパー消滅] 
type = destroyself
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 登場 / 虎勁
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 195]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 195
sprpriority = 2

[State 195, イントロ設定] 
type     = AssertSpecial
trigger1 = 1
flag     = Intro

[State 195, 効果音]
type     = PlaySnd
Trigger1 = Animelem = 10
value    = 200, 18

[State 1100, エフェクト];砂煙
type        = Helper
Trigger1    = Animelem = 10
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
Trigger1    = Animelem = 10
name        = "Skill-smoke"
ID          = 4128
postype     = P1
pos         = -25, 0
Stateno     = 4125
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1
;-------------------------------------------------[終了]

[State 195, ステート変更] 
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 登場 / 睨み
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 196]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 196
sprpriority = 2

[State 196, イントロ設定] 
type     = AssertSpecial
trigger1 = 1
flag     = Intro

[State 195, 効果音]
type     = PlaySnd
Trigger1 = Animelem = 36
value    = 200, 19

[State 21, 画面振動]
type     = EnvShake
trigger1 = AnimElem = 36
time     = 3
freq     = 15
ampl     = 4

;-------------------------------------------------[終了]

[State 196, ステート変更] 
type     = ChangeState
trigger1 = Animtime = 0
value    = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 登場 / 天龍脚
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 197]
type     = S
movetype = A
physics  = S
velset   = 0,0
ctrl     = 0
anim     = 197
sprpriority = 2

[State 197, イントロ設定] 
type     = AssertSpecial
trigger1 = 1
flag     = Intro

[State 197, 美鈴]
type        = Helper
trigger1    = time = 30
name        = "Intro-Meirin"
ID          = 10197
postype     = P1
pos         = -220, 0
Stateno     = 10197
size.xscale = 1
size.yscale = 1
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 195, 効果音]
type     = PlaySnd
Trigger1 = time = 110
value    = 190, 3

[State 1140, エフェクト]
type        = Helper
trigger1    = (time = 110)
trigger2    = (time = 118)
trigger3    = (time = 126)
name        = "Skill-Kokei"
ID          = 11141
postype     = P1
pos         = 5, 0
Stateno     = 11141
ownpal      = 1
ontop       = 1
;persistent  = 0
ignorehitpause = 1

[State 1140, エフェクト]
type        = Helper
trigger1    = (time = 110)
name        = "Skill-Kokei"
ID          = 11142
postype     = P1
pos         = 5, 0
Stateno     = 11142
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

[State 1140, エフェクト]
type        = Helper
trigger1    = (time = 110)
name        = "Skill-Kokei"
ID          = 11140
postype     = P1
pos         = 5, 0
Stateno     = 11140
ownpal      = 1
ontop       = 1
persistent  = 0
ignorehitpause = 1

;-------------------------------------------------[終了]

[State 197, ステート変更] 
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 登場用 / 美鈴
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 10197]
type     = A
movetype = I
physics  = N
Anim     = 3001
sprpriority = 6

[State 10197, 効果音]
type     = PlaySnd
Trigger1 = Time = 1
value    = 100, 0

;-------------------------------------------------[速度設定]

[state 10197, 移動]
type     = VelSet
trigger1 = Time = 1
X        = 7

[State 10197, 減速]
type     = Velmul
trigger1 = ParentDist X = [-12, 12]
X        = 0.93

[State 10197, ヘルパー消滅] 
type     = Destroyself
trigger1 = ParentDist X = [-15, 15]


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 登場 / VS咲夜
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[statedef 198]
Type     = S
Movetype = I
Physics  = N
anim     = 9999
Ctrl     = 0
sprpriority = 5

[State 198, 特殊効果] 
Type     = AssertSpecial
Trigger1 = 1
flag     = Intro ;イントロ

[State 198, 無敵]
Type     = NotHitBy
Trigger1 = 1
value    = SCA,AA,AT,AP
Time     = 1

[State 198, 座標]
Type     = PosSet
Trigger1 = !Time
Y        = 0

[State 198, 美鈴]
Type        = Helper
trigger1    = time = 0
name        = "ef-Meirin"
ID          = 10198
postype     = back
pos         = 173, 0
Stateno     = 10198
facing      = 1
size.xscale = 1
size.yscale = 1
ownpal      = 1
ignorehitpause = 1

;------------------------------------[終了]

[State 198, ステート変更]
type     = ChangeState
trigger1 = Statetime >= 277
value    = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [Helper] 登場用 / 美鈴
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 10198]
type     = A
movetype = I
physics  = N
Anim     = 198
sprpriority = 5

[State a]
type     = NotHitBy
Trigger1 = 1
value    = SCA,AA,AT,AP

[State a]
type     = PlaySnd
Trigger1 = Animelemtime(27) = 0
value    = s190, 4

[State a]
type     = bindtoparent
Trigger1 = Animelemtime(28) = 0
Pos      = 0, 0

;---------------------------------------------[宣言演出]

[State a]
type     = null;PlaySnd
Trigger1 = Animelemtime(35) = 0
value    = s5, 0

[State a, エフェクト] ;スペル発動エフェクト
Type     = Helper
Trigger1 = Animelemtime(35) = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, -55
ID       = 7800
StateNo  = 7800
size.xscale = 0.5
size.yscale = 0.5
Name     = "Spell-time"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 2000, エフェクト] ;カットイン表示
Type     = Helper
Trigger1 = Animelemtime(35) = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, const(size.mid.pos.y)
ID       = Ifelse(TeamSide=1,9800,9801)
StateNo  = 9800
Name     = "Cut-In"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;--------------------------------[終了]

[State 10198, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Animtime = 0
Persistent = 1





;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; コモンステート 管理ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 立ち
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 0]
type = S
physics = S
sprpriority = 0

;--------------------------

[State 0, 1]
type = ChangeAnim
trigger1 = Anim != (0+var(48)) && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0 ;Turn anim over
value = 0+var(48)

[State 0, 2]
type = VelSet
trigger1 = Time = 0
y = 0

[State 0, 3] ;Stop moving if low velocity or 4 ticks pass
type = VelSet
trigger1 = abs(vel x) < 2
trigger2 = Time = 4
x = 0

;---------- 異常ヘルパー削除
[State 0, DestroySelf]
Type = DestroySelf
Trigger1 = IsHelper

[State 0, 4] ;Are you dead?
type = ChangeState
trigger1 = !alive
value = 5050




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; ジャンプ / 準備
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 40]
type    = S
physics = S
anim    = 40
ctrl    = 0
sprpriority = 1

[State 40, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AT
time     = 1

[State 40, 1]
type = VarSet
trigger1 = Time = 0
sysvar(1) = 0

[State 40, 2]
type = VarSet
trigger1 = command = "holdfwd"
sysvar(1) = 1

[State 40, 3]
type = VarSet
trigger1 = command = "holdback"
sysvar(1) = -1

[State 40, 4]
type = VelSet
trigger1 = AnimTime = 0
x = ifelse(sysvar(1)=0, const(velocity.jump.neu.x), ifelse(sysvar(1)=1, const(velocity.jump.fwd.x), const(velocity.jump.back.x)))
y = const(velocity.jump.y)

[State 40, 5]
type = VelSet
trigger1 = AnimTime = 0
trigger1 = prevstateno = 101 ;RUN_FWD
trigger1 = sysvar(1) = 1
x = const(velocity.runjump.fwd.x)

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; ハイジャンプ / 準備
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 41]
type    = S
physics = S
anim    = 40
ctrl    = 0
sprpriority = 1

[State 41, 無敵]
type     = NotHitBy
trigger1 = 1
value    = ,AT,AP
time     = 1

;-------------------------------------------------[SysVar 処理]
[State 41, 1]
type = VarSet
trigger1  = Time = 0
sysvar(1) = 0

[State 41, 2]
type = VarSet
Trigger1 = !var(59)
trigger1 = command = "holdback"
sysvar(1) = -1

[State 41, 3]
type     = VarSet
Trigger1 = !var(59)
trigger1 = command = "holdfwd"
sysvar(1) = 1

[State 41, AI]
type       = VarSet
TriggerAll = var(59)
TriggerAll = !time
triggerAll = Var(57) = 0
trigger1 = Var(59) >= 1
trigger1 = Var(57) = 0 ;壁コンボではない
trigger1 = BackEdgeBodyDist > 40
Trigger1 = EnemyNear,StateType != L
Trigger1 = EnemyNear,MoveType != H
trigger1 = Random < 300
sysvar(1) = -1

[State 41, AI]
type       = VarSet
TriggerAll = var(59)
TriggerAll = !time
triggerAll = Var(57) = 0
Trigger1   = P2BodyDist X > 80
Trigger2   = P2BodyDist X >= 45 || EnemyNear,StateType != L
Trigger2   = FrontEdgeBodyDist > 60
Trigger3   = (EnemyNear,MoveType = H) || var(58) = [30, 99]
Trigger4   = (PrevStateNo = [300,360])||(PrevStateNo = [500,550])
sysvar(1)  = 1


[State 41, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse((SysVar(1)=1), 4.8, (IfElse((SysVar(1)=-1), -4.8, 0)))
Y = IfElse(SysVar(1)=0, -11.2, -9.5)

[State 41, 5]
type = VelSet
trigger1 = AnimTime = 0
trigger1 = prevstateno = 101
trigger1 = sysvar(1) = 1
x = 5;const(velocity.runjump.fwd.x)-2

;-------------------------------------------------[ステート変更]
[State 41, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
Value    = 42
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;ハイジャンプ中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 42]
Type     = A
MoveType = A 
Physics  = N
ctrl     = 0

;-------------------------------------------------[移動]

[State 42, 重力加速度]
type     = Veladd
trigger1 = 1
y = 0.4

[State 42, 操作可能]
type     = Ctrlset
trigger1 = Time = 1
value    = 1

;-------------------------------------------------[演出]

[State 42, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s100, 1

[State 42, エフェクト]
type     = Helper
trigger1 = !Time
pos      = 0,0
postype  = p1
ID       = 4040
name     = "jamp-Efect"
stateno  = 4040
helpertype = normal
keyctrl  = 0
ownpal   = 1
ontop    = 1
sprpriority = 5

;-------------------------------------------------[system処理]

[State 42, アニメ変更]
Type     = ChangeAnim
Trigger1 = Time = 0
Value    = IfElse((Vel X >0), 42, (IfElse((Vel X <0), 43, 41)))

[State 42, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = 0

[State 42, 行動制御]
Type     = Ctrlset
Trigger1 = Time =20
value    = 1
 
[State 42, 無敵]
type     = NotHitBy
trigger1 = time < 20
value    = ,AP
time     = 1

[State 42, AssertSpecial]
Type     = AssertSpecial
Trigger1 = time < 21
Flag     = NoAirGuard

[State 42, ステート変更]
Type     = ChangeState
Trigger1 = Vel Y > 0
Value    = 51


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 52]
Type = S
Physics = S
velset = 0,0
Anim = 47
ctrl = 1

[State 52, 振り向き]
type = Turn
trigger1 = time = 0
trigger1 = P2dist X < 0

[State 52, 接地]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 効果音]
type = PlaySnd
trigger1 = Time = 0
value = s52,0

[State 52, 操作可能]
type     = Ctrlset
trigger1 = time = 3
value    = 1 

[State 52, ステート変更]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;着地硬直(8F)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 53]
Type = S
Physics = S
velset = 0,0
Anim = 48
ctrl = 0

[State 52, 振り向き]
type = null;Turn
trigger1 = time = 0
trigger1 = P2dist X < 0

[State 52, 接地]
type = PosSet
trigger1 = Time = 0
y = 0

[State 52, 効果音]
type = PlaySnd
trigger1 = Time = 0
value = s52,0

[State 52, ステート変更]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 前方ダッシュ / 準備
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 100]
Type     = S
MoveType = I
Physics  = S
anim     = 100
SprPriority = 1
ctrl     = 0

[State 100, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない
Flag2     = NoAutoTurn	;ターンしない

[State 100, 飛び道具無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 100, ステート変更]
type = ChangeState
trigger1 = AnimTime = 0
value = 101
ctrl = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 前方ダッシュ / 移動中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 101]
Type     = S
MoveType = I
Physics  = S
anim     = 101
VelSet   = 0,0
SprPriority = 1
ctrl     = 0

[State 101, ステート変更];2Aへ
type       = ChangeState
triggerAll = !var(59)
Trigger1   = command  = "a"
Trigger1   = command != "holdfwd"
trigger1   = command  = "holddown"
value      = 400

;-------------------------------------------------[演出]
[State 101, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s100,0

[State 101, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない
Flag2     = NoAutoTurn	;ターンしない

;-------------------------------------------------[速度設定]
[State 101, 速度]
type     = Velset
trigger1 = !time
x = 7.5

[State 101, 速度]
type     = Velset
trigger1 = time > 3
x = 6.75

;-------------------------------------------------[グレイズ処理]

[State -1, 飛び道具無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[エフェクト]

[State 101, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = -4,-37
ownpal   = 1
ontop    = 1

[State 101, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 101, エフェクト]
type     = Helper
trigger1 = !Time
pos      = 38,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

;-------------------------------------[終了へ]

[State 101, ステート変更]
type       = ChangeState
;triggerAll = !var(59)
triggerAll = time > 11
trigger1   = time = 51
Trigger2   = Command != "holdfwd"
value = 102


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 前方ダッシュ  / 停止
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 102]
Type     = S
MoveType = I
Physics  = N
anim     = 102
SprPriority = 1
ctrl     = 0

[State 102, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない

[State 102, 飛び道具無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 102, 振り向き]
type = Turn
trigger1 = !time
trigger1 = P2dist X < 0

;-------------------------------------------------[速度設定]
[State 102, 減速]
type     = VelMul
trigger1 = vel x > 0
;trigger1 = Time%2 = 0
x = 0.93

;--------------------------------------------------[終了へ]

[State 102, ChangeState];0もしくは100
Type     = ChangeState
Trigger1 = AnimTime = 0
Value    = 0 + ((command = "FF") || ((command = "holdx")&&(command = "fwd"))>0)*100
Ctrl     = 1

[State 102, ChangeState];0もしくは105
Type     = ChangeState
Trigger1 = AnimTime = 0
Value    = 0 + ((command = "BB") || ((command = "holdx")&&(command = "back"))>0)*105
Ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 後方ダッシュ / 準備
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 105]
Type     = S
MoveType = I
Physics  = S
anim     = 105
SprPriority = 1
ctrl     = 0

[State 105, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない
Flag2     = NoAutoTurn	;ターンしない

[State 105, 無敵]
type      = Nothitby
Trigger1  = 1
value     = SCA
time      = 1

;-------------------------------------[終了へ]

[State 105, ステート変更]
type     = ChangeState
trigger1 = Time = 6
value    = 106
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 後方ダッシュ / 移動中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 106]
Type     = S
MoveType = I
Physics  = N
anim     = 106
VelSet   = 0,0
SprPriority = -1
ctrl     = 0

[state 106, ステート属性]
type      = StateTypeSet
trigger1  = pos y < 0
statetype = A

[State 106, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない
Flag2     = NoAutoTurn	;ターンしない

;-------------------------------------------------[グレイズ処理]
[State 106, 無敵]   ;完全無敵
type      = Nothitby
Trigger1  = Time < 2
value     = SCA
time      = 2

[State 106, 無敵]   ;飛び道具無敵のみ
Type      = NotHitBy
Trigger1  = Time = [3, 20]
Value     = , AP
Time      = 1

;-------------------------------------------------[速度設定]
[State 106, 速度]
Type     = VelSet
Trigger1 = !time
x = -7.5
y = -3

[State 106, 重力]
type     = Gravity
trigger1 = time > 2

;-------------------------------------------------[演出]

[State 106, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s100, 0

;-------------------------------------------------[エフェクト]

[State 106, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = 10,-45
facing   = -1
ownpal   = 1
ontop    = 1

[State 106, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 106, エフェクト]
type     = Helper
trigger1 = !Time
pos      = -5,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
facing  = -1
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

;-------------------------------------[終了へ]

[State 106, ステート変更]
Type     = ChangeState
trigger1 = time = 28
Trigger2 = Vel Y >  0
Trigger2 = Pos Y >= 0
value    = 107



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 地上 / 後方ダッシュ  / 停止
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 107]
Type     = S
MoveType = I
Physics  = S
anim     = 107
SprPriority = 1
ctrl     = 0

[State 107, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない

[State 107, 振り向き]
type = Turn
trigger1 = !time
trigger1 = P2dist X < 0

;-------------------------------------------------[速度設定]
[State 107, 減速]
type     = VelMul
trigger1 = vel x < 0
x = 0.92

[State 107, 速度]
type     = Velset
trigger1 = 1
Y = 0

[State 107, Y座標]
type     = posset
trigger1 = !time
y = 0

;--------------------------------------------------[終了へ]

[State 107, ChangeState]
Type     = ChangeState
Trigger1 = AnimTime = 0
Value    = 0 + ((command = "BB") || ((command = "holdx")&&((command = "back")||(command = "holdback")))>0)*105
Ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 前方ダッシュ / 準備
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 110]
Type     = A
MoveType = I
Physics  = N
SprPriority = 1
anim     = 110
VelSet   = 0,0
ctrl     = 0

;-------------------------------------------------[グレイズ処理]

[State 110, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[回数制限]
[State 110, 変数管理] ;ダッシュ、飛翔回数
Type     = VarAdd
Trigger1 = !Time
var(5) = -1

;-------------------------------------[終了へ]

[State 110, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 111
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 前方ダッシュ / 移動中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 111]
Type     = A
MoveType = I
Physics  = N
SprPriority = 1
anim     = 111
ctrl     = 1

[State 111, AssertSpecial];特殊な状況
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoAutoTurn	;ターンしない
Flag2    = NoAirGuard

;-------------------------------------------------[グレイズ処理]

[State 111, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[速度]
[State 111, 速度]
type     = Velset
trigger1 = !time
x = 5
y = -3

[State 111, 速度]	;重力加速
type     = Veladd
trigger1 = 1
y = 0.33

;-------------------------------------------------[演出]

[State 111, 効果音]
type     = PlaySnd
trigger1 = !Time
value = s100, 0

[State 111, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = -4,-40
ownpal   = 0
ontop    = 1

[State 111, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 111, エフェクト]
type     = Helper
trigger1 = !Time
pos      = 40,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

;-------------------------------------------------[ステート終了]
[State 111, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value = 52
Ctrl = 1

[State 111, ステート変更]
Type     = ChangeState
Trigger1 = Time > 12
Value    = 112


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 前方ダッシュ / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 112]
Type    = A
PhySics = N
Anim    = 112
SprPriority = 1
Ctrl    = 1

[State 112, AssertSpecial];特殊な状況
Type     = AssertSpecial
Trigger1 = Time < 3
Flag     = NoAirGuard

[State 112]
type = Turn
trigger1 = P2dist X < 0
trigger1 = Time = 5

[State 112, 速度]	;重力加速
type     = Veladd
trigger1 = 1
y = 0.225

;-------------------------------------------------[グレイズ処理]

[State 112, 無敵]
Type     = NotHitBy
Trigger1 = Animelemtime(7) < 0
Value    = , AP
Time     = 1

[State 112, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value = 52
Ctrl = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 後方ダッシュ / 準備
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 115]
Type     = A
MoveType = I
Physics  = N
SprPriority = 1
anim     = 115
VelSet   = 0,0
ctrl     = 0

;-------------------------------------------------[グレイズ処理]

[State 115, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[回数制限]
[State 115, 変数管理] ;ダッシュ、飛翔回数
Type     = VarAdd
Trigger1 = !Time
var(5) = -1

;-------------------------------------[終了へ]

[State 115, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 116
ctrl     = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 後方ダッシュ / 移動中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 116]
Type     = A
MoveType = I
Physics  = N
SprPriority = 1
anim     = 116
ctrl     = 1

[State 116, AssertSpecial];特殊な状況
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoAutoTurn	;ターンしない
Flag2    = NoAirGuard

;-------------------------------------------------[グレイズ処理]

[State 116, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[速度]
[State 116, 速度]
type     = Velset
trigger1 = !time
x = -5
y = -3

[State 116, 速度]	;重力加速
type     = Veladd
trigger1 = 1
y = 0.33

;-------------------------------------------------[演出]

[State 116, 効果音]
type     = PlaySnd
trigger1 = !Time
value = s100, 0

[State 116, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = 10,-45
facing   = -1
ownpal   = 0
ontop    = 1

[State 116, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 116, エフェクト]
type     = Helper
trigger1 = !Time
pos      = -5,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
facing  = -1
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

;-------------------------------------------------[ステート終了]
[State 116, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value = 52
Ctrl = 1

[State 116, ステート変更]
Type     = ChangeState
Trigger1 = Time > 10
Value    = 117


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 後方ダッシュ / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 117]
Type    = A
PhySics = N
Anim    = 117
SprPriority = 1
Ctrl    = 1

[State 117, AssertSpecial];特殊な状況
Type     = AssertSpecial
Trigger1 = Time < 6
Flag     = NoAirGuard

[State 117]
type = Turn
trigger1 = P2dist X < 0
trigger1 = Time = 7

[State 117, 速度]	;重力加速
type     = Veladd
trigger1 = 1
y = 0.225

;-------------------------------------------------[グレイズ処理]

[State 117, 無敵]
Type     = NotHitBy
Trigger1 = Animelemtime(7) < 0
Value    = , AP
Time     = 1

[State 117, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value = 52
Ctrl = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 ガード待機 / 開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 120]
type    = U
physics = U
ctrl    = 1

;--------------------------------[非想天則]

[State 120, 1]
type     = null;ChangeAnim
trigger1 = Time = 0
value    = 120 + (statetype = C) + (statetype = A)*2

;--------------------------------

[State 120, 2]
type = StateTypeSet
trigger1 = Time = 0 && statetype = S
physics = S

[State 120, 3]
type = StateTypeSet
trigger1 = Time = 0 && statetype = C
physics = C

[State 120, 4]
type = StateTypeSet
trigger1 = Time = 0 && statetype = A
physics = A

;-----------------------------------------------------[操作用]

[State 120, Hi to Lo]
type = StateTypeSet
Trigger1 = !var(59)
trigger1 = statetype = S && command = "holddown"
statetype = C
physics = C

[State 120, Lo to Hi]
type = StateTypeSet
Trigger1 = !var(59)
trigger1 = statetype = C && command != "holddown"
statetype = S
physics = S

;-----------------------------------------------------[AI用]

[State 120, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = C
Trigger2   = P2StateType = S
Trigger2   = Var(58) = [50, 99]
Trigger3   = EnemyNear,StateType != A
Trigger3   = EnemyNear,Time > 20
Trigger3   = Var(58) = [0, 70]
statetype  = C
physics    = C

[State 120, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = A
Trigger1   = EnemyNear,Vel Y != 0
Trigger2   = P2StateType = S
Trigger2   = EnemyNear,Time > 10
Trigger2   = Var(58) = [0,70]
statetype  = S
physics    = S

[State 120, AI]
Type       = null;ChangeState
TriggerAll = Var(59) > 0
triggerAll = StateType = S
Trigger1   = !InguardDist
Value      = 20
ctrl       = 1

[State 120, AI]
Type       = ChangeState
TriggerAll = Var(59) > 0
Trigger1   = !InguardDist
Trigger2   = P2BodyDist X < 0
Trigger2   = Var(58) = [30,100]
Value      = 140

;-----------------------------------------------------

[State 120, 5]
type = ChangeState
trigger1 = 1;AnimTime = 0
value = 130 + (statetype = C) + (statetype = A)*2

[State 120, Stop Guarding]
type       = ChangeState
TriggerAll = !var(59)
trigger1   = command != "holdback"
trigger2   = !inguarddist
value      = 140

[State 120, AI]
type       = ChangeState
triggerall = Var(59) >= 1
trigger1   = !InguardDist
trigger1   = P2movetype != A
trigger1   = random <= 500
Value      = 140
IgnoreHitPause = 1






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 立ちガード / STAND GUARD (guarding)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 130]
type    = S
physics = N
ctrl    = 1

[State 130, 1]
type     = null;ChangeAnim
trigger1 = Anim != 130
value    = 130

;--------------------------------[移動用パート]

[State 130, 疑似歩行処理]
type     = AssertSpecial
trigger1 = 1
flag     = nowalk

[State 130, アニメ変更] ;後退アニメ
type     = ChangeAnim
trigger1 = Anim != 21
value    = 21

[State 130, Velset];後退速度
type     = VelSet
trigger1 = 1
x        = const(velocity.walk.back.x)

;--------------------------------[ガード切り替え]

[State 130, Hi to Lo]
type     = ChangeState
Trigger1 = !var(59)
Trigger1 = command = "holddown"
value    = 131

[State 130, AI]
type       = ChangeState
TriggerAll = var(59) >= 1
TriggerAll = EnemyNear,MoveType = A
Trigger1   = P2StateType = C
Trigger2   = P2StateType = S
Trigger2   = Var(58) = [30,100]
value      = 131

;--------------------------------[ガード終了]

[State 130, Stop Guarding]
type     = ChangeState
Trigger1 = !var(59)
value    = IFelse(Command="holdback", 20, 0)  ;0 + (command = "holdback")*20

[State 130, Stop Guarding]
type       = ChangeState
TriggerAll = !var(59)
Trigger1   = command != "holdback"
Trigger2   = !inguarddist
value      = 140

[State 130, AI]
Type       = ChangeState
TriggerAll = var(59)
TriggerAll = P2MoveType != A
Trigger1   = P2BodyDist X < 0
Trigger1   = Var(58) = [0,30]
Value      = 140


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 しゃがみガード / CROUCH GUARD (guarding)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 131]
type    = C
physics = C
ctrl    = 1

[State 131, 1]
type     = null;ChangeAnim
trigger1 = Anim != 131
value    = 131

;--------------------------------[移動用パート]

[State 131, アニメ変更]
type     = ChangeAnim
trigger1 = Anim != [10,11]
trigger1 = !Animtime
trigger2 = Anim = 10
trigger2 = !Animtime
trigger3 = anim = 141
value    = 10 + (Anim = 10) + (anim = 141)

[State 131, ステート移行]
type     = ChangeState
trigger1 = anim != 141&&!var(59)
value    = 11

;--------------------------------[ガード切り替え]

[State 131, Lo to Hi]
type     = ChangeState
Trigger1 = !var(59)
Trigger1 = command != "holddown"
value    = 130

[State 131, AI]
type     = ChangeState
Trigger1 = var(59)
Trigger1 = P2StateType = A
Trigger1 = EnemyNear,Vel Y != 0
value    = 130

;--------------------------------[ガード終了]

[State 131, Stop Guarding]
type       = ChangeState
TriggerAll = !var(59)
Trigger1   = command != "holdback"
Trigger2   = !inguarddist
value      = 140

[State 131, AI]
Type       = ChangeState
TriggerAll = var(59)
TriggerAll = P2MoveType != A
Trigger1   = P2BodyDist X < 0
Trigger1   = Var(58) = [0,30]
Value      = 140
IgnoreHitPause = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 空中ガード / AIR GUARD (guarding)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 132]
type    = A
physics = N
ctrl    = 1

[State 132, 1]
type = null;ChangeAnim
trigger1 = Anim != 132
value = 132

;--------------------------------[移動用パート]

[State 132]
type       = ChangeAnim
triggerall = Vel y > -2
trigger1   = anim = [41,43]
trigger2   = anim = [48,50]
value      = anim + 3
persistent = 0

;-----------------------------------

[State 132, 2]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State 132, 3]
type = VarSet
trigger1 = 1
sysvar(0) = (pos y >= 0) && (vel y > 0)

[State 132, 4]
type = VelSet
trigger1 = sysvar(0)
y = 0

[State 132, 5]
type = PosSet
trigger1 = sysvar(0)
y = 0

[State 132, 6]
type = ChangeState
trigger1 = sysvar(0)
trigger1 = command = "holdback"||var(59)
trigger1 = inguarddist
value = 130

[State 132, 7]
type = ChangeState
trigger1 = sysvar(0)
value = 52

;--------------------------------[ガード終了]

[State 132, Stop Guarding]
type     = ChangeState
Trigger1 = !var(59)
Trigger1 = command != "holdback"
Trigger2 = !inguarddist
value    = 140

[State 132, AI]
Type       = ChangeState
TriggerAll = var(59)
TriggerAll = P2MoveType != A
Trigger1   = P2Dist X < 0
Trigger2   = P2Dist X >= 0
Trigger2   = !InGuardDist
Value      = 140
IgnoreHitPause = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 ガード終了 / GUARD (end)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 140]
type    = U    ;Leave state type unchanged
physics = U    ;Leave physics unchanged
ctrl    = 1

;--------------------------------[移動処理]

[State 140, 1] ;勝手にアニメを変更しない。
type     = null;ChangeAnim
trigger1 = !Time
value    = 140 + (statetype = C) + (statetype = A)*2

[State 140, アニメ変更]
type       = ChangeAnim
triggerall = Vel y > -2
trigger1   = anim = [41,43]
trigger2   = anim = [48,50]
value      = anim + 3
persistent = 0

;-----------------------------------

[State 140, 2]
type = StateTypeSet
trigger1 = Time = 0 && statetype = S
physics = S

[State 140, 3]
type = StateTypeSet
trigger1 = Time = 0 && statetype = C
physics = C

[State 140, 4]
type = StateTypeSet
trigger1 = Time = 0 && statetype = A
physics = A

;--------------------------------[ガード切り替え]

[State 140, Hi to Lo]
type       = StateTypeSet
TriggerAll = Statetype = S
Trigger1   = !var(59)
Trigger1   = command = "holddown"
statetype  = C
physics    = C

[State 140, Lo to Hi]
type       = StateTypeSet
TriggerAll = Statetype = C
Trigger1   = !var(59)
Trigger1   = command != "holddown"
statetype  = S
physics    = S

[State 140, AI]
type       = StateTypeSet
TriggerAll = var(59) >= 1
TriggerAll = StateType != A
Trigger1   = P2StateType = C
Trigger2   = P2StateType = S
Trigger2   = Var(58) = [30, 99]
Trigger3   = EnemyNear,StateType != A
Trigger3   = EnemyNear,Time > 20
Trigger3   = Var(58) = [0, 80]
statetype  = C
physics    = C

[State 140, AI]
type       = StateTypeSet
TriggerAll = var(59) >= 1
TriggerAll = StateType != A
Trigger1   = P2StateType = A
Trigger1   = EnemyNear,Vel Y != 0
Trigger2   = P2StateType = S
Trigger2   = EnemyNear,Time > 10
Trigger2   = Var(58) = [0,60]
statetype  = S
physics    = S


;====================================================================
;     [ガード動作 - 立ち/硬直中]
;====================================================================
; SGUARDHIT (shaking)
[Statedef 150]
type     = S
movetype = H
physics  = N
velset   = 0,0

[State 150, 1]
type     = ChangeAnim
trigger1 = 1
value    = 150

[State 150, 2] ;AI処理
type     = ChangeState
trigger1 = HitShakeOver
value    = 151 + 2*ifelse(Var(59)=0 ,(command = "holddown"), (fvar(38)=1))

;--------------------------------[ガード切り替え]

[State 150, Hi to Lo]
type       = StateTypeSet
TriggerAll = Statetype = S
Trigger1   = !var(59)
Trigger1   = command = "holddown"
statetype  = C
physics    = C

[State 150, Lo to Hi]
type       = StateTypeSet
TriggerAll = Statetype = C
Trigger1   = !var(59)
Trigger1   = command != "holddown"
statetype  = S
physics    = S

[State 150, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = C
Trigger2   = P2StateType = S
Trigger2   = Var(58) = [20, 99]
Trigger3   = EnemyNear,StateType != A
Trigger3   = EnemyNear,Time > 20
Trigger3   = Var(58) = [0, 70]
statetype  = C
physics    = C

[State 150, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = A
Trigger1   = EnemyNear,Vel Y != 0
Trigger2   = P2StateType = S
Trigger2   = EnemyNear,Time > 10
Trigger2   = Var(58) = [0, 60]
statetype  = S
physics    = S

[State 150, 3]
type     = ForceFeedback
trigger1 = !time
waveform = square
time     = 3


;====================================================================
;     [ガード動作 - 立ち/ノックバック]
;====================================================================

; SGUARDHIT2 (knocked back)
[Statedef 151]
type     = S
movetype = H
physics  = S
anim     = 150

;----------------------------------[移動処理]

[State 151, アニメ変更]
type     = ChangeAnim
trigger1 = GetHitVar(ctrltime)-time < 8
value    = 140
elem     = ifelse(GetHitVar(ctrltime)-time > 3, 1, 1)

;-----------------------------------

[State 151, 1]
type     = HitVelSet
trigger1 = !Time
X        = 1

[State 151, 2]
type     = VelSet
trigger1 = Time = GetHitVar(slidetime)
trigger2 = HitOver
X        = 0

[State 151, 3]
type     = CtrlSet
trigger1 = Time = GetHitVar(ctrltime)
value    = 1

;--------------------------------[ガード切り替え]

[State 151, Hi to Lo]
type       = StateTypeSet
TriggerAll = Statetype = S
Trigger1   = !var(59)
Trigger1   = command = "holddown"
statetype  = C
physics    = C

[State 151, Lo to Hi]
type       = StateTypeSet
TriggerAll = Statetype = C
Trigger1   = !var(59)
Trigger1   = command != "holddown"
statetype  = S
physics    = S

[State 151, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = C
Trigger2   = P2StateType = S
Trigger2   = Var(58) = [30, 99]
Trigger3   = EnemyNear,StateType != A
Trigger3   = EnemyNear,Time > 20
Trigger3   = Var(58) = [0, 70]
statetype  = C
physics    = C

[State 151, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = A
Trigger1   = EnemyNear,Vel Y != 0
Trigger2   = P2StateType = S
Trigger2   = EnemyNear,Time > 10
Trigger2   = Var(58) = [0, 60]
statetype  = S
physics    = S

;--------------------------------[終了]
[State 151, 4]
type     = ChangeState
trigger1 = HitOver
value    = 130
ctrl     = 1


;====================================================================
;     [ガード動作 - しゃがみ/硬直]
;====================================================================

; CGUARDHIT (shaking)
[Statedef 152]
type     = C
movetype = H
physics  = N
velset   = 0,0

;--------------------------------[移動処理]

[State 152, アニメ変更]
type     = ChangeAnim
trigger1 = GetHitVar(ctrltime)-time < 8
value    = 141
elem     = ifelse(GetHitVar(ctrltime)-time > 3, 1, 1)

;-----------------------------------

[State 152, 1]
type     = ChangeAnim
trigger1 = 1
value    = 151

;--------------------------------[ガード切り替え]

[State 152, Hi to Lo]
type       = StateTypeSet
TriggerAll = Statetype = S
Trigger1   = !var(59)
Trigger1   = command = "holddown"
statetype  = C
physics    = C

[State 152, Lo to Hi]
type       = StateTypeSet
TriggerAll = Statetype = C
Trigger1   = !var(59)
Trigger1   = command != "holddown"
statetype  = S
physics    = S

[State 152, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = C
Trigger2   = P2StateType = S
Trigger2   = Var(58) = [30, 99]
Trigger3   = EnemyNear,StateType != A
Trigger3   = EnemyNear,Time > 20
Trigger3   = Var(58) = [0, 60]
statetype  = C
physics    = C

[State 152, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = A
Trigger1   = EnemyNear,Vel Y != 0
Trigger2   = P2StateType = S
Trigger2   = EnemyNear,Time > 10
Trigger2   = Var(58) = [0,60]
statetype  = S
physics    = S

;---------------------------------

[State 152, 3]
type     = ChangeState
trigger1 = HitShakeOver
value    = 151 + 2*ifelse(Var(59)=0 ,(command = "holddown"), (fvar(38)=1))

[State 152, 4]
type     = ForceFeedback
trigger1 = !time
waveform = square
time     = 4



;====================================================================
;     [ガード動作 - しゃがみ/ノックバック]
;====================================================================

; CGUARDHIT2 (knocked back)
[Statedef 153]
type     = C
movetype = H
physics  = C
anim     = 151

[State 153, 1]
type     = HitVelSet
trigger1 = !Time
X        = 1

[State 153, 2]
type     = VelSet
trigger1 = Time = GetHitVar(slidetime)
trigger2 = HitOver
x        = 0

[State 153, 3]
type     = CtrlSet
trigger1 = Time = GetHitVar(ctrltime)
value    = 1

;---------------------------------------[ガード切り替え]

[State 153, Hi to Lo]
type       = StateTypeSet
TriggerAll = Statetype = S
Trigger1   = !var(59)
Trigger1   = command = "holddown"
statetype  = C
physics    = C

[State 153, Lo to Hi]
type       = StateTypeSet
TriggerAll = Statetype = C
Trigger1   = !var(59)
Trigger1   = command != "holddown"
statetype  = S
physics    = S

[State 151, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = C
Trigger2   = P2StateType = S
Trigger2   = Var(58) = [50, 99]
Trigger3   = EnemyNear,StateType != A
Trigger3   = EnemyNear,Time > 20
Trigger3   = Var(58) = [0, 50]
statetype  = C
physics    = C

[State 151, AI]
type       = StateTypeSet
TriggerAll = Var(59)
TriggerAll = StateType != A
Trigger1   = P2StateType = A
Trigger1   = EnemyNear,Vel Y != 0
Trigger2   = P2StateType = S
Trigger2   = EnemyNear,Time > 10
Trigger2   = Var(58) = [0,49]
statetype  = S
physics    = S

[State 153, 4]
type     = ChangeState
trigger1 = HitOver
value    = 131
ctrl     = 1



;====================================================================
;     [ガード動作 - 空中/硬直]
;====================================================================
; AGUARDHIT (shaking)
[Statedef 154]
type     = A
movetype = H
physics  = N
velset   = 0,0

[State 154, 1]
type     = ChangeAnim
trigger1 = 1
value    = 152

[State 154, 2]
type     = ChangeState
trigger1 = HitShakeOver
value    = 155 ;AGUARDHIT2

[State 154, 3]
type     = ForceFeedback
trigger1 = !time
waveform = square
time     = 4


;====================================================================
;     [ガード動作 - 空中/ノックバック]
;====================================================================
; AGUARDHIT2 (knocked away)
[Statedef 155]
type     = A
movetype = H
physics  = N
anim     = 152

;-----------------------------------[移動処理]

[State 155, アニメ変更]
type     = ChangeAnim
trigger1 = GetHitVar(ctrltime)-time < 9
value    = 142
elem     = ifelse(GetHitVar(ctrltime)-time > 4, 1, 2)

[State 155, アニメ変更]
type     = ChangeAnim
trigger1 = time = GetHitVar(ctrltime)
value    = 142
elem     = 3

[State 155, アニメ変更]
type     = ChangeState
trigger1 = time = GetHitVar(ctrltime)
value    = 132

;-----------------------------------

[State 155, 1]
type     = HitVelSet
trigger1 = !Time
x = 1
y = 1

[State 155, 2]
type     = VelAdd
trigger1 = 1
Y        = Const(movement.yaccel)

[State 155, 3]
type     = CtrlSet
trigger1 = Time = GetHitVar(ctrltime)
value    = 1

[State 155, 4]
type      = VarSet
trigger1  = 1
sysvar(0) = (pos y >= 0) && (vel y > 0)

[State 155, 5]
type     = VelSet
trigger1 = sysvar(0)
y = 0

[State 155, 6]
type     = PosSet
trigger1 = sysvar(0)
y = 0

[State 155, 6]
type     = ChangeState
trigger1 = sysvar(0)
trigger1 = command = "holdback" || (var(59))
trigger1 = inguarddist
value    = 130

[State 155, 7]
type     = ChangeState
trigger1 = sysvar(0)
value    = 52











;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓
                 飛 翔
;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 左下入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 901]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 901, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = -1

;-------------------------------------------------[グレイズ処理]

[State 901, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 901, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 901, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 225

[State 901, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 901, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 901, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 下入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 902]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 902, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = 1

;-------------------------------------------------[グレイズ処理]

[State 902, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 902, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 902, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 270

[State 902, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 902, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 902, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 右下入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 903]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 903, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = 1

;-------------------------------------------------[グレイズ処理]

[State 903, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 903, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 903, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 315

[State 903, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 903, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 903, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 後入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 904]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 904, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = -1

;-------------------------------------------------[グレイズ処理]

[State 904, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 904, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 904, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 180

[State 904, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 904, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 904, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 前入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 906]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 906, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = 1

;-------------------------------------------------[グレイズ処理]

[State 906, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 906, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 906, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 0

[State 906, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 906, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 906, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 左上入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 907]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 907, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = -1

;-------------------------------------------------[グレイズ処理]

[State 907, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 907, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 907, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 135

[State 907, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 907, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 907, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 上入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 908]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 908, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = 1

;-------------------------------------------------[グレイズ処理]

[State 908, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 908, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 908, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 90

[State 908, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 908, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 908, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	飛翔 / 右上入力開始
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 909]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 900
ctrl      = 0
SprPriority = 1

[State 909, 変数] ;後方入力用
type     = Varset
trigger1 = !time
fvar(18) = 1

;-------------------------------------------------[グレイズ処理]

[State 909, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

[State 909, 効果音]
Type     = PlaySnd
Trigger1 = !Time
Value    = S100,1

;-------------------------------------------------[角度設定]

[State 909, VarSet]    ;初期開始角度設定
Type     = Varset
Trigger1 = !Time
fv = 19
Value = 45

[State 909, AngleSet]   ;表示角度設定
type = AngleSet
Trigger1 = 1
value = fvar(19)

[State 909, AngleDrow]  ;設定反映
type = AngleDraw
trigger1 = animtime = 0

;-------------------------------------------------[ステート終了]

[State 909, ステート変更]
type = ChangeState
trigger1 = animtime = 0
value = 910


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	                         | 飛 翔 共 通 処 理 |
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 910]
Type      = A
MoveType  = I
Physics   = N
velset    = 0,0
anim      = 9999
ctrl      = 0
SprPriority = 1

;-------------------------------------------------[グレイズ処理]

[State 910, 無敵設定]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[本体制御]

[State 910, 変数管理]  ;ダッシュ、飛翔回数 回数制限
Type     = VarAdd
Trigger1 = !Time
var(5)   = -1

;-------------------------------------------------[霊力制御]

[State 910, 変数]  ;霊力消費
Type     = VarAdd
trigger1 = 1
fvar(10) = -8

[State 910, 変数]  ;霊力回復 停止時間
Type     = VarAdd
trigger1 = 1
fvar(12) = 1

;-------------------------------------------------[速度管理]

[State 910, 速度]
Type     = Velset
Trigger1 = 1
X        =  6*Cos(fvar(19)*Pi/180)
Y        = -6*Sin(fvar(19)*Pi/180)

[State 910, 変数]  ;360度設定
type = Varset
Trigger1 = fvar(19) > 359
fvar(19) = 0 

[State 910, 変数]  ;360度設定
type = Varset
Trigger1 = fvar(19) < 0
fvar(19) = 359 


;================================================[旋回パターン]

;(入力方向+180度) ～ (左の値から±180度)

;------------------------[左旋回]

[State 910, 8];上入力
type = Varadd
trigger1 = (command = "holdup")&&(command != "holdfwd")&&(command != "holdback")
trigger1 = (fvar(19) = [0, 89]) || (fvar(19) = [270 , 360])
fvar(19) = 0.6

[State 910, 9];前上入力
type = Varadd
trigger1 = (command = "holdup")&&(command = "holdfwd")
trigger1 = (fvar(19) = [225, 360]) || (fvar(19) = [0 , 44])
fvar(19) = 0.6

[State 910, 7];後上入力
type = Varadd
trigger1 = (command = "holdup")&&(command = "holdback")
trigger1 = (fvar(19) = [315, 360]) ||(fvar(19) = [0,134])
fvar(19) = 0.6

[State 910, 6];前入力
type = Varadd
trigger1 = (command = "holdfwd")&&(command != "holdup")&&(command != "holddown")
trigger1 = fvar(19) = [180, 359]
fvar(19) = 0.6

[State 910, 4];後入力
type = Varadd
trigger1 = (command = "holdback")&&(command != "holdup")&&(command != "holddown")
trigger1 = (fvar(19) = [0, 179])
fvar(19) = 0.6

[State 910, 2];下入力
type = Varadd
trigger1 = (command = "holddown")&&(command != "holdfwd")&&(command != "holdback")
trigger1 = (fvar(19) = [90, 269])
fvar(19) = 0.6

[State 910, 3];前下入力
type = Varadd
trigger1 = (command = "holddown")&&(command = "holdfwd")
trigger1 = (fvar(19) = [135, 314])
fvar(19) = 0.6

[State 910, 8];後下入力
type = Varadd
trigger1 = (command = "holddown")&&(command = "holdback")
trigger1 = (fvar(19) = [45, 225])
fvar(19) = 0.6

;------------------------[右旋回]

[State 910, 8];上入力
type = Varadd
trigger1 = (command = "holdup")&&(command != "holdfwd")&&(command != "holdback")
trigger1 = (fvar(19) = [91, 270])
fvar(19) = -0.6

[State 910, 9];前上入力
type = Varadd
trigger1 = (command = "holdup")&&(command = "holdfwd")
trigger1 = (fvar(19) = [46, 225])
fvar(19) = -0.6

[State 910, 7];後上入力
type = Varadd
trigger1 = (command = "holdup")&&(command = "holdback")
trigger1 = (fvar(19) = [134, 315])
fvar(19) = -0.6

[State 910, 6];前入力
type = Varadd
trigger1 = (command = "holdfwd")&&(command != "holdup")&&(command != "holddown")
trigger1 = fvar(19) = [1, 180]
fvar(19) = -0.6

[State 910, 4];後入力
type = Varadd
trigger1 = (command = "holdback")&&(command != "holdup")&&(command != "holddown")
trigger1 = (fvar(19) = [181, 360])
fvar(19) = -0.6

[State 910, 2];下入力
type = Varadd
trigger1 = (command = "holddown")&&(command != "holdfwd")&&(command != "holdback")
trigger1 = (fvar(19) = [0, 89]) || (fvar(19) = [271 , 360])
fvar(19) = -0.6

[State 910, 3];前下入力
type = Varadd
trigger1 = (command = "holddown")&&(command = "holdfwd")
trigger1 = (fvar(19) = [0, 134]) || (fvar(19) = [316 , 360])
fvar(19) = -0.6

[State 910, 8];後下入力
type = Varadd
trigger1 = (command = "holddown")&&(command = "holdback")
trigger1 = (fvar(19) = [0,45]) || (fvar(19) = [225 , 360])
fvar(19) = -0.6

;-------------------------------------------------[エフェクト]

[State 910, エフェクト]
type        = Helper
trigger1    = time%6 = 0
pos         = ceil(50*cos(fvar(19)*pi/180)), -40-Floor(50*sin(fvar(19)*pi/180))
postype     = P1
ID          = 4900
name        = "dash-effect"
sprpriority = 9
stateno     = 4900
helpertype  = normal
keyctrl     = 0
ownpal      = 1
ontop       = 1

[State 910, 本体ヘルパー表示] ;飛ぶ美鈴
type        = Helper
trigger1    = numHelper(4950) = 0
pos         = 0,-45
postype     = P1
ID          = 4950
name        = "Flying-Meirin"
sprpriority = 4
stateno     = 4950
helpertype  = normal
keyctrl     = 0
ownpal      = 1

;-------------------------------------------------[ステート終了]

[State 910, ChangeState]
Type       = ChangeState
TriggerAll = prevstateno !=[1800,1810]		;回避結界
Trigger1   = !var(59)
Trigger1   = time >= 15
Trigger1   = Command != "holdx" 
Trigger2   = pos y >= 0
Trigger3   = Fvar(10) <= 0
Value = 915
Ctrl = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 終了
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 915]
Type      = A
MoveType  = I
Physics   = N
Anim      = 915
ctrl      = 1

;----------------------------------[反転処理]
[State a]
type       = Turn
triggerall = P2dist x < 0
trigger1   = time = 0

[State a]
type       = ChangeAnim
triggerall = P2dist x < 0
trigger1   = (time = 0) && (Anim!=916)
value      = 916

;----------------------------------

[State 915, 重力加速度]
type     = Veladd
trigger1 = 1
y        = 0.3

[State 915, アニメ変更]
Type       = ChangeAnim
TriggerAll = !Time
TriggerAll = Anim != 916
Trigger1   = fvar(19) = [90,270]
Trigger2   = P2dist X < -5 
Value    = 916

[State 915, ステート変更]
Type     = ChangeState
Trigger1 = Pos Y >= 0
Value    = 52
Ctrl     =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 飛翔 / 着地硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 920]
Type    = S
Physics = S
velset  = 0, 0
Anim    = 920
ctrl    = 0

[State 920, 行動可能]
type     = CtrlSet
trigger1 = Time = 13
value    = 1

[State 920, 接地]
type     = PosSet
trigger1 = Time = 0
Y        = 0

[State 920, 効果音]
type     = PlaySnd
trigger1 = Time = 0
value    = s52,0

[State 920, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1



;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓
                 回 避 結 界
;〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓〓

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	回避結界・開始パート
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 950]
Type     = U
MoveType = I
Physics  = N

[state 950, 操作受付]
type     = ctrlset
trigger1 = 1
value    = 0

[State 950, 赤色エフェクト]
Type        = Helper
TriggerAll  = NumHelper(8700) = 0
Trigger1    = !Time
Pos         = 0, -45
PosType     = P1
Ownpal      = 1
SprPriority = 4
bindtime    = -1
ID          = 8700
StateNo     = 8700
Name        = "red-ring"
IgnoreHitPause = 1
Persistent  = 1

[State 950, 効果音]
type     = PlaySnd
trigger1 = !time
value    = s3, 2

[State 950, 無敵]
Type     = NotHitBy
Trigger1 = !Time
Value    = SCA
Time     = 30

;-----------------------------------[変数設定]

[state 950, 霊球バースト] ;霊力割れ変数
type     = Varset
trigger1 = !time
fv       = 11
value    = ((220*floor(fvar(11)/220) ) - 220)

[state 950, 霊球バースト] ;霊力消費
type     = Varset
trigger1 = !time
fv       = 10
value    = ((220*floor(fvar(11)/220) ) - 220+220)

;-----------------------------------[ステート変更]

;入力は上下が逆になる

[State 950, ステート移行] ;正面
Type     = ChangeState
Trigger1 = time >= 0
Trigger1 = Statetype != A
trigger1 = Command = "holdfwd"
Value    = 951

[State 950, ステート移行] ;真上
Type     = ChangeState
Trigger1 = time >= 0
Trigger1 = Statetype != A
trigger1 = Command  = "holddown"
trigger1 = Command != "holdback"
Value    = 952

[State 950, ステート移行] ;後上
Type     = ChangeState
Trigger1 = time >= 0
Trigger1 = Statetype != A
trigger1 = (Command = "holddown")&&(Command = "holdback")
Value    = 954

[State 950, ステート移行] ;後
Type     = ChangeState
Trigger1 = time >= 0
Trigger1 = Statetype != A
trigger1 = Command = "holdback"
Value    = 953

[State 950, ステート変更] ;未入力時
Type     = ChangeState
Trigger1 = time >= 0
Trigger1 = Statetype != A
Value    = 953

;----------------------------------[空中版]

[State 950, ステート変更] ;正面
Type     = ChangeState
Trigger1 = time >= 0
Trigger1 = Statetype = A
trigger1 = Command = "holdfwd"
Value    = 955

[State 950, ステート変更] ;後方
Type     = ChangeState
Trigger1 = time >= 0
Trigger1 = Statetype = A
Value    = 956


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界 / 前方
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 951]
Type     = S
MoveType = I
Physics  = S
anim     = 101
VelSet   = 0,0
SprPriority = 1
ctrl     = 0

;-------------------------------------------------[演出]
[State 951, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s100,0

[State 951, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない
Flag2     = NoAutoTurn	;ターンしない

;-------------------------------------------------[速度設定]

[State 951, 速度]
type     = Velset
trigger1 = !time
x = 7.5

[State 951, 速度]
type     = Velset
trigger1 = time > 2
x = 6.75

;-------------------------------------------------[グレイズ処理]

[State -1, プレイヤー接触判定]
Type     = PlayerPush
Trigger1 = time < 20
Value    = 0

[State -1, 飛び道具無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[エフェクト]

[State 951, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = -4,-37
ownpal   = 0
ontop    = 1

[State 951, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 951, エフェクト]
type     = Helper
trigger1 = !Time
pos      = 38,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5


;-------------------------------------[終了へ]

[State 951, ステート変更]
type       = ChangeState
;triggerAll = !var(59)
triggerAll = time > 11
trigger1   = time = 30
value = 102


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界 / 真上
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 952]
type    = S
physics = S
anim    = 40
ctrl    = 0
sprpriority = 1

[State 952, VelSet]
Type     = VelSet
Trigger1 = AnimTime = 0
X = 0
Y = -11

[State 952, 飛び道具無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[ステート変更]
[State 952, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
Value    = 42
Ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界 / 後方
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 953]
Type     = S
MoveType = I
Physics  = N
anim     = 106
VelSet   = 0,0
SprPriority = -1
ctrl     = 0

[state 953, ステート属性]
type      = StateTypeSet
trigger1  = pos y < 0
statetype = A

[State 953, AssertSpecial];特殊な状況
Type      = AssertSpecial
Trigger1  = 1
Flag      = NoWalk		;歩けない
Flag2     = NoAutoTurn	;ターンしない

;-------------------------------------------------[グレイズ処理]
[State 953, 無敵]   ;完全無敵
type      = Nothitby
Trigger1  = Time < 30
value     = SCA
time      = 1

[State 953, 無敵]   ;飛び道具無敵のみ
Type      = NotHitBy
Trigger1  = Time >= 30
Value     = , AP
Time      = 1

;-------------------------------------------------[速度設定]
[State 953, 速度]
Type     = VelSet
Trigger1 = !time
x = -6.8
y = -3

[State 953, 重力]
type     = Gravity
trigger1 = time > 2

;-------------------------------------------------[演出]

[State 953, 効果音]
type     = PlaySnd
trigger1 = !Time
value    = s100, 0

;-------------------------------------------------[エフェクト]

[State 953, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = 10,-45
facing   = -1
ownpal   = 0
ontop    = 1

[State 953, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 953, エフェクト]
type     = Helper
trigger1 = !Time
pos      = -5,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
facing  = -1
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5


;-------------------------------------[終了へ]

[State 953, ステート変更]
Type     = ChangeState
trigger1 = time = 28
Trigger2 = Vel Y >  0
Trigger2 = Pos Y >= 0
value    = 107



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界 / 後上
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 954]
type    = S
physics = S
anim    = 40
ctrl    = 0
sprpriority = 1

[State 954, VelSet]
Type     = VelSet
Trigger1 = AnimTime = 0
X = -4.8
Y = -9.5

[State 954, 飛び道具無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP, AT
Time     = 1

;-------------------------------------------------[ステート変更]
[State 954, ステート変更]
type     = ChangeState
trigger1 = AnimTime = 0
Value    = 42
Ctrl     = 0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界 / 空中 / 前方
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 955]
Type     = A
MoveType = I
Physics  = N
SprPriority = 1
anim     = 111
ctrl     = 1

;-------------------------------------------------[グレイズ処理]
[State 955, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[速度]
[State 955, 速度]
type     = Velset
trigger1 = !time
x = 5
y = -3

[State 955, 速度]	;重力加速
type     = Veladd
trigger1 = 1
y = 0.33

;-------------------------------------------------[演出]

[State 955, 効果音]
type     = PlaySnd
trigger1 = !Time
value = s100, 0

[State 955, AssertSpecial];特殊な状況
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoAutoTurn	;ターンしない


[State 955, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = -4,-40
ownpal   = 0
ontop    = 1

[State 955, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 955, エフェクト]
type     = Helper
trigger1 = !Time
pos      = 40,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5


;-------------------------------------------------[ステート終了]
[State 955, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value = 52
Ctrl = 1

[State 955, ステート変更]
Type     = ChangeState
Trigger1 = Time > 12
Value    = 112


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界 / 空中 / 後方
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 956]
Type     = A
MoveType = I
Physics  = N
SprPriority = 1
anim     = 116
ctrl     = 1

;-------------------------------------------------[グレイズ処理]
[State 956, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = , AP
Time     = 1

;-------------------------------------------------[速度]
[State 956, 速度]
type     = Velset
trigger1 = !time
x = -5
y = -3

[State 956, 速度]	;重力加速
type     = Veladd
trigger1 = 1
y = 0.33

;-------------------------------------------------[演出]
[State 956, 効果音]
type     = PlaySnd
trigger1 = !Time
value = s100, 0

[State 956, AssertSpecial];特殊な状況
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoAutoTurn	;ターンしない

[State 956, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4100
ID       = 100
sprpriority = 5
postype  = p1
pos      = 10,-45
facing   = -1
ownpal   = 0
ontop    = 1

[State 956, エフェクト]
type     = Helper
trigger1 = Time%3 = 0
trigger1 = random = [0,550]
pos      = 0,0
postype  = p1
ID       = 100
name     = "Dash-Efect"
stateno    = 4101
helpertype = normal
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

[State 956, エフェクト]
type     = Helper
trigger1 = !Time
pos      = -5,-42
postype  = p1
ID       = 4102
name     = "Dash-Efect"
stateno    = 4102
helpertype = normal
facing  = -1
keyctrl = 0
ownpal  = 1
ontop   = 1
sprpriority = 5

;-------------------------------------------------[ステート終了]
[State 956, 着地終了]
Type     = ChangeState
Trigger1 = (Vel Y > 0) && (pos y >= 0)
Value = 52
Ctrl = 1

[State 956, ステート変更]
Type     = ChangeState
Trigger1 = Time > 12
Value    = 117




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; ダウンして倒れている
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 5110]
type     = L
movetype = H
physics  = N

[State 5110, 効果音]  ;ドサッ
type            = PlaySnd
trigger1       = Time = 1
value          = 52, 1
Persistent     = 0
IgnoreHitPause = 1

[State 5110]
type     = FallenvShake
trigger1 = time = 0

[State 5110]
type       = Changeanim
persistent = 0
trigger1   = Selfanimexist(5110 + (anim % 10))
trigger1   = anim = [5081,5089]
value      = 5110 + (anim % 10)

[State 5110] 
type       = Changeanim
triggerall = time = 0
triggerall = anim != [5110,5119] ;Not already changed anim
trigger1   = anim != [5161,5169]
trigger2   = !Selfanimexist(5170 + (anim % 10))
value      = 5170

[State 5110] 
type       = Changeanim
triggerall = time = 0
triggerall = anim != [5110,5119] ;Not already changed anim
trigger1   = anim = [5161,5169]
trigger1   = Selfanimexist(5170 + (anim % 10))
value      = 5170 + (anim % 10)

[State 5110]
type     = HitFallDamage
trigger1 = time = 0

[State 5110]
type     = posset
trigger1 = time = 0
y        = 0

[State 5110]
type      = varset
trigger1  = time = 0
trigger1  = GetHitvar(fall.yvel) != 0
sysvar(1) = floor(vel y)

[State 5110]
type     = velset
trigger1 = time = 0
y        = 0

[State 5110] 
type       = Changeanim
persistent = 0
triggerall = anim = [5171,5179]
triggerall = Selfanimexist(5110 + (anim % 10))
trigger1   = Animtime = 0
trigger2   = Sysvar(0) ;Sysvar(0) = 1 avoids hit ground anim
value      = 5110 + (anim % 10)

[State 5110] 
type       = Changeanim
persistent = 0
triggerall = anim != [5111,5119]
trigger1   = Animtime = 0
trigger2   = Sysvar(0) ;Sysvar(0) = 1 avoids hit ground frame
value      = 5110

[State 5110] 
type       = Changestate
triggerall = !alive
trigger1   = Animtime = 0
trigger2   = Sysvar(0) ;Sysvar(0) = 1 avoids hit ground frame
trigger3   = anim = [5110,5119]
value      = 5150

[State 5110]
type      = varset
trigger1  = Sysvar(0)
trigger1  = time = 0
sysvar(0) = 0

[State 5110] 
type     = Velmul
trigger1 = 1
x        = 0.85

[State 5110]
type     = ForceFeedback
trigger1 = alive
trigger1 = time = 0
time     = 8
ampl     = 240
waveform = sine

[State 5110]
type     = ForceFeedback
trigger1 = !alive
trigger1 = time = 0
ampl     = 200, 7, -.467
time     = 30
waveform = sine



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 移動起き上がり (前方)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 5130]
type     = L
movetype = I
physics  = N

;-------------------------------------------------[演出]

[State 5130]
type       = Changeanim
trigger1   = Anim != 5130
trigger1   = !time
value      = 5130

[State 5130]
type     = velset
trigger1 = time = 0
x        = 0

[State 5130]
type     = NotHitBy
trigger1 = 1
value    = SCA
ignorehitpause = 1

[State 5130]
type     = Playerpush
trigger1 = Animelemtime(12) < 0 
value    = 0

[State 5130]
type     = velset
trigger1 = Animelem = 4
X        =  7.5
Y        = -2

[State 5130]
type     = veladd
trigger1 = Pos Y < 0
Y        = 0.25

[State 5130]
type     = velset
trigger1 = Animelem = 12
x        = 0
y        = 0

[State 5130]
type     = posset
trigger1 = Animelemtime(12) >= 0
y        = 0

[State 5130]
type     = HitFallset
trigger1 = Animtime = 0
value    = 1

[State 5130]
type           = NotHitBy
trigger1       = Animtime = 0
value          =  , NT,ST,HT
time           = 12
ignorehitpause = 1

[State 5130]
type     = CtrlSet
trigger1 = Time = 44
value    = 1

[State 5130]
type     = Changestate
trigger1 = Animtime = 0
value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 移動起き上がり (後方)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 5135]
type     = L
movetype = I
physics  = N

;-------------------------------------------------[演出]

[State 5135]
type       = Changeanim
trigger1   = Anim != 5135
trigger1   = !time
value      = 5135

[State 5135]
type     = velset
trigger1 = time = 0
x        = 0

[State 5135]
type     = NotHitBy
trigger1 = 1
value    = SCA
ignorehitpause = 1

[State 5135]
type     = Playerpush
trigger1 = Animelemtime(12) < 0 
value    = 0

[State 5135]
type     = velset
trigger1 = Animelem = 4
X        = -7.5
Y        = -2

[State 5135]
type     = veladd
trigger1 = Pos Y < 0
Y        = 0.25

[State 5135]
type     = velset
trigger1 = Animelem = 10
x        = 0
y        = 0

[State 5135]
type     = posset
trigger1 = Animelemtime(10) >= 0
y        = 0

[State 5135]
type     = HitFallset
trigger1 = Animtime = 0
value    = 1

[State 5135]
type           = NotHitBy
trigger1       = Animtime = 0
value          =  , NT,ST,HT
time           = 12
ignorehitpause = 1

[State 5135]
type     = CtrlSet
trigger1 = Time = 44
value    = 1

[State 5135]
type     = Changestate
trigger1 = Animtime = 0
value    = 0
ctrl     = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中 / 受け身 
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 5210]
type    = A
movetype= I
physics = N
anim    = 5210
ctrl    = 0
VelSet  = 0

[State 5210, 0]
type     = PalFX
trigger1 = !time
time     = 4
add      = 128,128,128

[State 5210, 1]
type     = PosFreeze
trigger1 = !Time
value    = 4

[State 5210, 2] ;Turn if not facing opponent
type     = Turn
trigger1 = Time = 0
trigger1 = p2dist X < -20

;-------------------------------------------------[移動]

[State 5210, アニメ変更]
type       = ChangeAnim
trigger1   = Time = 3
value      = ifelse(command="holdback", 5211, 5210)
persistent = 0

[State 5210, 前後移動]
type     = Velset
trigger1 = Time = 3
x        = ifelse(command="holdback", -3.5, 3.5)
y        = -5.5

[State 5210, 重力]
type     = veladd
trigger1 = time > 3
Y        = 0.42

;-------------------------------------------------[無敵処理]
[State 5210, 3]
type = NotHitBy
trigger1 = !Time
value = SCA
time = 15

[State 5210, 4]
type = CtrlSet
trigger1 = Time = 15
value = 1

[State 5210, 5] ;Land on ground
type = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value = 52 ;JUMP_LAND
ctrl = 1

;================================================================================

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手 / ガードクラッシュ開始 
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 8000]
type     = U
movetype = H
physics  = N
velset   = 0, 0
ctrl     = 0
sprpriority = 1

[State 8000, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 8000, 無敵]
type     = NotHitBy
trigger1 = 1
value    = SCA
time     = 1

[State 8000, ステート変更] ;地上
type = ChangeState
trigger1 = Time = 1
trigger1 = StateType != A
value    = 8001
ctrl     = 0

[State 8000, ステート変更] ;空中
type = ChangeState
trigger1 = Time = 1
trigger1 = StateType =  A
value    = 8002
ctrl     = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手 / 地上ガードクラッシュ 
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 8001]
type     = S
movetype = H
physics  = S
velset   = 0,0
ctrl     = 0
sprpriority = 1

[State 8001, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 8001, アニメ変更]
type     = ChangeAnim
trigger1 = !time
trigger1 = SelfAnimExist(5300)
value    = 5300

[State 8001, アニメ変更]
type     = ChangeAnim2
trigger1 = !time
trigger1 = !SelfAnimExist(5300)
value    = 5310

[state 8001, ステート復帰]
type = selfstate
trigger1 = time = 50
value = 0
ctrl = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手 / 空中ガードクラッシュ 
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[Statedef 8002]
type     = A
movetype = H
physics  = N
ctrl     = 0
sprpriority = 1

[State 8002, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 8002, 相手アニメ変更]
Type     = ChangeAnim2
Trigger1 = !Time
Value    = 5315

;---------------------------[速度設定]

[State 8002, 速度]
Type     = velset
trigger1 = !time
X        = -2
Y        = -4

[State 8002, 速度]
Type     = veladd
trigger1 = 1
Y        = 0.255

[State 8002, ステート復帰]  ;着地
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value    = 5100



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 床バウンドやられ / 硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8030]
Type     = A
MoveType = H
Physics  = N
Anim     = 5030
Ctrl     = 0
VelSet   = 0, 0

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8030, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 8030]
type     = VelSet
trigger1 = 1
X = 0
Y = 0

[State 8030, アニメ変更]
Type     = ChangeAnim
Trigger1 = Time > 0
Value    = Anim

[State 8030, ステート変更]
Type     = ChangeState
Trigger1 = HitShakeOver
Value    = 8031


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 床バウンドやられ / 吹き飛び
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8031]
Type     = A
MoveType = H
Physics  = N
Anim     = IfElse(SelfAnimExist(5035), 5035, 5050)

[State 8031, アニメ変更]
Type     = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value    = 5050

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------[速度処理]

[State 8031, HitVelSet]
Type     = HitVelSet
Trigger1 = Time = 0
X        = 1
Y        = 1

[State 8031, 速度]  ;Y加速度
Type     = VelAdd
Trigger1 = 1
Y        = Ifelse(GetHitVar(YAccel)!=0 , GetHitVar(YAccel), 0.4)

;------------------------------------------[ステート変更]

[State 8031, ステート復帰]  ;バウンドへ
Type     = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value    = 8032

[State 8031, ステート変更]  ;異常時
Type       = SelfState
TriggerAll = Time > 0
Trigger1   = Time > 100
Value      = 5050


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 床バウンドやられ / 床に激突
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8032]
Type     = A
MoveType = H
Physics  = N
Anim     = 5100

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8032, アニメ変更]
Type     = ChangeAnim
Trigger1 = !Time
Value    = 5100

[State 8032, 速度]
Type     = VelSet
Trigger1 = !Time
Y        = 0

[State 8032, 座標固定]
Type     = PosFreeze
Trigger1 = 1

[State 8032, 画面振動]
type     = EnvShake
trigger1 = !time
time     = 10
ampl     = -6
freq     = 120
phase    = 120

[State 8032, ステート変更]
type     = ChangeState
trigger1 = Time = 2
value    = 8033


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 床バウンドやられ / 床バウンド後
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 8033]
Type     = A
MoveType = H
Physics  = N

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8033, 相手アニメ変更]
Type     = ChangeAnim2
Trigger1 = Time = 2
Value    = 8040

[state 8033, 速度]
type     = velset
trigger1 = !time
Trigger1 = GetHitvar(Hittime) <= 24 ;攻撃レベル3のカウンター以下
X        = -3
Y        = -6

[state 8033, 速度]
type     = velset
trigger1 = !time
Trigger1 = GetHitvar(Hittime) > 24 ;攻撃レベル3のカウンター
X        = -8
Y        = -8

[state 8033, 速度]
type     = velset
trigger1 = !time
Trigger1 = GetHitvar(xvel) = 0 ;玉手箱・幻想狂想穴から
X        = 0
Y        = -7

[state 8033, 速度]
type     = veladd
Trigger1 = GetHitvar(xvel) != 0
trigger1 = time >= 4
Y        = 0.4

[state 8033, 速度]
type     = veladd
Trigger1 = GetHitvar(xvel) = 0
trigger1 = time >= 4
Y        = 0.25

[State 8033, 接触判定]
type     = playerpush
Trigger1 = Time < 10
value    = 0

[State 8033, Offset]  ;自分をずらして表示
Type     = Offset
Trigger1 = pos Y <= 5
Y        = Const(Size.Mid.Pos.Y)

[State 8033, 角度設定]
type     = Angleadd
trigger1 = time
value    = 30

[State 8033, 角度設定]
type     = Angleset
trigger1 = pos y> 10
trigger1 = Vel y> 0
value    = 0

[State 8033, 設定反映]
type     = AngleDraw
trigger1 = 1

;------------------------------------------[ステート変更]

[State 8033, ステート復帰]  ;着地
Type = SelfState
Trigger1 = Vel Y > 0 && Pos Y >= 0
Value    = 5100

[State 8033, ステート復帰]  ;地上復帰
Type       = SelfState
TriggerAll = Pos Y >= -20 && Vel Y > 0
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = Command = "recovery"
Value      = 5200

[State 8033, ステート復帰]  ;空中復帰
Type       = SelfState
TriggerAll = Vel Y > -1
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = (Command = "recovery")
Value      = 5210



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 壁バウンドやられ（回転）/ 硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8040]
Type     = A
MoveType = H
Physics  = N
Anim     = 5030
Ctrl     = 0
VelSet   = 0, 0

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8040, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 8020]
type     = VelSet
trigger1 = 1
X = 0
Y = 0

[State 8040, アニメ変更]
Type     = ChangeAnim
Trigger1 = Time > 0
Value    = Anim

[State 8040, ステート変更]
Type     = ChangeState
Trigger1 = HitShakeOver
Value    = 8041


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 壁バウンドやられ（回転）/ 吹き飛び
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8041]
Type     = A
MoveType = H
Physics  = N
Anim     = IfElse(SelfAnimExist(5035), 5035, 5050)

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8041, アニメ変更]
Type     = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value    = 5050

;------------------------------------------[速度処理]

[State 8041, HitVelSet]
Type     = HitVelSet
Trigger1 = Time = 0
X        = 1
Y        = 1

[State 8041, 速度]  ;Y加速度
Type     = VelAdd
Trigger1 = 1
Y        = Ifelse(GetHitVar(YAccel)!=0 , GetHitVar(YAccel), 0.4)

;------------------------------------------[ステート変更]

[State 8041, ステート復帰]  ;着地
Type     = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value    = 5100

[State 8041, ステート変更]  ;壁に衝突
Type       = ChangeState
TriggerAll = Time > 0
Trigger1   = (Vel X >0) && (FrontEdgeBodyDist < 3)
Trigger2   = (Vel X <0) && (BackEdgeBodyDist  < 3)
Value      = 8042


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 壁バウンドやられ（回転）/ 壁バウンド中
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8042]
Type     = A
MoveType = H
Physics  = N
Anim     = 5030

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8042, アニメ変更]
Type     = ChangeAnim
Trigger1 = !Time
Value    = 5030

[State 8042, 速度]
Type     = VelSet
Trigger1 = !Time
Y        = 0

[State 8042, 座標固定]
Type     = PosFreeze
Trigger1 = 1

[State 8042, 画面振動]
type     = EnvShake
trigger1 = !time
time     = 10
ampl     = -6
freq     = 120
phase    = 120

[State 8042, ステート変更]
type     = ChangeState
trigger1 = Time = 5
value    = 8043


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 壁バウンドやられ（回転）/ 壁バウンド後
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8043]
Type     = A
MoveType = H
Physics  = N

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8043, 振り向き]
Type     = Turn
Trigger1 = !Time
Trigger1 = FrontEdgeBodyDist > BackEdgeBodyDist

[State 8043, Offset]  ;自分をずらして表示
Type     = Offset
Trigger1 = pos Y <= -2
Y        = -40;Const(Size.Mid.Pos.Y)

[State 8043, 相手アニメ変更]
Type     = ChangeAnim2
Trigger1 = Time = 2
Value    = 8040

[State 8043, 速度]
Type     = VelSet
Trigger1 = Time = 2
X        = -1.5
Y        = -5

[State 8043, 角度設定]
type     = Angleadd
trigger1 = time
value    = 40

[State 8043, 角度設定]
type     = Angleset
trigger1 = pos y> 10
trigger1 = Vel y> 0
value    = 0

[State 8043, 設定反映]
type     = AngleDraw
trigger1 = 1

;-----------------------------------------[ここから毎フレーム処理]

[State 8043, VelAdd]
Type     = VelAdd
Trigger1 = Time > 2
Y        = 0.25;GetHitVar(YAccel)

;------------------------------------------[ステート変更]

[State 8043, ステート復帰]  ;着地
Type = SelfState
Trigger1 = Vel Y > 0 && Pos Y >= 0
Value    = 5100

[State 8043, ステート復帰]  ;地上復帰
Type       = SelfState
TriggerAll = Pos Y >= -20 && Vel Y > 0
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = Command = "recovery"
Value      = 5200

[State 8043, ステート復帰]  ;空中復帰
Type       = SelfState
TriggerAll = Vel Y > -1
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = (Command = "recovery")
Value      = 5210




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 壁バウンドやられ(崩れ落ち) / 硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8050]
Type     = A
MoveType = H
Physics  = N
Anim     = 5030
Ctrl     = 0
VelSet   = 0, 0

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8050, 0] ;ヘルパー対策
type     = DestroySelf
trigger1 = ishelper

[State 8020]
type     = VelSet
trigger1 = 1
X = 0
Y = 0

[State 8050, アニメ変更]
Type     = ChangeAnim
Trigger1 = Time > 0
Value    = Anim

[State 8050, ステート変更]
Type     = ChangeState
Trigger1 = HitShakeOver
Value    = 8051


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 壁バウンドやられ（崩れ落ち）/ 吹き飛び
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8051]
Type     = A
MoveType = H
Physics  = N
Anim     = IfElse(SelfAnimExist(5035), 5035, 5050)

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8051, アニメ変更]
Type     = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value    = 5050

;------------------------------------------[速度処理]

[State 8051, HitVelSet]
Type     = HitVelSet
Trigger1 = Time = 0
X        = 1
Y        = 1

[State 8051, 速度]  ;Y加速度
Type     = VelAdd
Trigger1 = 1
Y        = Ifelse(GetHitVar(YAccel)!=0 , GetHitVar(YAccel), 0.5)

;------------------------------------------[ステート変更]

[State 8051, ステート復帰]  ;着地
Type     = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value    = 5100

[State 8051, ステート変更]  ;壁に衝突
Type       = ChangeState
TriggerAll = Time > 0
Trigger1   = (Vel X >0) && (FrontEdgeBodyDist < 3)
Trigger2   = (Vel X <0) && (BackEdgeBodyDist  < 3)
Value      = 8052


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手]壁バウンドやられ（崩れ落ち）　壁に激突
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8052]
Type     = A
MoveType = H
Physics  = N
Anim     = 5030

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8052, アニメ変更]
Type     = ChangeAnim
Trigger1 = !Time
Value    = 5030

[State 8052, 速度]
Type     = VelSet
Trigger1 = !Time
Y        = 0

[State 8052, 座標固定]
Type     = PosFreeze
Trigger1 = 1

[State 8052, 画面振動]
type     = EnvShake
trigger1 = !time
time     = 10
ampl     = -6
freq     = 120
phase    = 120

[State 8052, ステート変更]
type     = ChangeState
trigger1 = Time = 5
value    = 8053


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 壁バウンドやられ（崩れ落ち）/ 壁バウンド後
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 8053]
Type     = A
MoveType = H
Physics  = N

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8053, 振り向き]
Type     = Turn
Trigger1 = !Time

[State 8053, アニメ変更]
Type     = ChangeAnim
Trigger1 = Time = 2
Value    = 5050

[state 8053, 速度]
type     = velset
trigger1 = !time
X        = -2.5
Y        = -1.5

[state 8053, 速度]
type     = veladd
trigger1 = time > 0
Y        = 0.25

;------------------------------------------[ステート変更]

[State 8053, ステート復帰]  ;着地
Type = SelfState
Trigger1 = Vel Y > 0 && Pos Y >= 0
Value    = 5100

[State 8053, ステート復帰]  ;地上復帰
Type       = SelfState
TriggerAll = Pos Y >= -20 && Vel Y > 0
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = Command = "recovery"
Value      = 5200

[State 8053, ステート復帰]  ;空中復帰
Type       = SelfState
TriggerAll = Vel Y > -1
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = (Command = "recovery")
Value      = 5210



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	[相手] 回転やられ / 打ち上げ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 8060]
type     = A
movetype = H
physics  = N

;------------------------------------------[Limit処理]

[State a, 無敵];Limit制御
type     = NotHitBy
trigger1 = GetHitVar(fall.recovertime) >= 6000
value    = SCA
time     = 1

;------------------------------------------

[State 8060, 接触判定]
type     = playerpush
Trigger1 = Time < 10
value    = 0

[State 8060, HitVelSet]
Type     = HitVelSet
Trigger1 = !time
X        = 1
Y        = 1

[State 8060, 速度]
type     = VelAdd
trigger1 = 1
y        = Ifelse(GetHitVar(YAccel)!=0 , GetHitVar(YAccel), 0.5)

[State 8060, 相手アニメ変更]
Type     = ChangeAnim2
Trigger1 = Time = 2
Value    = 8040

[State 8060, Offset]  ;自分をずらして表示
Type     = Offset
Trigger1 = pos Y <= 5
Y        = Const(Size.Mid.Pos.Y)

[State 8060, 角度設定]
type     = Angleadd
trigger1 = time
value    = 30

[State 8060, 角度設定]
type     = Angleset
trigger1 = pos y> 10
trigger1 = Vel y> 0
value    = 0

[State 8060, 設定反映]
type     = AngleDraw
trigger1 = 1

;------------------------------------------[ステート変更]

[State 8060, ステート復帰]  ;地上復帰
Type       = SelfState
TriggerAll = Pos Y >= -20 && Vel Y > 0
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = Command = "recovery"
Value      = 5200

[State 8060, ステート復帰]  ;空中復帰
Type       = SelfState
TriggerAll = Vel Y > -1
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1   = (Command = "recovery")
Value      = 5210

[State 8060, ステート復帰]  ;着地
Type = SelfState
Trigger1 = Vel Y > 0 && Pos Y >= 0
Value    = 5100



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [相手] Limitオーバー / 強制ダウン / 硬直
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 8070]
Type     = A
MoveType = H
Physics  = N
Ctrl     = 0

[State 8070, changeanim]
Type     = ChangeAnim2
Trigger1 = !Time
Value    = 8060

[State 8070, nothitby];無敵化
Type     = NotHitBy
Trigger1 = 1
Value    = SAC
Time     = 1

;-------------------------------------------------[速度管理]

[State 8070, 速度]
type     = Velset
Trigger1 = 1
X        = 0
Y        = 0

;-------------------------------------------------[次のステートへ]

[State 8070, ステート移行]
Type     = ChangeState
Trigger1 = HitShakeOver
Value    = 8071



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [相手] Limitオーバー / 強制ダウン
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 8071]
Type     = A
MoveType = H
Physics  = N
Ctrl     = 0

[State 8071, nothitby];無敵化
Type     = NotHitBy
Trigger1 = 1
Value    = SAC
Time     = 1

;-------------------------------------------------[速度]

[State 8071, HitVelSet] ;特殊速度設定
Type     = HitVelSet
Trigger1 = !time
X        = 1
Y        = 1

[State 8071, 速度]
Type     = null;VelSet
Trigger1 = !Time
Y        = -6

[State 8071, 速度]
type     = VelAdd
trigger1 = 1
y        = Ifelse(GetHitVar(YAccel)!=0 , GetHitVar(YAccel), 0.45)

;-------------------------------------------------[回転処理]

[State 8071, Offset]  ;自分をずらして表示
Type     = Offset
Trigger1 = pos Y <= 5
Y        = Const(Size.Mid.Pos.Y)

[State 8071, 角度設定]
Type     = AngleAdd
Trigger1 = Time >= 1
Value    = 30

[State 8071, 角度設定]
type     = Angleset
trigger1 = pos y> 10
trigger1 = Vel y> 0
value    = 0

[State 8071, 設定反映]
Type     = AngleDraw
Trigger1 = 1

;-------------------------------------------------[終了]

[State 8071, ステート返還]
type     = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value    = 5100


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 立ち to しゃがみ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; Stand to Crouch
[Statedef 10]
type     = C
Movetype = I
physics  = N
anim     = 10
Ctrl     = 1

[State 10, 1]
type = null;VelMul
trigger1 = Time = 0
x = 0.83

[State 10, 2]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
