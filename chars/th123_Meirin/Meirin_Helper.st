;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
;汎用ヘルパー管理ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] ジャンプエフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 4040]
Physics     = N
Anim        = 4045
SprPriority = 5

[State 4040]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 4040, 接地]
type     = PosSet
trigger1 = 1
Y = 0

[state 4040, エフェクト]
type     = Explod
trigger1 = !Time
anim     = 4040
sprpriority = 3
pos      = 0,0
Scale    = 1.5,1.5
id       = 4040
bindtime = -1

[State 4040, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.5+ time * 0.05 , 0.1

;-------------------------------------------------[透過設定]
[State 4040, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 4040, 透過用変数]
type     = Varset
trigger1 = !Time
V = 2
Value = 0

[State 4040, 透過用変数]
type     = VarAdd
trigger1 = 1
V = 2
Value = 25

[State 4040, ヘルパー終了]
Type     = DestroySelf
Trigger1 = Var(2) >= 255


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] ダッシュエフェクト / 線
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 4101]
type    = A
physics = N
anim    = 4101
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[サイズ設定]
[State 4101, サイズ変更]
type     = AngleDraw
trigger1 = 1
scale    = 1,1

[state 4101, 変数]		;横位置
type     = VarRandom
trigger1 = !Time
v = 1
range = 20, -60

[state 4101, 変数]		;縦位置
type     = VarRandom
trigger1 = !Time
v = 2
range = 5, -60

[state 4101, 座標設定]	;ランダム出現位置
type     = PosAdd
trigger1 = !Time
x = Var(1)
y = Var(2)

;-------------------------------------------------[透過設定]
[State 4101, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256-var(0),256

[state 4101, 変数]
type     = VarAdd
trigger1 = 1
v = 0
value = 25

[State 4101, ヘルパー消滅]
type = DestroySelf
trigger1 = time >= 10
trigger2 = Var(0) >= 256



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] ダッシュエフェクト / 放射
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 4102]
type    = A
physics = N
anim    = 4102
ctrl    = 0
sprpriority = 5

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;-------------------------------------------------[サイズ設定]
[state 4102, 変数]
type     = VarAdd
trigger1 = 1 
v = 1
value = 1

[State 4102, サイズ変更]
type     = AngleDraw
trigger1 = 1
scale    = 0.5*(1+((var(1))*0.2)),0.6*(1+((var(1))*0.2))

;-------------------------------------------------[透過設定]
[State 4102, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = add
;Alpha    = 256-var(2),256

[State 4102, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[state 4102, 変数]
type     = VarAdd
trigger1 = 1
v = 2
value = 25

[State 4102, ヘルパー消滅]
type = DestroySelf
trigger1 = var(2) > 256
trigger2 = time > 10



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[HELPER] 煙エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 4125]
type    = A
physics = N
anim    = 4125
ctrl    = 0
sprpriority = 4

[State a]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 4125, 変数]
type     = VarRandom
trigger1 = !time
v        = 0
value    = 0, 360

[State 4125, 角度変更]
type     = AngleSet
trigger1 = !time
value    = var(0)

;-------------------------------------------------[速度設定]

[State 4125, 速度]
type     = VelSet
trigger1 = !time
X	=  IfElse(IsHelper(4125), 9 , Ifelse(Ishelper(4126), -9, Ifelse(Ishelper(4127),3, -3)))

[State 4125, 速度]
type     = Velmul
trigger1 = time < 10
X	=  0.9

;-------------------------------------------------[サイズ設定]

[State 4125, サイズ変更]
type     = AngleDraw
trigger1 = 1
scale    = 0.5+(Time*0.05), 0.5+(Time*0.05)

;-------------------------------------------------[透過設定]

[State 4125, 透過処理]
Type     = Trans
Trigger1 = 1
trans    = addalpha
Alpha    = 256-var(1),256

[state 4125, 変数]
type     = VarAdd
trigger1 = 1
var(1)   = 6

;-------------------------------------------------[終了]

[State 4125, ヘルパー消滅]
type = DestroySelf
trigger1 = time >= 40
trigger2 = Var(1) >= 256








;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [helper] リカバーエフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 4200]
Physics     = N
Anim        = 4200
SprPriority = 8

[state 4200, 無敵]
type     = nothitby
trigger1 = 1
value    = SCA
time     = 1

[State 4200, 影消し]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[透過設定]
[State 4200]
Type     = Varset
Trigger1 = !Time
var(1)   = 0

[State 4200]
Type     = Varadd
Trigger1 = Time > 3
var(1)   = 15

[State 4200, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-var(1),256

;-------------------------------------------------[サイズ設定]

[State 4200]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.2+(Time*0.5), 0.2+(Time*0.5)

;-------------------------------------------------[終了]
[State 4200, ヘルパー消滅]
Type     = DestroySelf
trigger1 = Time > 9



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [helper] ホールド攻撃エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 4300]
Physics     = N
Anim        = 4200
SprPriority = 9

[state 4300, 無敵]
type     = nothitby
trigger1 = 1
value    = SCA
time     = 1

[State 4300, 影消し]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[透過設定]
[State 4300]
Type     = Varset
Trigger1 = !Time
var(1)   = 0

[State 4300]
Type     = Varadd
Trigger1 = Time > 3
var(1)   = 15

[State 4300, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-var(1),256

;-------------------------------------------------[サイズ設定]

[State 4300]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.2+(Time*0.05), 0.2+(Time*0.05)

;-------------------------------------------------[追加エフェクト]

[state 4300, エフェクト]
type       = explod
trigger1   = !Time
anim       = 4300
pos        = 0,0
Scale      = 1,1
id         = 4300
bindtime   = -1
sprpriority = 3

[State 4300, Modify] ;エフェクト設定
type     = ModifyExplod
trigger1 = Numexplod(4300) >= 1
ID       = 4300
scale    = 0.2 + (time*0.08) , 0.2 + (time*0.08)

;-------------------------------------------------[終了]
[State 4300, ヘルパー消滅]
Type     = DestroySelf
trigger1 = Time > 15



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [helper] カウンターヒットエフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 4500]
Physics     = N
Anim        = 4500
SprPriority = 8

[state 4500, 無敵]
type     = nothitby
trigger1 = 1
value    = SCA
time     = 1

[State 4500, 影消し]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 4500, 効果音]
Type     = PlaySnd
Trigger1 = !time
Value    = S3, 0
Persistent     = 0
IgnoreHitPause = 1

;-------------------------------------------------[透過設定]
[State 4500]
Type     = Varadd
Trigger1 = 1
var(1)   = 13

[State 4500, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-var(1),256

;-------------------------------------------------[サイズ設定]
[State 4500, 乱数]
Type     = VarRandom
Trigger1 = !Time
V        = 0
Range    = 0,359

[State 4500]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 4500]
Type     = AngleDraw
Trigger1 = 1
Scale    = 3+(Time*0.5), 3+(Time*0.5)

;-------------------------------------------------[終了]
[State 4500, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = var(1) > 255
trigger2 = Time > 23



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 地震エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 4600]
Physics     = N
Anim        = 4600
SprPriority = 8

[State 4040]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 4040, 接地]
type     = PosSet
trigger1 = 1
y = 0

[State 4040, サイズ変更]
Type     = AngleDraw
Trigger1 = 1
Scale    = 2 + (time*0.05) , 0.25

;-------------------------------------------------[透過設定]
[State 4040, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-Var(2),256

[State 4040, 透過用変数]
type     = Varset
trigger1 = !Time
V = 2
Value = 0

[State 4040, 透過用変数]
type     = VarAdd
trigger1 = 1
V = 2
Value = 25

[State 4040, ヘルパー終了]
Type     = DestroySelf
Trigger1 = Var(2) >= 255
Trigger2 = root,Movetype = H








;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 飛翔 / ダッシュエフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 4900]
type    = A
physics = N
anim    = 4102
ctrl    = 0
sprpriority = 5

[State 4900] ;影消し
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;--------------------------------[角度]

[State 4900, 角度設定]
type     = AngleSet
Trigger1 = 1
value    = floor(root,fvar(19))

;-------------------------------------------------[縮尺など]

[state 4900, 変数]
type     = VarAdd
trigger1 = 1 
v        = 1
value    = 1

[State 4900, 設定反映]
type     = AngleDraw
trigger1 = 1
scale    = 0.5*(1+((var(1))*0.23)),0.5*(1+((var(1))*0.23))


[state 4900, 変数] ;透過用
type     = VarAdd
trigger1 = 1
v        = 2
value    = 20

[State 1020]
Type     = Trans
Trigger1 = 1
trans    = Add

[State 4102, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[State a]
type = DestroySelf
trigger1 = time = 7


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] 飛翔 / 飛翔中の美鈴 / 本体を表示
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 4950]
Type     = A
MoveType = I
Physics  = N
ctrl     = 0
SprPriority = 2
anim     = 950

[State 950, 親に付属]
type     = bindtoroot
trigger1 = 1
pos      = 0, -48

[State 950, 無敵]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1

;--------------------------------[アニメ管理]

[state 950, アニメ変更]
type     = changeanim
trigger1 = root,fvar(19) = [91,270]
trigger1 = Anim !=  951
value    = 951

[state 950, アニメ変更]
type = changeanim
trigger1 = (root,fvar(19) = [0,90]) || (root,fvar(19) = [271,360])
trigger1 = anim !=  950
value = 950

;--------------------------------[角度]

[State 950, 角度設定]
type = AngleSet
Trigger1 =1
value = floor(root,fvar(19))

[State 950, 角度反映]
type = AngleDraw
Trigger1 = 1

;--------------------------------[終了]

[State 950, ヘルパー消滅]
Type = DestroySelf
Trigger1 = root,Stateno != 910




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / Aa
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7000]
Physics     = N
Anim        = 7000
SprPriority = 9

[State 7000, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7000]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7000]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7000]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7000]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 7000]
Type     = DestroySelf
Trigger1 = animTime =0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / Ab
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7005]
Physics     = N
Anim        = 7005
SprPriority = 9

[State 7005, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7005]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7005]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7005]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7005]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------[追加エフェクト]

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

;--------------------------------[終了]
[State 7005]
Type     = DestroySelf
Trigger1 = animTime =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / Ac
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7010]
Physics     = N
Anim        = 7010
SprPriority = 9

[State 7010, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7010]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7010]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7010]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7010]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------[追加エフェクト]

[state 7005, ヘルパー]  ;リングエフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Ling Efect"
pos        = 0, 0
postype    = p1
stateno    = 7080
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7005, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

;--------------------------------[終了]
[State 7010]
Type     = DestroySelf
Trigger1 = animTime =0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / Ba
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7015]
Physics     = N
Anim        = 7015
SprPriority = 9

[State 7015, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7015]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7015]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7015]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7015]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 7015]
Type     = DestroySelf
Trigger1 = animTime =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / Bb
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7020]
Physics     = N
Anim        = 7020
SprPriority = 9

[State 7020, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7020]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7020]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7020]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7020]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 7020]
Type     = DestroySelf
Trigger1 = animTime =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / Bc
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7025]
Physics     = N
Anim        = 7025
SprPriority = 9

[State 7025, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7025]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7025]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7025]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1.5 ,1.5

[State 7025]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------[追加エフェクト]

[state 7025, ヘルパー]  ;リングエフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Ling Efect"
pos        = 0, 0
postype    = p1
stateno    = 7080
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7025, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7025, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7025, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7025, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[State 7025]
Type     = DestroySelf
Trigger1 = animTime =0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / 射撃 / 青A
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7030]
Physics     = N
Anim        = 7030
SprPriority = 9

[State 7030, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7030]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7030]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7030]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7030]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------[追加エフェクト]

[state 7030, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7030, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7030, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7030, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[State 7030]
Type     = DestroySelf
Trigger1 = animTime =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / 射撃 / 青B
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7035]
Physics     = N
Anim        = 7035
SprPriority = 6

[State 7035, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7035]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7035]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7035]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7035]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------[追加エフェクト]

[State 7035, エフェクト]
Type     = Helper
Trigger1 = time = 1
Stateno  = 7351
ID       = 7351
Pos      = 0,0
PosType  = P1
Ownpal   = 1
Keyctrl  = 0
SuperMoveTime = 0
PauseMoveTime = 0

[state 7035, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7035, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7050
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7035, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[state 7035, ヘルパー]  ;線エフェクト
type       = Helper
trigger1   = time = 1
id         = 0
name       = "Line Efect"
pos        = 0, 0
postype    = p1
stateno    = 7070
helpertype = normal
keyctrl    = 0 
ownpal     = 0
supermovetime  = 999999
pausemovetime  = 999999
persistent     = 0
ignorehitpause = 1

[State 7035]
Type     = DestroySelf
Trigger1 = animTime =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] ヒットエフェクト青 / 追加エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 7351]
MoveType = A
Physics  = N
Anim     = 4300
SprPriority = 9

[state 7351]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

;----------エフェクトの明るさ
[State 7351, 変数] 
Type     = VarSet
Trigger1 = !Time
var(1)   = 0

[State 7351, 変数] 
Type     = VarAdd
Trigger1 = 1
var(1)   = -20

;----------エフェクトの明るさ
[State 7351, 変数] 
Type     = VarSet
Trigger1 = !Time
var(2)   = 0

[State 7351, 変数] 
Type     = VarAdd
Trigger1 = 1
var(2)   = -16

;----------透明化＆大きさ変更
[State 7351, 透過]
Type     = Trans
Trigger1 = 1
Trans    = Add

[State 7351, 色変更]
Type     = PalFX
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2), 256-Var(2), 256-Var(2)
add      = var(1) , var(1), var(1)
color    = 256


[State 7351, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.5*(statetime*0.03) , 0.2+(statetime*0.06)

[State 7351, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time >= 15


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / 射撃 / 赤A
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7040]
Physics     = N
Anim        = 7040
SprPriority = 9

[State 7040, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7040]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7040]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7040]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7040]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 7040]
Type     = DestroySelf
Trigger1 = animTime =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / 射撃 / 赤B
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7045]
Physics     = N
Anim        = 7045
SprPriority = 9

[State 7045, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7045]
Type     = VarRandom
Trigger1 = Time = 0
V        = 0
Range    = 0,359

[State 7045]
Type     = AngleSet
Trigger1 = 1
Value    = Var(0)

[State 7045]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 ,1

[State 7045]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 7045]
Type     = DestroySelf
Trigger1 = animTime =0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / 青線
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7050]
Physics     = N
Anim        = 7050
SprPriority = 9

[state 7050]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 7050, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-(25*time),256

;--------------------------------[変数設定]

[State 7050, 乱数] ;角度用変数
Type     = VarRandom
Trigger1 = !time
V        = 1
Range    = 1,360
ignorehitpause = 1

[State 7050, 乱数] ;速度用変数
Type     = VarRandom
Trigger1 = !time
V        = 2
Range    = 5,25
ignorehitpause = 1

[State 7050, 乱数] ;Xサイズ用変数
Type     = VarRandom
Trigger1 = !time
V        = 3
Range    = 5,40
ignorehitpause = 1

[State 7050, 乱数] ;Yサイズ用変数
Type     = VarRandom
Trigger1 = !time
V        = 4
Range    = 2,10
ignorehitpause = 1

;--------------------------------[速度設定]

[State 7050, 速度]
Type     = VelSet
Trigger1 = 1
x        = -cos(var(1)*Pi/180)*var(2)
y        = -sin(var(1)*Pi/180)*var(2)

[state 7050, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 7050, 角度反映]
type     = angledraw
trigger1 = 1
scale    = var(3)*0.1, var(4)*0.1

;--------------------------------[ヘルパー消滅]
[state 7050, ヘルパー消滅]
type = destroyself
trigger1 = time >= 10



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / 赤線
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7070]
Physics     = N
Anim        = 7070
SprPriority = 9

[state 7070]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[State 7070, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256-(25*time),256

;--------------------------------[変数設定]

[State 7070, 乱数] ;角度用変数
Type     = VarRandom
Trigger1 = !time
V        = 1
Range    = 1,360
ignorehitpause = 1

[State 7070, 乱数] ;速度用変数
Type     = VarRandom
Trigger1 = !time
V        = 2
Range    = 10,30
ignorehitpause = 1

[State 7070, 乱数] ;Xサイズ用変数
Type     = VarRandom
Trigger1 = !time
V        = 3
Range    = 2,15
ignorehitpause = 1

[State 7070, 乱数] ;Yサイズ用変数
Type     = VarRandom
Trigger1 = !time
V        = 4
Range    = 2,10
ignorehitpause = 1

;--------------------------------[速度設定]

[State 7070, 速度]
Type     = VelSet
Trigger1 = 1
x        = -cos(var(1)*Pi/180)*var(2)
y        = -sin(var(1)*Pi/180)*var(2)

[state 7070, 角度設定]
Type     = AngleSet
Trigger1 = (Vel X != 0)
Value    = ATan(Vel Y/Vel X)*(-180.0/Pi)+((Vel X <0)*180)
IgnoreHitPause = 1

[state 7070, 角度反映]
type     = angledraw
trigger1 = 1
;value    = -var(1)
scale    = var(3)*0.1, var(4)*0.1


;--------------------------------[ヘルパー消滅]
[state 7070, ヘルパー消滅]
type = destroyself
trigger1 = time >= 10



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ヒットエフェクト / リング
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7080]
Physics     = N
Anim        = 7080
SprPriority = 1

[State 7080]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------------[透過処理]

[State 7080, 変数]
Type     = Varadd
Trigger1 = 1
var(1)  = 16

[State 7080, 透過]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 180-var(1),256

;--------------------------------------[演出]

[State 7080, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.5 +Time*0.15, 0.5 + Time*0.15

[State 7080, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = time >= 13



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ガードエフェクト / 正ガード
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7100]
Physics     = N
Anim        = 7100
SprPriority = 9

[State 7100]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7100]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 7100]
Type     = DestroySelf
Trigger1 = animTime =0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ガードエフェクト / 誤ガード
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7110]
Physics     = N
Anim        = 7110
SprPriority = 9

[State 7100]
Type     = Trans
Trigger1 = 1
Trans    = AddAlpha
Alpha    = 256,256

[State 7100]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 7100]
Type     = DestroySelf
Trigger1 = animTime =0



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] 美鈴ガードエフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 4130]
Physics     = N
Anim        = 4130
SprPriority = 9

;---------------------------------------------------[透過処理]

[State 4130]
type     = trans
trigger1 = 1
trans    = addalpha
alpha    = 256-var(1), 256

[State 4130]
type     = varadd
trigger1 = time > 0
trigger1 = root,Stateno != [150,155]
var(1)   = 25

[State 4130];リセット
type     = varset
trigger1 = root,Stateno = [150,155]
var(1)   = 0

;----------------------------------------------------

[State 4130]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 4130]
Type     = BindToRoot
Trigger1 = Root,StateType = S; && Root,Anim = 150
Trigger2 = Root,StateType = A; && Root,Anim = 152
Pos      = 25, -50

[State 4130]
Type     = BindToRoot
Trigger1 = Root,StateType = C; && Root,Anim = 151
Pos      = 25, -30

[State 4130]
Type     = DestroySelf
Trigger1 = var(1)>256 ;root,Stateno != [150,155]




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] スペル発動時リングエフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 7800]
Physics     = N
Anim        = 7800
SprPriority = 4

[State 7800]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;---------------------------------------------------
[State 7800]
type     = Angleadd
trigger1 = 1
value    = -10

[State 7800]
type     = varadd
trigger1 = time <= 20
var(2)   = 1

[State 7800, Ahgledrow2]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.5+ var(2) * 0.15 , 0.5+ var(2) * 0.15

;---------------------------------------------------[透過処理]

[State 7800]
type     = trans
trigger1 = 1
trans    = addalpha
alpha    = 256-var(1), 256

[State 7800]
type     = Varadd
trigger1 = time >= 30
var(1)   = 8

[State 7800, ヘルパー消滅]
Type     = DestroySelf
trigger1 = time >= 70
trigger2 = var(1) >= 256






;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] ボーダークラッシュ 演出ヘルパー
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 8005]
Physics     = N
Anim        = 4700
SprPriority = 5

[State 8005]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------------[演出]

[State 8005, 効果音]
Type       = PlaySnd
Trigger1   = !Time
Value      = s3, 1

;--------------------------------------[透過処理]

[state 8005, 変数] ;透過用
type     = VarAdd
trigger1 = 1
v        = 2
value    = 15

[state 8005, 変数] ;透過用
type     = Varset
trigger1 = var(2) > 256
v        = 2
value    = 256

[State 8005]
Type     = Trans
Trigger1 = 1
trans    = Add

[State 8005, フェードアウト処理]
Type     = PalFx
Trigger1 = 1
Time     = 1
Mul      = 256-Var(2),256-Var(2),256-Var(2)
add      = -(var(2)),-(var(2)),-(var(2))
color    = 256

[State 8005, 角度]
Type     = AngleAdd
Trigger1 = 1
Value    = 5

[State 8005, 設定反映]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1+(Time*0.15), 1+(Time*0.15)


[State 8005, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = var(2) >= 256
trigger2 = time > 20



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] 吹っ飛ばしやられ 演出ヘルパー
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 8045]
Physics     = N
Anim        = 9999
SprPriority = -1

[State 8045]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow
Flag2    = Invisible

[State 8045, 効果音]
Type       = PlaySnd
Trigger1   = !Time
Value      = s52, 1

[State 8045, エフェクト]
Type        = Explod
Trigger1    = !Time
Anim        = 7010
ID          = 7010
Postype     = P2
Pos         = 0,-30
Ownpal      = 1
Scale       = 1,1.5
SprPriority = 5
Removetime  = -2

[State 8045, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; [helper] コンボリミット魔法陣1
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 8250]
Type     = A
Physics  = N
anim     = 8250

[State 8250, AssertSpecial]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 8250, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(2), 256

[State 8250, 座標]
Type     = PosSet
Trigger1 = 1
X        = (Enemynear,pos X)
Y        = (Enemynear,pos Y) -30

[State 8250]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.6-(var(3)*0.001),0.6-(var(3)*0.001)
Value	 = -1*time

;---------------------------------------------------------[消滅フラグ]

[State a]
type     = Varset
trigger1 = !time
var(2)   = 0

[State a]
type     = Varset
Trigger1 = Enemynear,StateNo = 5120
Trigger2 = Enemynear,StateNo = 5150
Trigger3 = Enemynear,MoveType != H
Trigger4 = root,Var(10) < 100
var(5)   = 1

[State a]
type     = Varadd
Trigger1 = var(5) = 1
var(2)   = 12

[State a]
type     = Varadd
Trigger1 = var(5) = 1
var(3)   = 1

[State 8250]
type     = Destroyself
trigger1 = Var(2) >= 256    ;enemynear,stateno != [8200,8201]
trigger2 = time >= 1000 

;[State -2, デバッグ表示]
;Type     = DisplayToClipBoard
;Trigger1 = 1
;Text     = "var(5)=%d, var(2)=%d, var(3)=%d"
;Params   = var(5), var(2), var(3)
;IgnoreHitPause = 1

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] コンボリミット魔法陣2
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8251]
Type    = A
Physics = N
anim    = 8251

[State 8251, AssertSpecial]
type     = AssertSpecial
trigger1 = 1
flag     = noshadow

[state 8251, 透過]
type     = Trans
trigger1 = 1
trans    = Addalpha
alpha    = 256-var(2), 256

[State 8251]
Type     = AngleDraw
Trigger1 = 1
Scale    = 0.6-(var(3)*0.001),0.6-(var(3)*0.001)
Value	 = 1*time

[State 8251, 座標]
Type     = PosSet
Trigger1 = 1
X        = (Enemynear,pos X)
Y        = (Enemynear,pos Y) -30

;---------------------------------------------------------[消滅フラグ]

[State a]
type     = Varset
trigger1 = !time
var(2)   = 0

[State a]
type     = Varset
Trigger1 = Enemynear,StateNo = 5120
Trigger2 = Enemynear,StateNo = 5150
Trigger3 = Enemynear,MoveType != H
Trigger4 = root,Var(10) < 100
var(5)   = 1

[State a]
type     = Varadd
Trigger1 = var(5) = 1
var(2)   = 12

[State a]
type     = Varadd
Trigger1 = var(5) = 1
var(3)   = 1

[State 8251, ヘルパー消滅]
type     = DestroySelf
trigger1 = Var(2) >= 256  ;enemynear,stateno != [8200,8201]
trigger2 = time >= 1000



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 回避結界 / ガード反撃エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 8700]
Type     = A
MoveType = I
Physics  = N
Anim     = 8700
SprPriority = 6

[State 8700, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;--------------------------------------[サイズ設定]
[State 8700, 変数] 
Type     = Varadd
Trigger1 = Time > 0
fvar(1)  = 4

[State 8700, 角度設定]
type = Angleadd
Trigger1 = time > 0
value = 25

[State 8700, Angledraw]
Type     = AngleDraw
Trigger1 = 1
Scale    = 1 + fvar(1) * 0.05 , 1 + fVar(1) * 0.05

[State 8700, 表示優先度]
Type     = SprPriority
Trigger1 = Time = 20
Value    = -1

;--------------------------------------[透過設定]

[State 8700, 変数] 
Type     = VarSet
Trigger1 = !Time
var(1)   = 255

[State 8700, 変数] 
Type     = VarAdd
Trigger1 = Time > 20
Trigger1 = Var(1) > 0
V        = 1
Value    = -20

[State 8700, 変数] 
Type     = VarSet
Trigger1 = Var(1) < 0
V        = 1
Value    = 0


[State 8700, 透過処理]
Type     = Trans
Trigger1 = time <= 20
trans    = add

[State 8700, 透過処理]
Type     = Trans
Trigger1 = time > 20
trans    = addalpha
alpha    = var(1) , 256


;--------------------------------------[終了]
[State 8700, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = var(1) <= 0
Trigger2 = time > 15


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[Helper] スキルカード-発動時エフェクト
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 8750]
Type     = A
MoveType = I
Physics  = N
Anim     = 8750
SprPriority = 11

[State 8750, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

;-------------------------------------------------[拡大]

[State 8750, 変数] 
Type     = Varadd
Trigger1 = Time > 20
fvar(1)  = 4

[State 8750, 角度]
Type     = AngleAdd
Trigger1 = time > 19 
Value    = 10

[State 8750, 角度]
type     = Angleadd
Trigger1 = time > 20
value    = 25

[State 8750, 設定反映]
Type     = AngleDraw
Trigger1 = time <= 20
Scale    = 1.5 - time * 0.05 , 1.5 - time * 0.05

[State 8750, 設定反映]
Type     = AngleDraw
Trigger1 = time > 20
Scale    = 1 + fvar(1) * 0.05 , 1 + fVar(1) * 0.05

[State 8750, 描画優先度]
Type     = SprPriority
Trigger1 = Time = 20
Value    = -1

;-------------------------------------------------[透過設定]

[State 8750, 変数]
Type     = VarSet
Trigger1 = !Time
var(1)   = 256

[State 8750, 変数]
Type     = VarAdd
Trigger1 = Time > 20
Trigger1 = Var(1) > 0
var(1)   = -20

[State 8750, 変数]
Type     = VarSet
Trigger1 = Var(1) < 0
var(1)   = 0


[State 8750, 透過]
Type     = Trans
Trigger1 = time <= 20
trans    = Add

[State 8750, 透過]
Type     = Trans
Trigger1 = time > 20
trans    = Addalpha
alpha    = var(1) , 256

;-------------------------------------------------[終了]

[State 8750, DestroySelf]
Type     = DestroySelf
Trigger1 = var(1) <= 0
trigger2 = time > 35




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] カットイン表示
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 9800]
Type     = S
Movetype = I
Physics  = N
Anim     = 9999

[State 9800, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow
Flag2    = NoFG

;-------------------------------------------------[カットイン表示]

[State 9800, カットイン];1P側
Type      = Explod
Trigger1  = IsHelper(9800)
Trigger1  = Time > 0
Anim      = 9800
ID        = 9000
Pos       = 6+var(2),125
PosType   = Left
Scale     = fvar(0),fvar(0)
Facing    = 1
Trans     = AddAlpha
Alpha     = 128-var(0),128+var(0)
RemoveTime    = 1
SprPriority   = -9
SuperMove     = 1
PauseMoveTime = -1

[State 9800, カットイン];2P側
Type      = Explod
Trigger1  = IsHelper(9801)
Trigger1  = Time > 0
Anim      = 9800
ID        = 9000
Pos       = 314-var(2),125
PosType   = Left
Scale     = fvar(0),fvar(0)
Facing    = -1
Trans     = AddAlpha
Alpha     = 128-var(0),128+var(0)
RemoveTime    = 1
SprPriority   = -9
SuperMove     = 1
PauseMoveTime = -1

;-------------------------------------------------[透過設定]

[State 9800, VarSet]
Type     = VarSet
Trigger1 = !Time
var(0)   = 0

[State 9800, Varadd]
Type     = VarAdd
Trigger1 = Time > 45;30
var(0)   = 4;16

[State 9800, VarSet]
Type     = VarSet
Trigger1 = Var(0) > 128
var(0)   = 128

;-------------------------------------------------[速度設定]

[State 9800, VarSet_A] ;初速度
Type     = VarSet
Trigger1 = !Time
var(1)   = 14

[State 9800, VarSet_B] ;終わり速度
Type     = VarSet
Trigger1 = Time = 40
var(1)   = 0;5

[State 9800, VarSet_C] ;減速
Type     = VarAdd
Trigger1 = Time = [1,14]
var(1)   = -1

[State 9800, VarSet_D];代入
type     = Varadd
Trigger1 = time >= 1
var(2)   = Var(1)

;-------------------------------------------------[サイズ設定]

[State 9800, FVar(0)Set_A] ;初期設定
Type     = VarAdd
Trigger1 = !Time
fvar(0)  = 0.5

[State 9800, FVar(0)Set_B]
Type     = null;VarAdd
Trigger1 = Time > 39
fvar(0)  = 0.25

;-------------------------------------------------[終了]

[State 9800, RemoveExplod]
Type     = RemoveExplod
Trigger1 = Var(0) > 127
ID       = 9800

[State 9800, DestroySelf]
Type     = DestroySelf
Trigger1 = Var(0) >= 128



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[飛び道具共通]　霊アイテム化消滅
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[StateDef 9900]
Type     = A
MoveType = I
Physics  = N
Anim     = 9900
SprPriority = 11
;-------------------------------------------------[演出]

[State 9900, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow

[State 9900, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5, 0.5
;-------------------------------------------------[速度設定]
[State 9900, VarRandom]
Type     = VarRandom
Trigger1 = Time = 0
V        = 1
Range    = 1500, 3000

[State 9900, VarRandom]
Type     = VarRandom
Trigger1 = Time = 0
V        = 2
Range    = 0, 360

[State 9900, VelSet]
Type     = VelSet
Trigger1 = Time = 0
X        = 0
Y        = 0

[State 9900, VelSet]
Type     = VelSet
Trigger1 = Time = 1
X        = 0.001*Var(1)*Cos(3.1415/180*Var(2))
Y        = 0.001*Var(1)*Sin(3.1415/180*Var(2))

[State 9900, VelMul]
Type     = VelMul
Trigger1 = Time > 6
X        = 0.7
Y        = 0.7

[State 9900, DestroySelf];終了
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Time = 20


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] グレイズ用ヘルパー(当たり判定)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 9950]
Physics     = N
Movetype    = A
Anim        = 9950
SprPriority = 9

[State 9950, AssertSpecial]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoShadow
flag2    = Invisible

[State 9950]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA,AA,AT
Time     = 1

[State 9950]
Type      = ReversalDef
Trigger1  = 1
Reversal.Attr = SCA, NP, SP, HP
PauseTime = 0,0
NumHits   = 0
SparkNo   = -1
SparkXY   = 0,0

[State 9950, 演出用]
Type     = Helper
Trigger1 = MoveHit
Stateno  = 9951
ID       = 9951
Pos      = 0,-40
PosType  = P1
Ownpal   = 1
Keyctrl  = 0
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[state 9950, 効果音]
type     = playsnd
trigger1 = movehit
value    = s10, 0

[State 9950, 本体に付属]
Type     = BindToParent
Trigger1 = 1
Time     = -1
Pos      = 0, -45

[State 9950, ヘルパー消滅]
Type     = DestroySelf
Trigger1 = Time >= 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] グレイズ用ヘルパー(発光パート)
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[StateDef 9951]
Type    = A
Physics = N
Anim    = 9999
VelSet  = 0,0
SprPriority = 8

[State 9951]
Type     = NotHitBy
Trigger1 = 1
Value    = SAC,AA,AT,AP
Time     = 1

;--------------------------------[エフェクト設定]

[State 9951];サイズ用
Type     = VarRandom
Trigger1 = 1
V        = 21
Range    = 0,3

[State 7020];サイズ用
Type     = VarSet
Trigger1 = Var(21) = 0
FV        = 20
value   = 0.5

[State 7020];サイズ用
Type     = VarSet
Trigger1 = Var(21) = 1
FV        = 20
value    = 0.45

[State 7020];サイズ用
Type     = VarSet
Trigger1 = Var(21) = 2
FV        = 20
value   = 0.4

[State 7020];サイズ用
Type     = VarSet
Trigger1 = Var(21) = 3
FV        = 20
value   = 0.35

[State 7100]
Type = VarRandom
Trigger1 = 1
V = 1
Range = 50,-50

[State 7100]
Type = VarRandom
Trigger1 = 1
V = 2
Range = 50,-50

[State 9951]
Type     = Explod
Trigger1 = 1
Anim     = 7200
ID       = 7200
PosType  = P1
Pos      = 0,0
OwnPal   = 0
Scale    = fvar(20),fvar(20)
Vel      = Var(1)/10,Var(2)/10
SprPriority = 8
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 9950]
Type     = DestroySelf
Trigger1 = Time >= 5



;■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;[helper] 霊力ゲージ用ヘルパー内容
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[statedef 20000, 霊力ゲージヘルパー]
type	= A
movetype= I
physics	= N
anim	= 9999 ; 非表示アニメ

[State 20000]
type     = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

;--------------------------------------------------[ゲージ枠表示]

[state 20000, 1P霊力ゲージ表示]  ;1P側霊力ゲージ枠
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20000) = 0
anim           = 20005 - floor(root,Fvar(11)/220) ; 霊球数
ID             = 20000
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 7
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 2P霊力ゲージ表示]  ;2P側霊力ゲージ枠
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20000) = 0
anim           = 20005 - floor(root,Fvar(11)/220) ; 霊球数
ID             = 20000
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
bindtime       = -1
removetime     = -1
Facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 7
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;--------------------------------------------------[カード枠表示]

[state 20000, 1Pアンダーバー表示]  ;1P側アンダーバー
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20015) = 0
anim           = 20015
ID             = 20015
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 6
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 2Pアンダーバー表示]  ;2P側アンダーバー
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20015) = 0
anim           = 20015
ID             = 20015
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 6
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;--------------------------------------------------[1P側霊力表示管理]

[state 20000, 霊力表示 MAX]  ;青霊球×5
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20105) = 0
Trigger1       = floor(root,fvar(10)/220) = 5
anim           = 20105
ID             = 20105
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×4
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20104) = 0
Trigger1       = floor(root,fvar(10)/220) = 4
anim           = 20104
ID             = 20104
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×3
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20103) = 0
Trigger1       = floor(root,fvar(10)/220) = 3
anim           = 20103
ID             = 20103
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×2
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20102) = 0
Trigger1       = floor(root,fvar(10)/220) = 2
anim           = 20102
ID             = 20102
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×1
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20101) = 0
Trigger1       = floor(root,fvar(10)/220) = 1
anim           = 20101
ID             = 20101
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999


;--------------------------------------------------[2P側霊力表示管理]

[state 20000, 霊力表示 MAX]  ;青霊球×5
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20105) = 0
Trigger1       = floor(root,fvar(10)/220) = 5
anim           = 20105
ID             = 20105
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×4
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20104) = 0
Trigger1       = floor(root,fvar(10)/220) = 4
anim           = 20104
ID             = 20104
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×3
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20103) = 0
Trigger1       = floor(root,fvar(10)/220) = 3
anim           = 20103
ID             = 20103
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×2
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20102) = 0
Trigger1       = floor(root,fvar(10)/220) = 2
anim           = 20102
ID             = 20102
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999

[state 20000, 霊力表示 MAX]  ;青霊球×1
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20101) = 0
Trigger1       = floor(root,fvar(10)/220) = 1
anim           = 20101
ID             = 20101
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
SuperMove      = 1
PauseMoveTime  = 99999999
SuperMoveTime  = 99999999


;==================================================[霊力表示 / 減少中]

;--------------------------------------------------[1P側霊力表示管理]

[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(10) = [880,1099]
Anim           = 20200 + floor((root,fvar(10)-880)/10)
ID             = 20200
Pos            = 91, 224 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(10) = [660,879]
Anim           = 20200 + floor((root,fvar(10)-660)/10)
ID             = 20201
Pos            = 104, 229 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(10) = [440,659]
Anim           = 20200 + floor((root,fvar(10)-440)/10)
ID             = 20202
Pos            = 117, 224 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(10) = [220,439]
Anim           = 20200 + floor((root,fvar(10)-220)/10)
ID             = 20203
Pos            = 130, 229 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(10) = [0,219]
Anim           = 20200 + floor((root,fvar(10))/10)
ID             = 20204
Pos            = 143, 224 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;--------------------------------------------------[2P側霊力表示管理]

[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(10) = [880,1099]
Anim           = 20200 + floor((root,fvar(10)-880)/10)
ID             = 20200
Pos            = -91, 224 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(10) = [660,879]
Anim           = 20200 + floor((root,fvar(10)-660)/10)
ID             = 20201
Pos            = -104, 229 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(10) = [440,659]
Anim           = 20200 + floor((root,fvar(10)-440)/10)
ID             = 20202
Pos            = -117, 224 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(10) = [220,439]
Anim           = 20200 + floor((root,fvar(10)-220)/10)
ID             = 20203
Pos            = -130, 229 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(10) = [0,219]
Anim           = 20200 + floor((root,fvar(10))/10)
ID             = 20204
Pos            = -143, 224 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


;==================================================[破壊霊力表示 / 減少中]

;--------------------------------------------------[1P側霊力表示管理]

[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(11) = [880,1099]
Anim           = 20300 + floor((root,fvar(11)-880)/10)
ID             = 20300
Pos            = 91, 224 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(11) = [660,879]
Anim           = 20300 + floor((root,fvar(11)-660)/10)
ID             = 20301
Pos            = 104, 229 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(11) = [440,659]
Anim           = 20300 + floor((root,fvar(11)-440)/10)
ID             = 20302
Pos            = 117, 224 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(11) = [220,439]
Anim           = 20300 + floor((root,fvar(11)-220)/10)
ID             = 20303
Pos            = 130, 229 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 1
Trigger1       = Root,Fvar(11) = [0,219]
Anim           = 20300 + floor((root,fvar(11))/10)
ID             = 20304
Pos            = 143, 224 - (root,var(50))
PosType        = Left
supermove      = 0
SprPriority    = 10
Facing         = 1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


;--------------------------------------------------[2P側霊力表示管理]

[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(11) = [880,1099]
Anim           = 20300 + floor((root,fvar(11)-880)/10)
ID             = 20300
Pos            = -91, 224 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(11) = [660,879]
Anim           = 20300 + floor((root,fvar(11)-660)/10)
ID             = 20301
Pos            = -104, 229 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(11) = [440,659]
Anim           = 20300 + floor((root,fvar(11)-440)/10)
ID             = 20302
Pos            = -117, 224 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(11) = [220,439]
Anim           = 20300 + floor((root,fvar(11)-220)/10)
ID             = 20303
Pos            = -130, 229 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999


[state 20000, 破壊霊力表示 / 減少中]
Type           = Explod
Trigger1       = TeamSide = 2
Trigger1       = Root,Fvar(11) = [0,219]
Anim           = 20300 + floor((root,fvar(11))/10)
ID             = 20304
Pos            = -143, 224 - (root,var(50))
PosType        = Right
supermove      = 0
SprPriority    = 10
Facing         = -1
BindTime       = -1
OwnPal         = 1
OnTop          = 1
Scale          = 0.5, 0.5
ignorehitpause = 1
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 1P側, 2P側共通  MAX霊力 消去パート
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20105) > 0
Trigger1   = floor(root,fvar(10)/220) != 5
ID = 20105

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20104) > 0
Trigger1   = floor(root,fvar(10)/220) != 4
ID = 20104

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20103) > 0
Trigger1   = floor(root,fvar(10)/220) != 3
ID = 20103

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20102) > 0
Trigger1   = floor(root,fvar(10)/220) != 2
ID = 20102

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20101) > 0
Trigger1   = floor(root,fvar(10)/220) != 1
ID = 20101

[State 20000, RemoveExplod]
type     = RemoveExplod
trigger1 = NumExplod(20000) > 0
trigger1 = fvar(13) != 220*floor(root,Fvar(11)/220)
ID       = 20000
ignorehitpause = 1

[State 20000];遅延
type     = varset
trigger1 = 1
fvar(13) = root,fvar(13)
ignorehitpause = 1


;=======================================================-[カード表示管理]

[state a]
type     = Varset
trigger1 = !time
var(1)   = ifelse(root,teamside = 1, 1, -1)
ignorehitpause = 1

;--------------------------------------------------[カード枠表示]

[state 20000, 1Pアンダーバー表示]  ;1P側アンダーバー
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20010) = 0
anim           = 20010
ID             = 20010
Pos            = 152, 241- (root,var(50))
postype        = left
ownpal         = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 7
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 2Pアンダーバー表示]  ;2P側アンダーバー
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20010) = 0
anim           = 20010
ID             = 20010
Pos            = -152, 241- (root,var(50))
postype        = right
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 7
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;--------------------------------------------------[カードゲージ状態表示]

[state 20000, カードゲージ];1枚目ゲージ
type           = explod
Trigger1       = power >0
Trigger1       = power <1000
anim           = 20500
ID             = 20500
Pos            = 0+Ifelse(var(1)=1,14,306), 228- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
facing         = 0+Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];2枚目ゲージ
type           = explod
Trigger1       = power >1000
Trigger1       = power <2000
anim           = 20502
ID             = 20501
Pos            = Ifelse(var(1)=1,37,283), 225- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];3枚目ゲージ
type           = explod
Trigger1       = power >2000
Trigger1       = power <3000
anim           = 20501
ID             = 20502
Pos            = Ifelse(var(1)=1,48,272), 227- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];4枚目ゲージ
type           = explod
Trigger1       = power >3000
Trigger1       = power <4000
anim           = 20502
ID             = 20503
Pos            = Ifelse(var(1)=1,58,262), 229- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];5枚目ゲージ
type           = explod
Trigger1       = power >4000
Trigger1       = power <5000
anim           = 20501
ID             = 20504
Pos            = Ifelse(var(1)=1,69,251), 231- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;--------------------------------------[ゲージ収縮処理]

[State 20000, ゲージ収縮]
type     = ModifyExplod
trigger1 = 1
ID       = 20500
scale    = 0.5, (0.5*power/1000)

[State 20000, ゲージ収縮]
type     = ModifyExplod
trigger1 = 1
ID       = 20501
scale    = 0.5, (0.5*(power-1000)/1000)

[State 20000, ゲージ収縮]
type     = ModifyExplod
trigger1 = 1
ID       = 20502
scale    = 0.5, (0.5*(power-2000)/1000)

[State 20000, ゲージ収縮]
type     = ModifyExplod
trigger1 = 1
ID       = 20503
scale    = 0.5, (0.5*(power-3000)/1000)

[State 20000, ゲージ収縮]
type     = ModifyExplod
trigger1 = 1
ID       = 20504
scale    = 0.5, (0.5*(power-4000)/1000)


;--------------------------------------[ゲージMAX時]

[state 20000, カードゲージ];1枚目ゲージ
type           = explod
TriggerAll     = NumExplod(20510)=0
Trigger1       = power >= 1000
anim           = 20500
ID             = 20510
Pos            = Ifelse(var(1)=1,14,306), 228- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];2枚目ゲージ
type           = explod
TriggerAll     = NumExplod(20511)=0
Trigger1       = power >= 2000
anim           = 20502
ID             = 20511
Pos            = Ifelse(var(1)=1,37,283), 225- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];3枚目ゲージ
type           = explod
TriggerAll     = NumExplod(20512)=0
Trigger1       = power >= 3000
anim           = 20501
ID             = 20512
Pos            = Ifelse(var(1)=1,48,272), 227- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];4枚目ゲージ
type           = explod
TriggerAll     = NumExplod(20513)=0
Trigger1       = power >= 4000
anim           = 20502
ID             = 20513
Pos            = Ifelse(var(1)=1,58,262), 229- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];5枚目ゲージ
type           = explod
TriggerAll     = NumExplod(20514)=0
Trigger1       = power >= 5000
anim           = 20501
ID             = 20514
Pos            = Ifelse(var(1)=1,69,251), 231- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;----------------------------------[使用可能時、光る外枠表示]

[state 20000, 使用可能];1枚目
type       = Explod
Triggerall = numexplod(20750) = 0
Trigger1   = power >= 1000
anim       = 20750
ID         = 20750
Pos        = Ifelse(var(1)=1,14,306), 228- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 使用可能];2枚目
type       = Explod
Triggerall = numexplod(20755) = 0
Trigger1   = power >= 2000
anim       = 20755
ID         = 20755
Pos        = Ifelse(var(1)=1,37,283), 225- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 使用可能];3枚目
type       = Explod
Triggerall = numexplod(20756) = 0
Trigger1   = power >= 3000
anim       = 20755
ID         = 20756
Pos        = Ifelse(var(1)=1,48,272), 227- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 使用可能];4枚目
type           = explod
TriggerAll     = NumExplod(20757)=0
Trigger1       = power >= 4000
anim           = 20755
ID             = 20757
Pos            = Ifelse(var(1)=1,58,262), 229- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, カードゲージ];5枚目
type           = explod
TriggerAll     = NumExplod(20758)=0
Trigger1       = power >= 5000
anim           = 20755
ID             = 20758
Pos            = Ifelse(var(1)=1,69,251), 231- (root,var(50))
postype        = Left
ownpal         = 1
bindtime       = -1
removetime     = -1
facing         = Ifelse(var(1)=1,1,-1)
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 9
PauseMoveTime  = 99999
SuperMoveTime  = 99999


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 1P側, 2P側共通  MAXカード 消去パート
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20510) > 0
Trigger1   = Power < 1000
ID         = 20510

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20511) > 0
Trigger1   = Power < 2000
ID         = 20511

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20512) > 0
Trigger1   = Power < 3000
ID         = 20512

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20513) > 0
Trigger1   = Power < 4000
ID         = 20513

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20514) > 0
Trigger1   = Power < 5000
ID         = 20514

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20750) > 0
Trigger1   = Power < 1000
ID         = 20750

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20755) > 0
Trigger1   = Power < 2000
ID         = 20755

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20756) > 0
Trigger1   = Power < 3000
ID         = 20756

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20757) > 0
Trigger1   = Power < 4000
ID         = 20757

[State 20000, RemoveExplod]
Type       = RemoveExplod
TriggerAll = NumExplod(20758) > 0
Trigger1   = Power < 5000
ID         = 20758

;--------------------------------------------------[ガードゲージ枠表示]

[state 20000, 1Pガードゲージ表示]  ;1P側ガードゲージ枠
type           = explod
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20800) = 0
anim           = 20800
ID             = 20800
Pos            = 132, 210- (root,var(50))
postype        = left
ownpal         = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 7
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 2Pガードゲージ表示]  ;2P側ガードゲージ枠
type           = explod
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20801) = 0
anim           = 20801
ID             = 20801
Pos            = -132, 210- (root,var(50))
postype        = right
ownpal         = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 7
PauseMoveTime  = 99999
SuperMoveTime  = 99999

;--------------------------------------------------[ガードゲージ表示]

[state 20000, 1Pガードゲージ]  ;1P側ガードゲージ
type           = explod
TriggerAll     = root,StateNo != 3001
Trigger1       = TeamSide = 1
Trigger1       = NumExplod(20802) = 0
anim           = 20802
ID             = 20802
Pos            = 132, 210- (root,var(50))
postype        = left
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, 2Pガードゲージ]  ;2P側ガードゲージ
type           = explod
TriggerAll     = root,StateNo != 3001
Trigger1       = TeamSide = 2
Trigger1       = NumExplod(20803) = 0
anim           = 20803
ID             = 20803
Pos            = -132, 210- (root,var(50))
postype        = right
ownpal         = 1
ontop          = 1
bindtime       = -1
removetime     = -1
scale          = 0.5,0.5
ignorehitpause = 1
SprPriority    = 8
PauseMoveTime  = 99999
SuperMoveTime  = 99999

[state 20000, ガードゲージ増減]
type     = RemoveExplod
trigger1 = root,StateNo = 3001
ID       = 20802

[state 20000, ガードゲージ増減]
type     = RemoveExplod
trigger1 = root,StateNo = 3001
ID       = 20803

[state 20000, ガードゲージ増減]
type     = ModifyExplod
trigger1 = 1
ID       = 20802
scale    = ((Root,Fvar(20))/1100)*0.5, 0.5

[state 20000, ガードゲージ増減]
type     = ModifyExplod
trigger1 = 1
ID       = 20803
scale    = ((Root,Fvar(20))/1100)*0.5, 0.5

;[State -2, ヘルパーexplod数]
;type      = DisplayToClipboard
;trigger1  = 1
;text      = "Explod=%d"
;params    = numexplod
;ignorehitpause = 1
