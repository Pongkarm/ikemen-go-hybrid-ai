


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;  ラウンド間処理
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 5900]
Type = S

;*************************************************************

;=====================================================
;霊力ゲージ・Ｙ座標調節
;=====================================================

[State 5900, Ｙ座標調節]
Type = VarSet
Trigger1 = Time = 0
Trigger1 = RoundsExisted = 0
trigger1 = MatchNo = 1
V = 50
Value = 0

;Value = ○  の部分に数値を半角で入力してください。
;数字が大きくなると画面上側に、マイナスならば下側に移動します。


;-------------------------------------------------[霊力設定]

[State 5900, 霊力設定] ;最初のラウンドだった場合、霊力をセットする
type     = VarSet
trigger1 = roundno = 1
fvar(10) = 1100

[State 5900, 霊力設定] ;最初のラウンドだった場合、霊力バイタルをセットする
type     = VarSet
trigger1 = roundno = 1
fvar(11) = 1100

[State 5900, 霊力設定] ;２ラウンド以降に初登場時に、霊力をセットする
type     = VarSet
Trigger1 = RoundNo > 1       ;ラウンド２以降で
Trigger1 = RoundsExisted = 0 ;初出場時
fvar(10) = 1100

[State 5900, 霊力設定] ;２ラウンド以降に初登場時に、霊力をセットする
type     = VarSet
Trigger1 = RoundNo > 1       ;ラウンド２以降で
Trigger1 = RoundsExisted = 0 ;初出場時
fvar(11) = 1100

[State 5900, 霊力設定] ;最初のラウンドだった場合、霊力をセットする
type     = VarSet
trigger1 = !time
fvar(20) = 1100

;-------------------------------------------------[変数初期化]

[State 5900, 霊力設定] ;霊力回復 抑制変数リセット
type     = VarSet
Trigger1 = !time
fvar(12) = 0

[State 5900, Varrangeset]
type = null;VarRangeSet
Trigger1 = Time = 0
last = 9
fvalue = 0

[State 5900, Card_random]
type = null;VarRangeSet
triggerall = roundsexisted = 0
trigger1 = MatchNo = 1
trigger2 = var(56) = 0
first = 38
last = 42
value = -1

[State 5900, エフェクト] ;オプションヘルパー
Type     = Helper
Trigger1 = time = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, 0
ID       = 12345
StateNo  = 12345
Name     = "profile"
Persistent    = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

;-------------------------------------------------[終了]
[State 5900, 無敵]
Type     = NotHitBy
Trigger1 = 1
value    = SCA
Time     = 1

[State 5900, ステート変更]
Type = ChangeState
Trigger1 = RoundNo=1
value = 190










[Statedef -2]
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
;常時監視-2ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; カウンターヒット判定
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[state -2, 変数] ;カウンター判定
type       = VarSet
TriggerAll = NumEnemy >= 1
trigger1   = Enemynear,Movetype != A
var(7)     = 0

[state -2, 変数] ;カウンター判定
type       = VarSet
TriggerAll = NumEnemy >= 1
trigger1   = Enemynear,Movetype  = A
var(7)     = 1

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 補正セット・リセット
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


;-------------------------------------------------[補正総合]

[State -2, 変数]
Type     = VarSet
Trigger1 = 1
IgnoreHitPause = 1
fvar(5)  = fvar(0)*fvar(1)*fvar(2)*fvar(3)*fvar(4)

;-------------------------------------------------[Rate補正]

[State -2, 変数]  ;初期値は100％（リセット）
Type     = VarSet
Trigger1 = FVar(0) != 1.00
Trigger1 = !(P2MoveType = H && (P2StateNo != [150,159]))
IgnoreHitPause = 1
fvar(0)  = 1

[State -2, 変数]  ;最小値は１％
Type     = VarSet
Trigger1 = FVar(0) < 0.01
IgnoreHitPause = 1
fvar(0)  = 0.01

;-------------------------------------------------[Rift Attack]
[state -2, 変数]  ;Rift Attack 解除
type     = VarSet
trigger1 = Enemynear,Movetype != H
fvar(1)  = 1

;-------------------------------------------------[Smash Attack]
[state -2, 変数]  ;Smash Attack 解除
type     = VarSet
trigger1 = Enemynear,Movetype != H
fvar(2)  = 1

;-------------------------------------------------[Chain Arts]
[state -2, 変数]  ;Chain Arts 解除
type     = VarSet
trigger1 = Enemynear,Movetype != H
fvar(3)  = 1

;-------------------------------------------------[Chain Spell]
[state -2, 変数]  ;Chain Spell 解除
type     = VarSet
trigger1 = Enemynear,Movetype != H
fvar(4)  = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; ハイジャンプ制御
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, 変数]  ;高速ジャンプ 入力時間設定
Type = VarSet
Trigger1 = Command = "高速ジャンプ"
V = 4
Value = 20

[State -2, 変数]  ;高速ジャンプ 入力時間減少
Type = VarAdd
Trigger1 = Var(4) > 0
V = 4
Value = -1

[State -2, 変数]
Type = VarSet
Trigger1 = Var(4) < 0
V = 4
Value = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 空中ダッシュ制御
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[state -2, 変数]  ;リセット
type = VarSet
trigger1 = StateType != A
var(5) = 2



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 受け身エフェクト表示
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, 効果音]
type       = playsnd
triggerall = Alive
triggerall = Time = 1
trigger1   = (stateno = 5201) || (stateno = 5210)
value      = s100,1

[state -2, エフェクト表示]
type        = Helper
TriggerAll  = NumHelper(4200) = 0
triggerall  = Alive
triggerall  = Time = 1
trigger1    = (stateno = 5201) || (stateno = 5210)
stateno     = 4200
ID          = 4200
name        = "Recovery"
sprpriority = 5
postype     = P1
pos         = 0,-30
BindTime    = -1
ownpal      = 0
ontop       = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;ガード中エフェクト表示
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, Helper]
Type        = Helper
TriggerAll  = NumHelper(4130) = 0
Trigger1    = StateNo = 150 
Trigger2    = StateNo = 152
Trigger3    = StateNo = 154
helpertype  = normal
name        = "guard"
ID          = 4130
pos         = 0,0
postype     = p1
stateno     = 4130
keyctrl     = 0
persistent  = 0
ownpal      = 1
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
Size.XScale   = .3
Size.YScale   = .75


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 霊力ゲージ用ヘルパー呼び出し
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[state -2, Helper]  ;霊力ゲージ用ヘルパー
Type     = Helper
Trigger1 = NumHelper(20000) = 0
OwnPal   = 1
PosType  = P1
Pos      = 0, 0
ID       = 20000
StateNo  = 20000
PauseMoveTime = 999999
SuperMoveTime = 999999
Name     = "gage"



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 霊力の管理
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

;-------------------------------------------------[霊力設定]

[State -2, 変数] ;霊力 自動回復
Type     = VarAdd
Trigger1 = FVar(12) = 0				;回復抑制時間が0
Trigger1 = FVar(10) < 220*floor(fvar(11)/220)	;現在の霊力 ＜ 現在の霊球数
fv       = 10
Value    = 6.4
;IgnoreHitPause = 1

[State -2, VarAdd];霊力回復無効時間減少
Type = VarAdd
Trigger1 = fVar(12) > 0		;何らかの霊力消費技の後
fv = 12
Value = -1
;IgnoreHitPause = 1

;-------------------------------------------------[霊力設定]

;霊力ゲージで使用した画像は２２枚。霊力を２２の倍数にすることで、
;表示が楽になる。

[State -2, 変数] ;霊力 最低値設定
Type     = VarSet
Trigger1 = Fvar(10) < 0
fv       = 10
Value    = 0
IgnoreHitPause = 1

[State -2, 変数] ;霊力 最大値設定
Type     = VarSet
Trigger1 = Fvar(10) > 1100
fV       = 10
Value    = 1100
IgnoreHitPause = 1


;-------------------------------------------------[霊力 バイタルソース]

;上と同様。 最大値を 210*5 としている。
;この値をfvar(10)が超えることはない。

[State -2, VarSet];霊球割れ時間減少
Type     = Varadd
Trigger1 = Fvar(11) < 1100
FV       = 11
Value    = Fvar(15)
;IgnoreHitPause = 1

[State -2, 変数] ;霊力バイタル 最低値設定
Type     = VarSet
Trigger1 = Fvar(11) < 0
fv       = 11
Value    = 0
IgnoreHitPause = 1

[State -2, 変数] ;霊力バイタル 最大値設定
Type     = VarSet
Trigger1 = Fvar(11) > 1100
fV       = 11
Value    = 1100
IgnoreHitPause = 1

;-------------------------------------------------[破壊ゲージ量補正]

[State -2, 変数] ;16秒
Type      = VarSet
Trigger1  = floor(fvar(11)/220) = 4
FV        = 15
Value     = 0.2
IgnoreHitPause = 1

[State -2, 変数] ;12秒
Type      = VarSet
Trigger1  = floor(fvar(11)/220) = 3
FV        = 15
Value     = 0.3
IgnoreHitPause = 1

[State -2, 変数] ;8秒
Type      = VarSet
Trigger1  = floor(fvar(11)/220) = 2
FV        = 15
Value     = 0.46
IgnoreHitPause = 1

[State -2, 変数] ;5秒
Type      = VarSet
Trigger1  = floor(fvar(11)/220) = 1
FV        = 15
Value     = 0.7
IgnoreHitPause = 1

[State -2, 変数] ;3秒
Type      = VarSet
Trigger1  = floor(fvar(11)/220) = 0
FV        = 15
Value     = 1.2
IgnoreHitPause = 1

[State -2, 変数];ゲージ管理
type     = Varset
trigger1 = 1
fvar(13) = 220*floor(Fvar(11)/220)
ignorehitpause = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手側 ボーダークラッシュ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, 変数] ;霊力 自動回復
Type     = VarAdd
Trigger1 = FVar(21) = 0
Trigger1 = FVar(20) < 1100
fv       = 20
Value    = 6.4
;IgnoreHitPause = 1

[State -2, 変数];霊力回復無効時間減少
Type     = VarAdd
Trigger1 = fVar(21) > 0		;何らかの霊力消費技の後
fv       = 21
Value    = -1
;IgnoreHitPause = 1

[State -2, 変数] ;霊力 最低値設定
Type     = VarSet
Trigger1 = Fvar(20) < 0
fv       = 20
Value    = 0
IgnoreHitPause = 1

[State -2, 変数] ;霊力 最大値設定
Type     = VarSet
Trigger1 = Fvar(20) > 1100
fV       = 20
Value    = 1100
IgnoreHitPause = 1

;---------------------------------------[リセット]

[State -2, 変数] ;霊力 最低値設定
Type     = VarSet
trigger1 = NumEnemy > 0
Trigger1 = enemy,StateNo = 8000
fv       = 20
Value    = 1100
IgnoreHitPause = 1

[State -2, エフェクト]
Type           = Helper
trigger1       = NumEnemy > 0
Trigger1       = NumHelper(8005) = 0
Trigger1       = Enemy,StateNo = 8000
Trigger1       = (StateNo != 415) && (StateNo != 220) 
StateNo        = 8005
PosType        = P2
Pos            = 0, -30
Ownpal         = 1
ID             = 8005
Persistent     = 0
IgnoreHitPause = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; Limit設定
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;本体Var(10) ＝ リミット

;[State -2, Limit-ctrl];相手強制ダウン
;type       = TargetState
;TriggerAll = NumTarget = 1
;trigger1   = Numtarget
;trigger1   = var(10) >= 100
;trigger1   = Target,stateno != 8050
;value      = 8050

[State -2, Limit-Helper1];魔法陣用ヘルパー
Type       = Helper
TriggerAll = (NumEnemy = 1) ; 相手が一人の時だけ
Trigger1   = NumHelper(8250) = 0
Trigger1   = var(10) >= 100
Stateno    = 8250
ID         = 8250
Pos        = 0, 0
PosType    = P2
OwnPal     = 1
Keyctrl    = 0
;bindtime  = -1
SprPriority = 5

[State -2, Limit-Helper2];魔法陣用ヘルパー2
Type       = Helper
TriggerAll = (NumEnemy = 1) ; 相手が一人の時だけ
Trigger1   = NumHelper(8251) = 0
Trigger1   = var(10) >= 100
Stateno    = 8251
ID         = 8251
Pos        = 0, 0
PosType    = p2
OwnPal     = 1
Keyctrl    = 0
;bindtime  = -1
SprPriority = 6

;-------------------------------------------------[Limit値リセット]

[State -2, VarSet];初期値は0％
Type       = VarSet
trigger1   = (enemynear,movetype != H)
Trigger2   = Var(10) <= 0
Trigger3   = (NumEnemy >= 2) ;タッグモードはサポート対象外 
Trigger4   = (NumTarget)
Trigger4   = (Target,StateNo = 5150)
Trigger5   = RoundState >= 4
var(10)    = 0
IgnoreHitPause = 1




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 水形太極拳用 相手とのtan算出
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, 角度設定] ;シングル時:相手との角度を算出
Type     = VarSet
Trigger1 = (StateNo = 1021) && (Animelemtime(2) = 3)
Trigger2 = (StateNo = 1031) && (Animelemtime(2) = 3)
fvar(7)  = ATan((P2dist Y +40+Enemynear,const(size.mid.pos.y))/(P2Dist X -10 + 0.0001))
IgnoreHitPause = 1

[State -2, 角度変更]
Type     = Varset
Trigger1 = 1
fvar(8)  = -(fvar(7)*180/Pi)


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 虎勁 猛虎内勁 用
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, 持続時間] ;虎勁
Type     = VarAdd
Trigger1 = Var(16) > 0		;何らかの霊力消費技の後
v        = 16
Value    = -1
IgnoreHitPause = 1

[State -2, 持続時間] ;虎勁 最低値設定
Type     = VarSet
Trigger1 = var(16) < 0
v        = 16
Value    = 0
IgnoreHitPause = 1

[State -2, カラー変更]
type       = PalFX
triggerall = !IsHelper
trigger1   = var(16) > 0
time       = 1
;Mul       = 256-Var(2),256-Var(2),256-Var(2)
add        = Ceil(50+40*sin(var(16)/8)), Ceil(50+40*sin(var(16)/7)), Ceil(50+40*sin(var(16)/8))
invertall  = 0
color      = 250
ignorehitpause = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 各スキル レベルアップ判定
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, 変数] ;レベル上限
Type     = VarSet
Trigger1 = fvar(30) > 4
fv       = 30
Value    = 4
IgnoreHitPause = 1

[State -2, 変数] ;レベル上限
Type     = VarSet
Trigger1 = fvar(31) > 4
fv       = 31
Value    = 4
IgnoreHitPause = 1

[State -2, 変数] ;レベル上限
Type     = VarSet
Trigger1 = fvar(32) > 4
fv       = 32
Value    = 4
IgnoreHitPause = 1

[State -2, 変数] ;レベル上限
Type     = VarSet
Trigger1 = fvar(33) > 4
fv       = 33
Value    = 4
IgnoreHitPause = 1


[State -2, 変数] ;[236] レベルアップ
Type     = VarAdd
Trigger1   = StateNo = 1000 && (StateTime = 1)       ;芳波 B
Trigger2   = StateNo = 1010 && (StateTime = 1)       ;芳波 C
Trigger3   = StateNo = 1021 && (StateTime = 1)       ;水平太極拳 B
Trigger4   = StateNo = 1031 && (StateTime = 1)       ;水平太極拳 C
Trigger5   = StateNo = 1040 && (StateTime = 1)       ;彩雨 B
Trigger6   = StateNo = 1050 && (StateTime = 1)       ;彩雨 C
Trigger7   = StateNo = 1045 && (StateTime = 1)       ;彩雨 B (空中)
Trigger8   = StateNo = 1055 && (StateTime = 1)       ;彩雨 C (空中)
fv       = 30
Value    = 0.4
IgnoreHitPause = 1

[State -2, 変数] ;[623] レベルアップ
Type     = VarAdd
Trigger1   = StateNo = 1100&& (StateTime = 1)        ;紅砲 B
Trigger2   = StateNo = 1110&& (StateTime = 1)        ;紅砲 C
Trigger3   = StateNo = 1120&& (StateTime = 1)        ;紅寸勁 B
Trigger4   = StateNo = 1130&& (StateTime = 1)        ;紅寸勁 C
Trigger5   = StateNo = 1140&& (StateTime = 1)        ;虎勁 B
Trigger6   = StateNo = 1150&& (StateTime = 1)        ;虎勁 C
fv       = 31
Value    = 0.4
IgnoreHitPause = 1

[State -2, 変数] ;[214] レベルアップ
Type     = VarAdd
Trigger1   = StateNo = 1200&& (StateTime = 1)        ;螺光歩 B
Trigger2   = StateNo = 1210&& (StateTime = 1)        ;螺光歩 C
Trigger3   = StateNo = 1220&& (StateTime = 1)        ;烈虹拳 B 最終弾
Trigger4   = StateNo = 1230&& (StateTime = 1)        ;烈虹拳 C 最終弾
Trigger5   = StateNo = 1240&& (StateTime = 1)        ;降華蹴 B
Trigger6   = StateNo = 1250&& (StateTime = 1)        ;降華蹴 C 
Trigger7   = StateNo = 1245&& (StateTime = 1)        ;降華蹴 B(空中)
Trigger8   = StateNo = 1255&& (StateTime = 1)        ;降華蹴 C(空中)
fv       = 32
Value    = 0.4
IgnoreHitPause = 1

[State -2, 変数] ;[22] レベルアップ
Type     = Varadd
Trigger1   = StateNo = 1300&& (StateTime = 1)       ;黄震脚 B
Trigger2   = StateNo = 1310&& (StateTime = 1)       ;黄震脚 C
Trigger3   = StateNo = 1320&& (StateTime = 1)       ;地龍波 B
Trigger4   = StateNo = 1330&& (StateTime = 1)       ;地龍波 C
Trigger5   = StateNo = 1340&& (StateTime = 1)       ;天龍脚 B
Trigger6   = StateNo = 1350&& (StateTime = 1)       ;天龍脚 C 
fv       = 33
Value    = 0.4
IgnoreHitPause = 1



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; スキルキャンセル判定
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, キャンセル可能判定]
Type       = VarSet
v          = 49
Value      = 1
Trigger1   = StateNo = 1000&& (Time > 26)       ;芳波 B
Trigger2   = StateNo = 1010&& (Time > 61)       ;芳波 C
Trigger3   = StateNo = 1100&& (Movecontact=1)   ;紅砲 B
Trigger4   = StateNo = 1110&& (Movecontact=1)   ;紅砲 C
Trigger5   = StateNo = 1200&& (Movecontact=1)   ;螺光歩 B
Trigger6   = StateNo = 1210&& (Movecontact=1)   ;螺光歩 C
Trigger7   = StateNo = 1300&& (Time > 16)       ;黄震脚 B
Trigger8   = StateNo = 1305&& (Time > 20)       ;黄震脚 B(H)
Trigger9   = StateNo = 1310&& (Time > 24)       ;黄震脚 C
Trigger10  = StateNo = 1315&& (Time > 19)       ;黄震脚 C(H)

Trigger11  = StateNo = 1021&& (Time > 21)       ;水形太極拳 B
Trigger12  = StateNo = 1031&& (Time > 21)       ;水形太極拳 C
Trigger13  = StateNo = 1120&& (Movecontact=1)     ;紅寸勁 B
Trigger14  = StateNo = 1130&& (Movecontact=1)     ;紅寸勁 C
Trigger15  = StateNo = 1222&& (Time > 11)       ;烈虹拳 B 最終弾
Trigger16  = StateNo = 1232&& (Time > 11)       ;烈虹拳 C 最終弾
Trigger17  = StateNo = 1320&& (Time > 16)       ;地龍波 B
Trigger18  = StateNo = 1325&& (Time > 19)       ;地龍波 B(H)
Trigger19  = StateNo = 1330&& (Time > 16)       ;地龍波 C
Trigger20  = StateNo = 1335&& (Time > 19)       ;地龍波 C(H)

Trigger21  = StateNo = 1041&& (var(0)>=20)      ;彩雨 B
Trigger22  = StateNo = 1051&& (var(0)>=25)      ;彩雨 C
Trigger23  = StateNo = 1046&& (var(0)>=20)      ;彩雨 B (空中)
Trigger24  = StateNo = 1056&& (var(0)>=25)      ;彩雨 C (空中)
Trigger25  = StateNo = 1140&& (Time > 7 )       ;虎勁 B
Trigger26  = StateNo = 1150&& (Time > 9 )       ;虎勁 C
Trigger27  = StateNo = 1240&& (Movecontact=1)   ;降華蹴 B
Trigger28  = StateNo = 1250&& (Movecontact=1)   ;降華蹴 C 
Trigger29  = StateNo = 1245&& (Movecontact=1)   ;降華蹴 B(空中)
Trigger30  = StateNo = 1255&& (Movecontact=1)   ;降華蹴 C(空中)
Trigger31  = StateNo = 1340&& (Movecontact=1)   ;天龍脚 B
Trigger32  = StateNo = 1350&& (Movecontact=1)   ;天龍脚 C 



[State -2, キャンセル可能判定];リセット
Type       = VarSet
v          = 49
Value      = 0
Trigger1   = StateNo = 1000&& (StateTime = 1)        ;芳波 B
Trigger2   = StateNo = 1010&& (StateTime = 1)        ;芳波 C
Trigger3   = StateNo = 1100&& (StateTime = 1)        ;紅砲 B
Trigger4   = StateNo = 1110&& (StateTime = 1)        ;紅砲 C
Trigger5   = StateNo = 1200&& (StateTime = 1)        ;螺光歩 B
Trigger6   = StateNo = 1210&& (StateTime = 1)        ;螺光歩 C
Trigger7   = StateNo = 1300&& (StateTime = 1)        ;黄震脚 B
Trigger8   = StateNo = 1305&& (StateTime = 1)        ;黄震脚 B(H)
Trigger9   = StateNo = 1310&& (StateTime = 1)        ;黄震脚 C
Trigger10  = StateNo = 1315&& (StateTime = 1)        ;黄震脚 C(H)

Trigger11  = StateNo = 1020&& (StateTime = 1)        ;水平太極拳 B
Trigger12  = StateNo = 1030&& (StateTime = 1)        ;水平太極拳 C
Trigger13  = StateNo = 1120&& (StateTime = 1)        ;紅寸勁 B
Trigger14  = StateNo = 1130&& (StateTime = 1)        ;紅寸勁 C
Trigger15  = StateNo = 1220&& (StateTime = 1)        ;烈虹拳 B 最終弾
Trigger16  = StateNo = 1230&& (StateTime = 1)        ;烈虹拳 C 最終弾
Trigger17  = StateNo = 1320&& (StateTime = 1)        ;地龍波 B
Trigger18  = StateNo = 1325&& (StateTime = 1)        ;地龍波 B(H)
Trigger19  = StateNo = 1330&& (StateTime = 1)        ;地龍波 C
Trigger20  = StateNo = 1335&& (StateTime = 1)        ;地龍波 C(H)

Trigger21  = StateNo = 1040&& (StateTime = 1)        ;彩雨 B
Trigger22  = StateNo = 1050&& (StateTime = 1)        ;彩雨 C
Trigger23  = StateNo = 1045&& (StateTime = 1)        ;彩雨 B (空中)
Trigger24  = StateNo = 1055&& (StateTime = 1)        ;彩雨 C (空中)
Trigger25  = StateNo = 1140&& (StateTime = 1)        ;虎勁 B
Trigger26  = StateNo = 1150&& (StateTime = 1)        ;虎勁 C
Trigger27  = StateNo = 1240&& (StateTime = 1)        ;降華蹴 B
Trigger28  = StateNo = 1250&& (StateTime = 1)        ;降華蹴 C 
Trigger29  = StateNo = 1245&& (StateTime = 1)        ;降華蹴 B(空中)
Trigger30  = StateNo = 1255&& (StateTime = 1)        ;降華蹴 C(空中)
Trigger31  = StateNo = 1340&& (StateTime = 1)        ;天龍脚 B
Trigger32  = StateNo = 1350&& (StateTime = 1)        ;天龍脚 C 

[State -2, キャンセル可能判定]
Type       = VarSet
Trigger1   = MoveType != A
v          = 49
Value      = 0


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; スキルカード設定-自己修復
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(40) != [1,3]
var(40)  = 1

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(41) != [1,3]
var(41)  = 1

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(42) != [1,3]
var(42)  = 1

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(43) != [1,3]
var(43)  = 1

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(44) != [1,3]
var(44)  = 1

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(45) != [1,3]
var(45)  = 1

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(46) != [1,3]
var(46)  = 1

[State -2, 変数]
type     = Varset
trigger1 = roundState = 2
trigger1 = var(47) != [1,3]
var(47)  = 1







;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 大鵬墜撃拳 アーマーダメージ
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, ダメージ]
type     = LifeAdd
trigger1 = NumHelper(2920) > 0
value    = -(floor(0.5 * Helper(2920),var(0)))
ignorehitpause = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; カードゲージ管理
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


[State -2, 必殺技]
type       = PowerAdd
trigger1   = StateNo=1000 && Statetime = 1
trigger2   = StateNo=1010 && Statetime = 1
trigger3   = StateNo=1020 && Statetime = 1
trigger4   = StateNo=1030 && Statetime = 1
trigger5   = StateNo=1040 && Statetime = 1
trigger6   = StateNo=1045 && Statetime = 1
trigger7   = StateNo=1050 && Statetime = 1
trigger8   = StateNo=1055 && Statetime = 1

trigger9   = StateNo=1100 && Statetime = 1
trigger10  = StateNo=1110 && Statetime = 1
trigger11  = StateNo=1120 && Statetime = 1
trigger12  = StateNo=1130 && Statetime = 1
trigger13  = StateNo=1140 && Statetime = 1
trigger14  = StateNo=1150 && Statetime = 1

trigger15  = StateNo=1200 && Statetime = 1
trigger16  = StateNo=1210 && Statetime = 1
trigger17  = StateNo=1220 && Statetime = 1
trigger18  = StateNo=1230 && Statetime = 1
trigger19  = StateNo=1240 && Statetime = 1
trigger20  = StateNo=1245 && Statetime = 1
trigger21  = StateNo=1250 && Statetime = 1
trigger22  = StateNo=1255 && Statetime = 1

trigger23  = StateNo=1300 && Statetime = 1
trigger24  = StateNo=1310 && Statetime = 1
trigger25  = StateNo=1320 && Statetime = 1
trigger26  = StateNo=1330 && Statetime = 1
trigger27  = StateNo=1340 && Statetime = 1
trigger28  = StateNo=1350 && Statetime = 1
Value      = 100
ignorehitpause = 1

[State -2, ダメージ時]
type       = PowerAdd
triggerall = Movetype = H && stateno != [120,155]
trigger1   = GetHitVar(damage) != 0
Value      = Floor(GetHitVar(damage) / 2)
ignorehitpause = 1

[State -2, ガード時]
type       = PowerAdd
triggerall = (StateNo=150)||(StateNo=152)||(StateNo=154)
trigger1   = GetHitVar(hitshaketime) < 15
trigger1   = time=1
Value      = 30
ignorehitpause = 1

[State -2, ガード時]
type       = PowerAdd
triggerall = (StateNo=150)||(StateNo=152)||(StateNo=154)
trigger1   = GetHitVar(hitshaketime) < 22
trigger1   = time=1
Value      = 90
ignorehitpause = 1

[State -2, ガード時]
type       = PowerAdd
triggerall = (StateNo=150)||(StateNo=152)||(StateNo=154)
trigger1   = GetHitVar(hitshaketime) >= 22
trigger1   = time=1
Value      = 120
ignorehitpause = 1



;■■■■■■■■■■■■■■■■■■■■■■■■■
;	固め投げ等の防止
;　※GATT氏のSakuyaOSを参考にさせていただきました
;--------------------------------------------------
[State -2, NotHitBy]
Type = NotHitBy
Trigger1 = StateNo = [150, 159]
Value2 = , AT
Time = 8
IgnoreHitPause = 1

[State -2, NotHitBy]
Type = NotHitBy
Trigger1 = StateNo = [5000, 5030]
Trigger1 = StateType != A
Value2 = , NT
Time = 8
IgnoreHitPause = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	壁端跳び越し防止措置
;　※天地氏のＨＰを参考にさせていただきました
;--------------------------------------------------
[State -2, Width]
Type = Width
TriggerAll = FrontEdgeDist < 8
TriggerAll = MoveType != H
Trigger1 = StateNo != [3580,3581]
Edge = 3,


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; エフェクト消去
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2, RemoveExplod];紅砲用
Type       = RemoveExplod
TriggerAll = NumExplod(4115) > 0
Trigger1   = MoveType = H
ID = 4115

[State -2, RemoveExplod];蓮華掌用
Type       = RemoveExplod
TriggerAll = NumExplod(13050) > 0
Trigger1   = MoveType = H
Trigger1   = StateNo != 3003
ID = 4115





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; デバッグ表示
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -2,デバッグ表示 AI用]
Type = null;DisplayToClipboard
Trigger1 = 1;
text =  "P2X:%f,P2Y:%f,Vx%f,Vy%f,Pos=%d"
params = P2BodyDist x,P2BodyDist y,vel x,vel y, floor(Pos Y)
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -2, デバッグ表示]
Type = DisplayToClipBoard
Trigger1 = 1
Text     = "Fvar(20)=%f, Fvar(21)=%f, Rate:%f, Hit=%d, GetHitvar=%d"
Params   = fvar(20), fvar(21), fvar(0), var(2), floor(GetHitVar(fall.recovertime))
IgnoreHitPause = 1


;[State -2, デバッグ表示 レベル用]
;Type     = AppendToClipboard;DisplayToClipBoard
;Trigger1 = 1
;Text     = "Lv236=%d, Lv623=%d, Lv214=%d, Lv22=%d"
;Params   = floor(Fvar(30)), floor(Fvar(31)), floor(Fvar(32)), floor(Fvar(33))
;IgnoreHitPause = 1


;[State -2, デバッグレベルアップ]
;Type     = null
;Trigger1 = command ="start"
;Trigger1 = Fvar(33) < 5
;trigger1 = Fvar(30) := Fvar(30)+1
;trigger1 = Fvar(31) := Fvar(31)+1
;trigger1 = Fvar(32) := Fvar(32)+1
;trigger1 = Fvar(33) := Fvar(33)+1

;[State -2, デバッグレベルアップ]
;Type     = null
;Trigger1 = command ="start"
;Trigger1 = Fvar(30) >  4
;trigger1 = Fvar(30) := 0

;[State -2, デバッグレベルアップ]
;Type     = null
;Trigger1 = command ="start"
;Trigger1 = Fvar(31) >  4
;trigger1 = Fvar(31) := 0

;[State -2, デバッグレベルアップ]
;Type     = null
;Trigger1 = command ="start"
;Trigger1 = Fvar(32) >  4
;trigger1 = Fvar(32) := 0

;[State -2, デバッグレベルアップ]
;Type     = null
;Trigger1 = command ="start"
;Trigger1 = Fvar(33) >  4
;trigger1 = Fvar(33) := 0