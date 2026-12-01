
[Statedef -3]
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
; 常時監視-3 ステート
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝

;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 移動起き上がり 管理 
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

;---------------------------------------------------------[変数管理]

[State -3, 変数]  ;リセット
Type     = VarSet
Trigger1 = StateNo != [5100,5150]
Trigger1 = !Time
var(6)   = 0

[State -3, 変数]
Type       = VarSet
triggerall = !var(59)
TriggerAll = StateNo = [5100,5110]
Trigger1   = (Command = "holdfwd") && ((Command = "holdx")||(Command = "holda")||(Command = "holdb")||(Command = "holdc"))
var(6)     = 1

[State -3, 変数]
Type       = VarSet
triggerall = !var(59)
TriggerAll = StateNo = [5100,5110]
Trigger1   = (Command = "holdback") && ((Command = "holdx")||(Command = "holda")||(Command = "holdb")||(Command = "holdc"))
var(6)     = 2

;---------------------------------------------------------[ステート変更]
[State -3, ステート変更]
Type       = ChangeState
TriggerAll = Life > 0
TriggerAll = RoundState = 2
Trigger1   = Var(6) = 1
Trigger1   = (StateNo = 5120) && (time = 1)
Value      = 5130

[State -3, ステート変更]
Type       = ChangeState
TriggerAll = Life > 0
TriggerAll = RoundState = 2
Trigger1   = Var(6) = 2
Trigger1   = (StateNo = 5120) && (time = 1)
Value      = 5135

;---------------------------------------------------------[AI用]
[State -3, 移動起き上がり-前]
type       = Changestate
Value      = 5130
TriggerAll = Var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (StateNo = 5120) && (time = 1)
TriggerAll = Var(58) = [0,70]
trigger1   = P2bodydist X <= 40 && backedgebodydist < 30


[State -3, 移動起き上がり-後]
type       = Changestate
Value      = 5135
TriggerAll = Var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (StateNo = 5120) && (time = 1)
TriggerAll = Var(58) = [30, 99]
trigger1 = backedgebodydist >= 30



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; 相手吹っ飛ばしやられ / エフェクト表示
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -3]  ;吹っ飛び激突
Type     = Helper
Trigger1 = NumHelper(8045) = 0
Trigger1 = NumTarget(8040) > 0
Trigger1 = Target(8040),Time = 1
Trigger1 = Target(8040),StateNo = 8042 || Target(8040),StateNo = 8052
StateNo  = 8045
PosType  = P1
Pos      = 0, 0
Ownpal   = 1
ID       = 8045


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; グレイズ処理パート
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -3, グレイズ発生] ;専用当たり判定
type       = Helper
triggerall = (Numhelper(9550)=0)
trigger1   = (StateNo = 41) ||((StateNo = 42)&&(Statetime<20))    ;ハイジャンプ時
trigger2   = (StateNo = 100)||(StateNo = 101)||(StateNo = 102)    ;前ダッシュ中
trigger3   = (StateNo = 105)||((StateNo = 106)&&(Statetime<24))   ;後ダッシュ中
trigger4   = (StateNo = 110)||(StateNo = 111)                     ;空中前ダッシュ中
trigger5   = (StateNo = 112)&&(Animelemtime(7)<0)                 ;空中前ダッシュ終了際
trigger6   = (StateNo = 115)||(StateNo = 116)                     ;空中後ダッシュ中
trigger7   = (StateNo = 117)&&(Animelemtime(7)<0)                 ;空中後ダッシュ終了際
trigger8   = (StateNo = [900, 910])                               ;飛翔中
trigger9   = (StateNo = 1250) && (time < 35) && (Vel Y < 0)       ;降華蹴C
trigger10  = (StateNo = 1255) && (time < 25) && (Vel Y < 0)       ;降華蹴JC
trigger11  = (StateNo = [950, 960])                               ;回避結界
helpertype = normal
name       = "glize"
ID         = 9950
pos        = 0,0
postype    = p1
stateno    = 9950
keyctrl    = 0
persistent = 0
ownpal     = 0
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
; | 先行入力処理 |
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

;---------------------------------------------[数値リセット]

[State -3, 変数]
type     = Varset
trigger1 = var(30) != 0
trigger1 = var(31) <= 0
var(30)  = 0
IgnoreHitPause = 1

;---------------------------------------------[受付時間減少]

[State -3, 変数]
type     = VarAdd
trigger1 = var(31) > 0
var(31)  = -1

[State -3, 変数]
type     = Varset
trigger1 = var(31) < 0
var(31)  = 0

;==============================================[技判別]

[State -1, 先行入力];ジャンプ
type       = VarSet
TriggerAll = !var(59)
trigger1   = command = "ハイジャンプ"
var(30)    = 40

[State -1, 先行入力];ダッシュ
type       = VarSet
TriggerAll = !var(59)
trigger1   = command = "FF"
var(30)    = 100

[State -1, 先行入力];バックステップ
type       = VarSet
TriggerAll = !var(59)
trigger1   = command = "BB"
var(30)    = 105

;----------------------------------------------[通常技]

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "a"
trigger1    = StateNo != 5120
var(30)     = 1

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "b"
trigger1    = StateNo != 5120
var(30)     = 2

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "c"
trigger1    = StateNo != 5120
var(30)     = 3

;----------------------------------------------[黄震脚・地龍波・天龍脚]

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "22B"
trigger1    = StateNo != 5120
var(30)     = 1300

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "22C"
trigger1    = StateNo != 5120
var(30)     = 1350

;----------------------------------------------[芳波・水形太極拳・彩雨]

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "236B"
trigger1    = StateNo != 5120
var(30)     = 1000

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "236C"
trigger1    = StateNo != 5120
var(30)     = 1050

;----------------------------------------------[螺光歩・烈虹拳・降華蹴]

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "214B"
trigger1    = StateNo != 5120
var(30)     = 1200

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "214C"
trigger1    = StateNo != 5120
var(30)     = 1250

;----------------------------------------------[紅砲・紅寸勁・虎勁]

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "623B"
trigger1    = StateNo != 5120
var(30)     = 1100

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "623C"
trigger1    = StateNo != 5120
var(30)     = 1150

;----------------------------------------------[霊撃・羽衣]

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "霊撃"
trigger1    = StateNo != 5120
var(30)     = 800

[State -3, 先行入力]
type = VarSet
TriggerAll  = !var(59)
trigger1    = command = "ガード反撃"
trigger1    = StateNo != 5120
var(30)     = 810

;---------------------------------------------[コマンド猶予時間]

[State -3, 変数]
Type        = VarSet
TriggerAll  = !Var(59)
Trigger1    = command = "a" || command = "b" || command = "c"
var(31)     = Ifelse(Movetype=H,2,5)

[State -3, 変数]
Type        = VarSet
TriggerAll  = !Var(59)
Trigger1    = command = "FF" || command = "BB"
Trigger2    = command = "ハイジャンプ"
var(31)     = Ifelse(Movetype=H,2,10)

[State -3, 変数]
Type        = VarSet
TriggerAll  = !Var(59)
;TriggerAll  = !Ctrl
Trigger1    = command = "猛虎内勁"
var(31)     = 2700

[State -3, 変数]
Type        = VarSet
TriggerAll  = !Var(59)
;TriggerAll  = !Ctrl
Trigger1    = command = "236B" || command = "236C"
Trigger2    = command = "214B" || command = "214C"
Trigger3    = command = "623B" || command = "623C"
Trigger4    = command = "22B"  || command = "22C" 
Trigger5    = command = "霊撃" || command = "ガード反撃" 
var(31)     = Ifelse(Movetype=H,2,10)


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 AI 起動パート
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -3, AIフラグセット]
type       = VarSet
var(59)    = 1
triggerAll = !var(59)
triggerAll = RoundState = [1,2]
Trigger1   = Command = "AI0" || Command = "AI1" || Command = "AI2"
Trigger2   = Command = "AI3" || Command = "AI4" || Command = "AI5"
Trigger3   = Command = "AI6" || Command = "AI7" || Command = "AI8"
Trigger4   = Command = "AI9" || Command = "AI10"|| Command = "AI11"
Trigger5   = Command = "AI12"|| Command = "AI13"|| Command = "AI14"
Trigger6   = Command = "AI15"|| Command = "AI16"|| Command = "AI17"
Trigger7   = Command = "AI18"|| Command = "AI19"|| Command = "AI20"
Trigger8   = Command = "AI21"|| Command = "AI22"|| Command = "AI23"
Trigger9   = Command = "AI24"|| Command = "AI25"|| Command = "AI26"
Trigger10  = Command = "AI27"|| Command = "AI28"|| Command = "AI29"
Trigger11  = Command = "AI30"|| Command = "AI31"|| Command = "AI32"
Trigger12  = Command = "AI33"|| Command = "AI34"|| Command = "AI35"
Trigger13  = Command = "AI36"|| Command = "AI37"|| Command = "AI38"
Trigger14  = Command = "AI39"|| Command = "AI40"|| Command = "AI41"
Trigger15  = Command = "AI42"|| Command = "AI43"|| Command = "AI44"
Trigger16  = Command = "AI45"|| Command = "AI46"|| Command = "AI47"
Trigger17  = Command = "AI48"|| Command = "AI49"
trigger18  = NumHelper(10000)>0
Trigger18  = Helper(10000),var(59)
;trigger19  = RoundState = 2   ;常時起動用

;Trigger19  = Command = "start"  ;デバッグ用



[State -3, AI停止]
Type       = VarSet
TriggerAll = Var(59) >= 1
Trigger1   = (RoundState = [0,1]) || (RoundState = 4)
Trigger2   = (Win = 1) || (Lose = 1) || (DrawGame = 1)
var(59)    = -Var(59)

[State -3, VarSet]
Type       = VarSet
TriggerAll = Var(59) <= -1
Trigger1   = (RoundState = 2 && Ctrl)
var(59)    = -Var(59)

;---------------------------------------------------------[起動用へるぱー]

[State -3, 式神起動用ヘルパー]
type    =helper
trigger1=!NumHelper(10000)
trigger1=roundstate=2
trigger1=alive
trigger1=!var(59)
Trigger1=(PrevStateNo=[190,192])||PrevStateNo=5900
Trigger1=ctrl&&stateno=0
helpertype=normal
name="AI"
stateno=10000
ID=10000
pos=9999,9999
keyctrl=1
pausemovetime=99999
supermovetime=99999
persistent = 0

;念のため↓も付けておく
[State -3, 関係無いステートに行かないように]
type=changestate
trigger1= ishelper(10000)
trigger1= stateno!=10000
value=10000


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 AI用 - 各種変数管理
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━


;--------------------------------------------------
;	AIランダム要素
;--------------------------------------------------
[State -3, VarRandom] ;AI行動百分率
Type       = VarRandom
TriggerAll = Var(59)
TriggerAll = StateNo != 120
Trigger1   = Time = 1
Trigger2   = Time %60= 1
Trigger2   = StateNo != 0 && StateNo != 50 && StateNo != 110 && StateNo != 115 && StateNo != 5210
Trigger3   = Time %30= 0
Trigger3   = StateNo = 0 || StateNo = 100 || StateNo = 105
Trigger4   = Time %25= 0
Trigger4   = (StateNo = [300,370]) || (StateNo = [500,570]) || (StateNo = [700,780])
Trigger5   = Time %30= 0
Trigger5   = (StateNo = [200,260]) || (StateNo = [400,450]) || (StateNo = [600,650])
V          = 58
Range      = 0, 99

;--------------------------------------------------
;	AIコンボ管理？
;--------------------------------------------------

[State -3, コンボ変数-解除]
Type       = Varset
Trigger1   = (RoundState = [0,1])
Trigger2   = (StateNo = 5150)
Trigger3   = (Enemynear,MoveType != H)
Trigger4   = (Enemynear,StateNo = [5120,5150])
var(57)    = 0
IgnoreHitPause = 1


;--------------------------------------------------
;	AI射撃-霊力判断
;--------------------------------------------------

[State -3, 霊力を温存しない]
Type     = VarSet
Trigger1 = fvar(10) > 880	;霊球*4
Trigger1 = fvar(11) = 1100	;破壊*0
Trigger2 = fvar(10) > 880	;霊球*4
Trigger2 = fvar(11)<= 880	;破壊*1
var(56)  = 0
IgnoreHitPause = 1

[State -3, 霊力を温存する]
Type     = VarSet
Trigger1 = fvar(10) < 440	;霊球 < 2
Trigger1 = fvar(11) = 1100	;破壊 = 0
Trigger2 = fvar(10) > 660	;霊球 < 3
Trigger2 = fvar(11)<= 880	;破壊 = 1
Trigger3 = fvar(11)<= 660	;破壊 = 2
var(56)  = 1
IgnoreHitPause = 1

;--------------------------------------------------
;	AIガード用？
;--------------------------------------------------

[State -3, VarSet] ;相手のHelperカウント
Type       = VarSet
TriggerAll = TeamMode != Simul
TriggerAll = fvar(37) = 0
Trigger1   = Enemy, NumHelper > 0
Trigger1   = RoundState = 2
fvar(37)   = Enemy,NumHelper
IgnoreHitPause = 1

[State -3, VarSet];基本
Type     = VarSet
Trigger1 = 1
fvar(38) = IfElse(P2StateType=C, 1, 0)
IgnoreHitPause = 1


;-----------------------------------------------------
;	タッグ時 相手識別
;------------------------------------------------------

[State -2, 変数]
type     = Varset
trigger1 = NumEnemy = 1
trigger2 = NumEnemy > 1
trigger2 = EnemyNear,Alive
var(55)  = 0
ignorehitpause = 1

[State -2, 変数]
type     = varset
trigger1 = NumEnemy > 1
trigger1 = !EnemyNear,Alive
var(55)  = 1
ignorehitpause = 1


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	| 切り返し / ガード |
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -3, 受け身]
Type     = ChangeState
Value    = 5210
Trigger1 = Var(59>=1)
Trigger1 = Alive
Trigger1 = StateType = A
Trigger1 = MoveType = H
Trigger1 = StateNo != [120,159]
Trigger1 = CanRecover
Trigger1 = (P2BodyDist X > 50)
Trigger1 = random%50 = [0, 5]

[State -3, 彩光風鈴];地対空
Type       = ChangeState
Value      = 2500
TriggerAll = (Var(59)>=1) && (RoundState = 2)
TriggerAll = Alive
TriggerAll = StateType != A
TriggerAll = Power >= 4000
TriggerAll = P2BodyDist X = [-50, 50]
TriggerAll = P2BodyDist Y = [-70, 0]
TriggerAll = (enemynear(var(55)),MoveType = A) && (enemynear(var(55)),Statetype = A)
TriggerAll = (var(58) = [0, 30]) || Life < 300
Trigger1   = Ctrl

[State -3, 大鵬拳];地対空
Type       = ChangeState
Value      = 2300
TriggerAll = (Var(59)>=1) && (RoundState = 2)
TriggerAll = Alive
TriggerAll = StateType != A
TriggerAll = Power >= 3000
TriggerAll = P2BodyDist X = [10, 50]
TriggerAll = P2BodyDist Y = [-60, 0]
TriggerAll = (enemynear(var(55)),MoveType = A) && (enemynear(var(55)),Statetype = A)
TriggerAll = (var(58) = [30, 60]) || Life < 300
Trigger1   = Ctrl


[State -3, 大鵬撃墜拳];暴れ
Type       = ChangeState
Value      = 2900
TriggerAll = (Var(59)>=1) && (RoundState = 2)
TriggerAll = Alive
TriggerAll = StateType != A
TriggerAll = Power >= 5000
TriggerAll = P2BodyDist X = [10, 55]
TriggerAll = P2BodyDist Y = [-40, 0]
TriggerAll = (enemynear(var(55)),MoveType = A) && (enemynear(var(55)),Statetype != A)
Trigger1   = Ctrl
Trigger1   = (var(58) = [30, 60]) || Life < 250
Trigger2   = Ctrl
trigger2   = (PrevStateno = [120, 155]) || PrevStateno = [5000, 5270]
trigger2   = BackEdgeBodyDist < 65
Trigger2   = (var(58) = [0, 60]) || Life < 250


[State -3, バックステップ]
Type       = ChangeState
Value      = 105
TriggerAll = (Var(59)>=1) && (RoundState = 2)
TriggerAll = StateType != A
TriggerAll = Alive
TriggerAll = P2BodyDist X = [-5, 90]
TriggerAll = (enemynear(var(55)),StateNo=[200,699])||enemynear(var(55)),HitDefAttr=SCA,AT
TriggerAll = BackEdgeDist > 80
TriggerAll = enemynear(var(55)),Vel x < 3
TriggerAll = enemynear(var(55)),MoveType = A
TriggerAll = var(58) = [70, 80]
TriggerAll = enemynear(var(55)),Time>=30 ||(!Time&&random<= 200)
TriggerAll = Ctrl
Trigger1   = enemynear(var(55)),Time>=50 ||(random <= 100)
Trigger2   = (PrevStateNo=[5000,5270])
Trigger3   = (PrevStateNo=[120,159])



;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	| ガード |
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[State -3, ガード]
Type       = ChangeState
Value      = 120
TriggerAll = Var(59) >= 1
TriggerAll = RoundState=2
TriggerAll = StateNo!=[120,155]
TriggerAll = Ctrl || (StateNo = 102)
TriggerAll = (inguarddist) || (enemynear(var(55)),movetype=A) || (P2movetype = A)
Trigger1   =! enemynear(var(55)),HitDefAttr = ,NT,ST,HT
Trigger1   = Random =[0, 700]
Trigger2   =! enemynear(var(55)),HitDefAttr = ,NT,ST,HT
Trigger2   = P2BodyDist X>90 || enemynear(var(55)),Time>50
Trigger2   = Random=[0, 700]
Trigger3   = Enemy,NumHelper > 0 || Enemy,NumProj > 0		;相手が出したHelperまたはProjが一個以上あるとき
Trigger3   = Random = [0,700]
Trigger4   = Enemy,NumHelper > 0							;相手が出したHelperが一個以上あるとき
Trigger4   = Enemy,NumHelper > fvar(37)

[State -3, 龍魚の羽衣]
Type       = ChangeState
value      = 810
TriggerAll = Var(59) >= 1
TriggerAll = Alive && RoundState = 2
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = statetype != A
TriggerAll = power >= 2000						;カードゲージ
TriggerAll = stateno = [150,159]
TriggerAll = Time > 0
Trigger1   = P2bodyDist X = [0, 45]
Trigger1   = P2StateNo != [5100,5129]
trigger1   = var(58) = [0, 20]
Trigger1   = Time > 7
trigger1   = BackEdgeBodyDist < 45

[State -3, 水形太極拳]
type       = Changestate
value      = 1020
triggerall = var(59) >= 1
TriggerAll = Alive && RoundState = 2
triggerall = ctrl || (StateNo = 102)
triggerall = statetype != A
triggerAll = P2bodydist X >= 180
triggerAll = var(58) = [0, 30]
triggerAll = fvar(10) >= (220*3)
triggerAll = Inguarddist
trigger1 = enemynear,numproj >= 1
Trigger2 = Enemy,NumHelper > 0							;相手が出したHelperが一個以上あるとき
Trigger2 = Enemy,NumHelper > fvar(37)
trigger3 = enemynear,HitDefAttr=SCA,NP,SP,HP
trigger4 = helper,HitDefAttr=SCA,NP,SP,HP


;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	| 起き攻め |
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

[state -3, 起き攻め C射撃] ;ホールド処理
type  = ChangeState
value = 355
TriggerAll = (Var(59)) && (RoundState = 2)
TriggerAll = Alive
TriggerAll = statetype != A
TriggerAll = !InGuardDist
Trigger1   = StateNo  = 350 && (Time = 8)
Trigger1   = (enemynear(var(55)),StateType = L) || (enemynear(var(55)),StateNo = 5110)
Trigger1   = random < 500

[State -3, 起き攻め C射撃 (通常)]
Type       = ChangeState
value      = 350
TriggerAll = (Var(59)>=1) && (RoundState = 2)
TriggerAll = Alive
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
TriggerAll = var(56) = 0 ; 霊力温存フラグ
TriggerAll = !InGuardDist
Trigger1   = Ctrl || (StateNo = 102)
Trigger1   = var(58) = [50, 90]
Trigger1   = (P2BodyDist X = [100,150])
Trigger1   = (enemynear(var(55)),Stateno = [5120, 5199]) && enemynear(var(55)),AnimTime = [-8,-4]

[State -1, 起き攻め ダッシュ]
type       = ChangeState
value      = 100
TriggerAll = (Var(59)>=1) && (RoundState = 2)
TriggerAll = Alive
TriggerAll = StateType != A
TriggerAll = !InGuardDist
Trigger1   = var(58) = [0, 30]
trigger1   = P2BodyDist X >= 170
Trigger1   = (enemynear(var(55)),StateType = L) || (enemynear(var(55)),StateNo = 5110)
trigger1   = ctrl

[State -1, 起き攻め A]
type       = ChangeState
value      = 200
TriggerAll = (Var(59)>=1) && (RoundState = 2)
TriggerAll = Alive
TriggerAll = StateType != A
TriggerAll = !InGuardDist
triggerall = ctrl || (StateNo = 102)
Trigger1   = var(58) = [0, 50]
Trigger1   = (enemynear(var(55)),Stateno = [5120, 5199]) && (enemynear(var(55)),AnimTime = [-8,-4])
trigger1   = (P2BodyDist X = [0,25])




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	| コンボパターン |
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

;====================================[最優先コンボパターン]


[state -3, J8A>JC>降華蹴B]
type       = ChangeState
value      = 1245
TriggerAll = var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype = A
TriggerAll = fvar(10) >= 220					;霊力
Trigger1   = var(57)=1
Trigger1   = (StateNo=750)&&(Time > 27) 

[state -3, J8A>JC]
type       = ChangeState
value      = 750
TriggerAll = Var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = fvar(10) > 220
Trigger1   = var(57)=1
trigger1   = p2bodydist X = [10, 70]
trigger1   = p2bodydist Y = [-60, 60]
Trigger1   = StateNo = 630 && MoveHit

[state -3, JA>J8A];霊力浪費パターン
type       = ChangeState
value      = 630
TriggerAll = Var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = fvar(10) > 440
Trigger1   = var(57)=1
trigger1   = p2bodydist X = [0, 70]
trigger1   = p2bodydist Y = [-70, 30]
Trigger1   = StateNo = 600 && MoveHit
Trigger1   = Random < 400

[state -3, J6A>JB]
type       = ChangeState
value      = 700
TriggerAll = Var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = fvar(10) > 220
Trigger1   = var(57)=1
trigger1   = p2bodydist X = [10, 70]
trigger1   = p2bodydist Y = [-40, 80]
Trigger1   = StateNo = 610 && MoveHit

[state -3, JA>J6A]
type       = ChangeState
value      = 610
TriggerAll = Var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
Trigger1   = var(57)=1
trigger1   = p2bodydist X = [0, 90]
trigger1   = p2bodydist Y = [-50, 40]
Trigger1   = StateNo = 600 && MoveHit

[state -3, JA]
type       = ChangeState
value      = 600
TriggerAll = Var(59)>0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
triggerAll = enemynear(var(55)),Statetype != L
triggerAll = !inguarddist
triggerAll = Ctrl
Trigger1   = var(57)=1
trigger1   = p2bodydist X = [0, 60]
trigger1   = (p2bodydist Y = [-50, 40])

[state -3, AAA>2B>HC>hjc]
type       = ChangeState
value      = 41
TriggerAll = var(59) > 0
TriggerAll = statetype != A
Trigger1   = var(57)=1
Trigger1   = (StateNo=355)&&(Time > 34)

[state -3, AAA>2B>HC]
type       = ChangeState
value      = 355
TriggerAll = var(59) > 0
TriggerAll = statetype != A
Trigger1   = var(57)=1
Trigger1   = StateNo  = 350 && Time = 8

[State -3, AAA>2B>C];★
type       = Changestate
value      = 350
TriggerAll = var(59) > 0
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 440
Trigger1   = var(57)=1
Trigger1   = StateNo = 500 && (Time > 12)



[state -3, 2B>hjc>J8A]
type       = ChangeState
value      = 630
TriggerAll = var(59) > 0
TriggerAll = statetype = A
triggerAll = Ctrl
Trigger1   = var(57)=2
trigger1   = p2bodydist X = [0, 60]
trigger1   = (p2bodydist Y = [-50, 40])

[state -3, 3A>2B>hjc]
type       = ChangeState
value      = 41
TriggerAll = var(59) > 0
TriggerAll = statetype != A
Trigger1   = var(57)=2
Trigger1   = (StateNo=500)&&(Time > 13)

[State -3, 3A>2B];★
type       = Changestate
value      = 500
TriggerAll = var(59) > 0
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
Trigger1   = var(57)=2
Trigger1   = StateNo = 410 && Movehit



;====================================


;------------------------------------[連携スペルカード]


[state -3, 彩光蓮華掌]
type       = ChangeState
value      = 3000
TriggerAll = var(59) > 0
TriggerAll = statetype != A
TriggerAll = Power >= 5000
triggerAll = EnemyNear(var(55)),StateType != L
triggerAll = EnemyNear(var(55)),MoveType = H
triggerAll = EnemyNear(var(55)),Stateno != [150, 159]
TriggerAll = (random < 400)
Trigger1   = (Var(58)=[60,70])
Trigger1   = (StateNo = 203) && (Movehit)

Trigger2   = StateNo = 360 && (Time > 30)
trigger2   = (P2Movetype=H)
trigger2   = P2bodydist X = [60, 160]
trigger2   = P2Dist Y = [-70, -50]


[state -3, 彩光乱舞]
type       = ChangeState
value      = 2500
TriggerAll = var(59) > 0
TriggerAll = statetype != A
TriggerAll = Power >= 3000
triggerAll = EnemyNear(var(55)),StateType != L
triggerAll = EnemyNear(var(55)),MoveType = H
triggerAll = EnemyNear(var(55)),Stateno != [150, 159]
TriggerAll = (random < 400)
Trigger1   = (StateNo = 203) && (Movehit)
Trigger2   = (StateNo = 205) && (Movehit)
Trigger3   = (StateNo = 410) && (Movehit)
Trigger4   = (StateNo = 415) && (Movehit)


[state -3, 地龍天龍脚]
type       = ChangeState
value      = 2400
TriggerAll = var(59) > 0
TriggerAll = statetype != A
TriggerAll = Power >= 3000
triggerAll = EnemyNear(var(55)),StateType != L
triggerAll = EnemyNear(var(55)),MoveType = H
triggerAll = EnemyNear(var(55)),Stateno != [150, 159]
TriggerAll = (random < 400)
Trigger1   = (Var(58)=[30,99])
Trigger1   = (StateNo = 203) && (Movehit)
Trigger2   = (Var(58)=[0,40])
Trigger2   = (StateNo = 230) && (Movehit)
Trigger3   = (Var(58)=[0,60])
Trigger3   = (StateNo = 250) && (Movehit)


[state -3, 星脈地転弾]
type       = ChangeState
value      = 2800
TriggerAll = var(59) > 0
TriggerAll = statetype != A
TriggerAll = Power >= 5000
triggerAll = EnemyNear(var(55)),StateType != L
triggerAll = EnemyNear(var(55)),MoveType = H
triggerAll = EnemyNear(var(55)),Stateno != [150, 159]
TriggerAll = (random < 400)
Trigger1   = (StateNo = 220) && (Movehit)
Trigger2   = (StateNo = 225) && (Movehit)
Trigger3   = (StateNo = 230) && (Movehit)
Trigger4   = (StateNo = 203) && (Movehit) && (Var(58)=[0,30])
Trigger5   = (StateNo = 205) && (Movehit) && (Var(58)=[30,60])


[state -3, 星脈弾]
type       = ChangeState
value      = 2200
TriggerAll = var(59) > 0
TriggerAll = statetype != A
TriggerAll = Power >= 3000
triggerAll = EnemyNear(var(55)),StateType != L
triggerAll = EnemyNear(var(55)),MoveType = H
triggerAll = EnemyNear(var(55)),Stateno != [150, 159]
TriggerAll = (random < 400)
Trigger1   = (StateNo = 205) && (Movehit)


[state -3, 彩光風鈴]
type       = ChangeState
value      = 2000
TriggerAll = var(59) > 0
TriggerAll = statetype != A
TriggerAll = Power >= 2000
triggerAll = EnemyNear(var(55)),StateType != L
triggerAll = EnemyNear(var(55)),MoveType = H
triggerAll = EnemyNear(var(55)),Stateno != [150, 159]
TriggerAll = (random < 100)
triggerAll = P2bodyDist X = [0, 70]
Trigger1   = (StateNo = 203) && (Movehit)
Trigger2   = (StateNo = 205) && (Movehit)
Trigger3   = (StateNo = 410) && (Movehit)
Trigger4   = (StateNo = 415) && (Movehit)


[state -3, 大鵬拳]
type       = ChangeState
value      = 2300
TriggerAll = var(59) > 0
TriggerAll = statetype != A
TriggerAll = Power >= 3000
triggerAll = EnemyNear(var(55)),StateType != L
triggerAll = EnemyNear(var(55)),MoveType = H
triggerAll = EnemyNear(var(55)),Stateno != [150, 159]
TriggerAll = (random < 400)
triggerAll = P2bodyDist X = [0, 60]
TriggerAll = P2BodyDist Y = [-90, 0]
Trigger1   = (StateNo = 1300)&&(Time > 16)&&(fvar(33)>=1)       ;黄震脚 B
Trigger2   = (StateNo = 1305)&&(Time > 20)&&(fvar(33)>=1)       ;黄震脚 B(H)
Trigger3   = (StateNo = 1310)&&(Time > 24)&&(fvar(33)>=1)       ;黄震脚 C
Trigger4   = (StateNo = 1315)&&(Time > 19)&&(fvar(33)>=1)       ;黄震脚 C(H)



;------------------------------------[AAAAからの連携]

[State -3, AAAA>B降華蹴]
Type       = ChangeState
Value      = 1240
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
Trigger1   = var(58) = [0,30]
Trigger1   = StateNo = 203
Trigger1   = MoveHit

[State -3, AAAA>C天龍脚]
Type       = ChangeState
Value      = 1350
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
Trigger1   = var(58) = [30,50]
Trigger1   = StateNo = 203
Trigger1   = MoveHit

[State -3, AAAA>B黄震脚]
Type       = ChangeState
Value      = 1300
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
Trigger1   = var(58) = [50,60]
Trigger1   = StateNo = 203
Trigger1   = Movecontact

[State -3, AAAA>C紅砲]
Type       = ChangeState
Value      = 1110
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
Trigger1   = var(58) = [60,70]
Trigger1   = StateNo = 203
Trigger1   = MoveHit

[State -3, AAAA>B黄震脚];ガード崩し
Type       = ChangeState
Value      = 1300
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
TriggerAll = P2BodyDist X = [10, 60]
Trigger1   = random <= 200+((P2Statetype=S)*200)
Trigger1   = StateNo = 203
Trigger1   = MoveGuarded

[State -3, AAAA>B紅砲]
Type       = ChangeState
Value      = 1100
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
Trigger1   = random <= 200+((P2Statetype=C)*200)
Trigger1   = StateNo = 203
Trigger1   = MoveGuarded

[State -3, AAAA>C紅寸勁];ガード崩し
Type       = ChangeState
Value      = 1130
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) >= 220
Trigger1   = random <= 200
Trigger1   = StateNo = 203
Trigger1   = MoveGuarded


;------------------------------------[AAAからの連携]

[State -3, 2Bからのコンボルート]
Type       = Varset
triggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = fvar(10) > 660
TriggerAll = var(56) = 0 ; 霊力温存フラグ
Trigger1   = FrontEdgeDist < 90
Trigger1   = (StateNo = 202) && (MoveHit)
var(57)    = 1

[State -3, AAA>2B];★最優先コンボルート
Type       = ChangeState
Value      = 500
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
TriggerAll = P2BodyDist X = [10, 90]
TriggerAll = P2BodyDist Y = [-90,10]
Trigger1   = var(57)=1
Trigger1   = (StateNo = 202) && (MoveHit)
Trigger1   = Random < 900
Trigger1   = FrontEdgeDist < 90 ;画面端
Trigger2   = var(57)=0
Trigger2   = var(58) = [50,80]
Trigger2   = StateNo = 202
Trigger2   = Movecontact

[State -3, AAA>AAA(6A)]
Type       = ChangeState
Value      = 204
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = P2BodyDist X = [20, 70]
TriggerAll = P2BodyDist Y = [-70,10]
Trigger1   = var(58) = [0,20]
Trigger1   = (StateNo = 202)&&(Movehit)
Trigger2   = (StateNo = 202)&&(MoveGuarded)
Trigger2   = random < (200+(enemynear,Statetype=C)*200)

[State -3, AAA>AAA(2A)]
Type       = ChangeState
Value      = 205
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = P2BodyDist X = [20, 60]
TriggerAll = P2BodyDist Y = [-40,10]
Trigger1   = var(58) = [20,40]
Trigger1   = (StateNo = 202)&&(Movecontact)
Trigger2   = (StateNo = 202)&&(MoveGuarded)
Trigger2   = random < (200+(enemynear,Statetype=S)*200)

[State -3, AAA>AAAA]
Type       = ChangeState
Value      = 203
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
Trigger1   = StateNo = 202
Trigger1   = MoveContact

[State -3, AAA>B]
Type       = ChangeState
Value      = 300
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
Trigger1   = StateNo = 202
Trigger1   = Moveguarded
trigger1   = Random < 700

;------------------------------------[AAからの連携]

[State -3, AA>AAA]
Type       = ChangeState
Value      = 202
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
Trigger1   = P2Dist Y > -50
Trigger1   = StateNo = 201
Trigger1   = MoveContact

;------------------------------------[近Aからの連携]

[State -3, 近A>AA]
Type       = ChangeState
Value      = 201
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
Trigger1   = P2Dist Y > -50
Trigger1   = StateNo = 200
Trigger1   = MoveContact


;------------------------------------[6Cからの連携]

[State -3, 6C>螺光歩C]
Type       = ChangeState
Value      = 1210
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = (P2Movetype = H)
TriggerAll = fvar(10) > 220
Trigger1   = var(58) = [0, 70]
Trigger1   = P2Dist Y > -50
Trigger1   = StateNo = 360 && (Time > 30)


;------------------------------------[遠Aからの連携]

[State -3, 遠Aからのコンボルート]
Type       = Varset
triggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = fvar(10) > 660
TriggerAll = var(56) = 0 ; 霊力温存フラグ
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
Trigger1   = FrontEdgeDist >= 50
Trigger1   = (StateNo = 210) && (MoveHit)
Trigger1   = (P2BodyDist X = [0, 70])
var(57)    = 2

[State -3, 遠A>3A];★最優先コンボルート
Type       = ChangeState
Value      = 410
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
Trigger1   = var(57) = 2
Trigger1   = var(58) = [0, 50]
Trigger1   = StateNo = 210
Trigger1   = (P2BodyDist X = [0, 70])
Trigger1   = Movehit


[State -3, 遠A>6C]
Type       = ChangeState
Value      = 360
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
Trigger1   = var(58) = [0, 50]
Trigger1   = P2Dist Y > -60
Trigger1   = StateNo = 210
Trigger1   = MoveContact

[State -3, 遠A>6A]
Type       = ChangeState
Value      = 220
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
Trigger1   = var(58) = [50, 100]
Trigger1   = P2BodyDist X = [20, 60]
Trigger1   = P2Dist Y > -60
Trigger1   = StateNo = 210
Trigger1   = MoveContact


;------------------------------------[2Aからの連携]

[State -3, 2A>B烈虹拳]
type       = ChangeState
value      = 1220
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
TriggerAll = fvar(10) >= 220 ;霊力
Trigger1   = var(58) = [50, 100]
Trigger1   = P2BodyDist X = [10, 70]
trigger1   = Random < (700-(Moveguarded)*400)
Trigger1   = StateNo = 400
Trigger1   = MoveContact

[State -3, 2A>2A]
type       = ChangeState
value      = 400
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
Trigger1   = var(58) = [0, 70]
Trigger1   = P2BodyDist X = [-10, 30]
Trigger1   = StateNo = 400
Trigger1   = MoveContact

;------------------------------------[6Aからの連携]

[State -3, 6A>黄震脚B];ガード崩し
type       = ChangeState
value      = 1300
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
Trigger1   = random < 200+((Enemynear,Statetype=S)*300)
Trigger1   = P2BodyDist X = [-20, 50]
Trigger1   = P2Statetype != A
Trigger1   = StateNo = 220
Trigger1   = MoveGuarded

;------------------------------------[DAからの連携]

[State -3, DA>B紅砲]
type       = ChangeState
value      = 1100
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = fvar(10) > 220
Trigger1   = var(58) = [60, 99]
Trigger1   = P2BodyDist X = [0, 60]
Trigger1   = P2BodyDist Y = [-90,10]
Trigger1   = StateNo = 230
Trigger1   = MoveHit

[State -3, DA>C烈虹拳]
type       = ChangeState
value      = 1230
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = fvar(10) > 220
Trigger1   = var(58) = [40, 60]
Trigger1   = P2BodyDist X = [0, 65]
Trigger1   = P2BodyDist Y = [-90,10]
Trigger1   = StateNo = 230
Trigger1   = MoveContact


;------------------------------------[2Bからの連携]

[state -3, AAA>2B>C降華蹴]
type       = ChangeState
value      = 1250
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = fvar(10) > 220
Trigger1   = Enemynear(Var(55)),StateType = A
Trigger1   = var(57)=0
Trigger1   = StateNo  = 350 && Time >= 8
Trigger1   = Random <= 400
Trigger1   = (P2BodyDist X = [-30,80]) && (P2BodyDist Y = [-90,10])




;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;	| 立ち回り |
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

;================================================[スペルカードぶっぱ]


[State -3, 41]  ;キャンセルジャンプ
Type  = ChangeState
Value = 41
TriggerAll	= Var(59) > 0
TriggerAll  = Alive && RoundState = 2
TriggerAll  = StateType != A
TriggerAll  = !InGuardDist 
TriggerAll  = random < 400
triggerAll  = var(58)=[0,40]
Trigger1	= (StateNo=300)&&(Time > 22)        ; B射撃
Trigger2	= (StateNo=305)&&(Time > 30)        ;HB射撃
Trigger3	= (StateNo=320)&&(Time > 25)        ;6B射撃
Trigger4	= (StateNo=350)&&(Time > 27)        ; C射撃
Trigger5	= (StateNo=355)&&(Time > 34)        ;HC射撃
Trigger6	= (StateNo=500)&&(Time > 28)        ;2B射撃
Trigger7	= (StateNo=360)&&(Time > 32)        ;6C射撃
Trigger8	= (StateNo=365)&&(Time > 33)        ;H6C射撃
Trigger9	= (StateNo=1000)&&(AnimelemTime(15)>0) ;芳波B
Trigger10	= (StateNo=1010)&&(AnimelemTime(26)>0) ;芳波C
Trigger11	= (StateNo=1040)&&(var(0)>=20)      ;彩雨 B
Trigger12	= (StateNo=1050)&&(var(0)>=25)      ;彩雨 C
Trigger13	= (StateNo=1320)&&(time > 26)       ;地龍波B
Trigger14	= (StateNo=1330)&&(time > 26)       ;地龍波C
Trigger15	= (StateNo=1325)&&(time > 30)       ;地龍波HB
Trigger16	= (StateNo=1335)&&(time > 30)       ;地龍波HC


[State -3, 飛翔、下]
Type       = ChangeState
Value      = 902
TriggerAll = var(59) > 0
TriggerAll = StateNo != 902
TriggerAll = Var(5) > 0
TriggerAll = Fvar(10) > 0
TriggerAll = StateType = A
TriggerAll = !((StateNo=42)&&(Time<12))
triggerAll = (Pos Y <= -50) ; 高度制限
triggerAll = (Random < 600) || (Pos Y <= -100)
triggerAll = Var(57)=0 ;コンボ中でない
Trigger1   = Ctrl
Trigger2	= (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3	= (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4	= (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5	= (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6	= (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7	= (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8	= (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9	= (StateNo=765)&&(Time > 40)        ;HJ6C射撃


;-----------------------------------[近距離]

[State -3, 紅砲B];地対空
type       = Changestate
value      = 1100
TriggerAll = Var(59) >= 1
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
triggerAll = fvar(10) >= 220
TriggerAll = enemynear,Statetype = A
TriggerAll = enemynear,Movetype != H
trigger1   = Ctrl || (StateNo = 102)
trigger1   = Fvar(10) > 440     ;霊力に余裕有り
trigger1   = enemynear,vel X > 0
trigger1   = p2bodydist X <= 70 && p2bodydist Y <= -70
trigger1   = var(58) = [0, 55]

[State -3, 天龍脚B];地対空
type       = Changestate
value      = 1340
TriggerAll = Var(59) >= 1
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
triggerAll = fvar(10) >= 220
TriggerAll = enemynear,Statetype = A
TriggerAll = enemynear,Movetype != H
trigger1   = Ctrl || (StateNo = 102)
trigger1   = Fvar(10) > 440     ;霊力に余裕有り
trigger1   = enemynear,vel X > 0
trigger1   = (P2bodydist X = [20,90]) && (p2bodydist Y <= -70)
trigger1   = random <= 500

[State -3, 近A]
Type       = ChangeState
Value      = 200
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = P2bodyDist X = [0, 28]
TriggerAll = P2bodyDist Y = [-30, 10]
triggerAll = ctrl || (StateNo = 102)
Trigger1   = !InGuardDist 
trigger1   = var(58) = [30,99]
trigger2   = (enemynear(var(55)),Movetype=A)&&(enemynear(var(55)),AnimTime >= -4)
trigger2   = random <= 200

[State -3, 2A]
Type       = ChangeState
Value      = 400
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist 
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = enemynear(var(55)),Statetype != A
triggerAll = (EnemyNear(var(55)),StateType = S) || (EnemyNear(var(55)),StateType = C && Random < 300)
Trigger1   = P2bodyDist X = [0, 29]
trigger1   = ctrl || (StateNo = 102)
trigger1   = var(58) = [40,80]

[State -3, 遠A]
Type       = ChangeState
Value      = 210
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist 
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = enemynear(var(55)),Statetype != A
Trigger1   = P2bodyDist X = [30, 75]
trigger1   = ctrl || (StateNo = 102)
trigger1   = var(58) = [0,40]


[State -3, 投げ]
Type       = ChangeState
value      = 260
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = EnemyNear,StateType != L
TriggerAll = EnemyNear,StateType != A
TriggerAll = EnemyNear,MoveType != H
TriggerAll = Ctrl || (StateNo = 102)
Trigger1   = P2bodyDist X = [0, 30]
Trigger1   = Random <= 200
Trigger1   = (EnemyNear,StateNo=[120,159])

[State -3, バックダッシュ]
Type       = ChangeState
Value      = 105
TriggerAll = (Var(59)>0) && (RoundState = 2)
TriggerAll = StateType != A
TriggerAll = Alive
TriggerAll = Ctrl
TriggerAll = BackEdgeDist > 80
trigger1   = P2bodydist X = [0, 40]
trigger1   = var(58) = [40, 70]
trigger1   = random < 200


;-----------------------------------[中距離]

[State -3, 6A]
Type       = ChangeState
Value      = 220
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = enemynear(var(55)),Statetype != A
TriggerAll = P2bodyDist X = [45, 80]
triggerAll = ctrl || (StateNo = 102)
Trigger1   = !InGuardDist 
trigger1   = var(58) = [50,75]
trigger2   = EnemyNear(var(55)),StateType = C
trigger2   = random <= 300

[State -3, 3A]
Type       = ChangeState
Value      = 410
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist 
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
Trigger1   = P2Statetype != A
Trigger1   = P2bodyDist X = [40, 80]
trigger1   = ctrl || (StateNo = 102)
trigger1   = var(58) = [50,100]
trigger1   = Random < 400

[State -3, 降華蹴]
type       = Changestate
value      = 1240
TriggerAll = Var(59)> 0
TriggerAll = Alive && RoundState = 2
triggerAll = statetype != A
triggerAll = fvar(10) >= 220
TriggerAll = var(56) = 0 ; 霊力温存フラグ
TriggerAll = !InGuardDist
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
trigger1   = ctrl || (StateNo = 102)
trigger1   = P2bodydist X = [900,130]
trigger1   = var(58) = [40, 70]
trigger1   = random < 250

[State -3, 芳波B]
Type       = ChangeState
Value      = 1000
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
TriggerAll = !InGuardDist
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
Trigger1   = Ctrl || (StateNo = 102)
Trigger1   = (P2BodyDist X = [80,110]) && (P2BodyDist Y = [-80,10])
Trigger1   = Random < 250

[State -3, C]
Type       = ChangeState
Value      = 350
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
TriggerAll = !InGuardDist 
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
Trigger1   = P2Dist Y > -80
Trigger1   = P2bodyDist X = [100, 160]
trigger1   = ctrl || (StateNo = 102)
trigger1   = var(58) = [30, 55]

[State -3, B]
Type       = ChangeState
Value      = 300
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
TriggerAll = !InGuardDist 
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
Trigger1   = P2Dist Y > -80
Trigger1   = P2bodyDist X = [100, 130]
trigger1   = ctrl || (StateNo = 102)
trigger1   = var(58) = [0, 40]

[State -3, 2C]
Type       = ChangeState
Value      = 550
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
TriggerAll = !InGuardDist 
TriggerAll = enemynear(var(55)),Statetype = A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
trigger1   = p2BodyDist X = [100, 160]
trigger1   = p2BodyDist Y = [-80, 0]
trigger1   = Random < 100
trigger1   = ctrl || (StateNo = 102)

;-----------------------------------[遠距離]

[state -3, HC]
type  = ChangeState
value = 355
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
TriggerAll = !InGuardDist
Trigger1   = P2bodyDist X >= 180
Trigger1   = random <= 450
Trigger1   = StateNo  = 350 && Time = 8

[state -3, HB]
type  = ChangeState
value = 305
TriggerAll = var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = statetype != A
TriggerAll = !InGuardDist
Trigger1   = P2bodyDist X = [130,155]
Trigger1   = random <= 400
Trigger1   = StateNo  = 300 && Time = 10

[State -3, 6B]
Type       = ChangeState
Value      = 320
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
TriggerAll = !InGuardDist 
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
Trigger1   = P2Dist Y > -80
Trigger1   = P2bodyDist X = [140,180]
trigger1   = ctrl || (StateNo = 102)
trigger1   = var(58) = [40, 60]

[State -3, 6C]
Type       = ChangeState
Value      = 360
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = fvar(10) > 220
TriggerAll = !InGuardDist 
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
Trigger1   = P2Dist Y > -80
Trigger1   = P2bodyDist X >= 180
trigger1   = ctrl || (StateNo = 102)
trigger1   = var(58) = [60, 100]

[State -3, 地龍波B]
type       = Changestate
value      = 1320
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
triggerall = statetype != A
triggerall = (enemynear,movetype != H)
triggerall = (enemynear,Statetype != A)
triggerall = fvar(10) >= 220
TriggerAll = var(56) = 0 ; 霊力温存フラグ
TriggerAll = !InGuardDist
trigger1   = ctrl || (StateNo = 102)
trigger1   = p2bodydist X >= 140
trigger1   = random < 400

[State -3, ダッシュ]
type       = ChangeState
value      = 100
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = stateno   != [100,101]
triggerall = p2BodyDist X > 80
triggerall = ctrl
TriggerAll = !InGuardDist
trigger1   = EnemyNear(var(55)),MoveType = I
trigger1   = p2BodyDist X >= 120
trigger1   = Random <= 100
trigger2   = p2BodyDist X >= 180
trigger2   = Random <= 150


;-----------------------------------[ダッシュ攻撃]

[State -3, DA]
Type       = ChangeState
Value      = 230
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = P2Statetype != A
trigger1   = StateNo = 101
Trigger1   = P2bodyDist X = [30, 70]
trigger1   = var(58) = [0, 40]

[State -3, DB]
Type       = ChangeState
Value      = 240
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = P2Statetype != A
TriggerAll = !InGuardDist
trigger1   = StateNo = 101
Trigger1   = P2bodyDist X = [20, 60]
trigger1   = var(58) = [40, 60]

[State -3, DC]
Type       = ChangeState
Value      = 250
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType != A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = P2Statetype != A
TriggerAll = !InGuardDist
trigger1   = StateNo = 101
Trigger1   = P2bodyDist X = [50, 110]
trigger1   = var(58) = [60, 90]


;=======================================================[空中]

;-----------------------------------[近距離]

[State -3, J6A]
type       = ChangeState
value      = 610
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = P2Statetype = A
triggerall = ctrl
triggerall = p2BodyDist Y = [-50, 50]
TriggerAll = !InGuardDist
trigger1   = p2BodyDist X = [20, 90]
trigger1   = Random < 200
trigger2   = p2BodyDist X > 0
trigger2   = Random < 25

[State -3, JA]
type       = ChangeState
value      = 600
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = P2Statetype = A
triggerall = ctrl
TriggerAll = !InGuardDist
trigger1   = p2BodyDist X = [0, 55]
trigger1   = p2BodyDist Y = [-50, 50]
trigger1   = var(58) = [50, 90]

[State -3, J2A]
type       = ChangeState
value      = 620
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
triggerAll = !InGuardDist
triggerall = ctrl
trigger1   = p2BodyDist X = [0, 55]
trigger1   = p2BodyDist Y = [-20, 60]
trigger1   = var(58) = [0, 30]

[State -3, JB]
Type       = ChangeState
Value      = 700
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = fvar(10) > 220*2
TriggerAll = !InGuardDist
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
triggerall = p2BodyDist Y = [-40, 70]
Trigger1   = Ctrl
Trigger1   = (P2BodyDist X = [60,100])
Trigger1   = Random < 100

;-----------------------------------[遠距離]

[State -1, 空中前ダッシュ]
Type       = ChangeState
Value      = 110
TriggerAll = var(5) > 0
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = stateno   != [110,111]
triggerAll = p2BodyDist X >= 60
triggerAll = EnemyNear(var(55)),Statetype != A
triggerAll = !InGuardDist
triggerAll = Random <= 180
Trigger1   = Ctrl && PrevstateNo = [110,111]
Trigger2   = (StateNo=700)&&(Time > 22)        ; JB射撃
Trigger3   = (StateNo=705)&&(Time > 30)        ;HJB射撃
Trigger4   = (StateNo=720)&&(Time > 27)        ;J6B射撃
Trigger5   = (StateNo=730)&&(Time > 27)        ;J2B射撃
Trigger6   = (StateNo=750)&&(Time > 27)        ; JC射撃
Trigger7   = (StateNo=755)&&(Time > 34)        ;HJC射撃
Trigger8   = (StateNo=760)&&(Time > 32)        ;J6C射撃
Trigger9   = (StateNo=765)&&(Time > 40)        ;HJ6C射撃

[State -3, J6B]
Type       = ChangeState
Value      = 720
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = fvar(10) > 220*3
TriggerAll = !InGuardDist
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
Trigger1   = Ctrl
Trigger1   = (P2BodyDist X = [100,140])
Trigger1   = Random < 70

[State -3, JC]
Type       = ChangeState
Value      = 750
TriggerAll = Var(59) > 0
TriggerAll = Alive && RoundState = 2
TriggerAll = StateType = A
TriggerAll = fvar(10) > 220*3
TriggerAll = !InGuardDist
TriggerAll = (P2StateType != L) && (P2StateNo != [5110,5120])
TriggerAll = var(56) = 0 ;霊力温存フラグ
Trigger1   = Ctrl
Trigger1   = P2BodyDist X >= 150
Trigger1   = Random < 100





;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;AI起動ヘルパー
;━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Statedef 10000]
anim=9999;なにも表示しないｱﾆﾒでもいいけど入れなくても全然問題ない
ctrl=0

[State 10000,間違いで本体が来たら立ちへ移行]
type=selfstate
trigger1=!ishelper
value=0

[State 10000,プレイヤー判定]
type=varset
trigger1=command="up"&&root,command="up"
trigger2=command="down"&&root,command="down"
trigger3=command="back"&&root,command="back"
trigger4=command="fwd"&&root,command="fwd"
trigger5=command="a"&&root,command="a"
trigger6=command="b"&&root,command="b"
trigger7=command="c"&&root,command="c"
trigger8=command="x"&&root,command="x"
trigger9=command="y"&&root,command="y"
trigger10=command="z"&&root,command="z"
trigger11=command="start"&&root,command="start"
var(59)=-1

[State 10000,立ったら消失]
Type = DestroySelf
triggerAll = isHelper
Trigger1 = root,var(59)||var(59)=-1
trigger2=command="up"&&root,command="up"
trigger3=command="down"&&root,command="down"
trigger4=command="back"&&root,command="back"
trigger5=command="fwd"&&root,command="fwd"
trigger6=command="a"&&root,command="a"
trigger7=command="b"&&root,command="b"
trigger8=command="c"&&root,command="c"
trigger9=command="x"&&root,command="x"
trigger10=command="y"&&root,command="y"
trigger11=command="z"&&root,command="z"
trigger12=command="start"&&root,command="start"

[State 10000,ﾌﾗｸﾞON]
type=varset
triggerall=var(59)!=-1
trigger1=root,command="up"
trigger2=root,command="down"
trigger3=root,command="back"
trigger4=root,command="fwd"
trigger5=root,command="a"
trigger6=root,command="b"
trigger7=root,command="c"
trigger8=root,command="x"
trigger9=root,command="y"
trigger10=root,command="z"
trigger11=root,command="start"
var(59)=1

