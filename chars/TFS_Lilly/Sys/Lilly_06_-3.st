;===============================================================================================
;---| 準常時監視ステート -3 |-------------------------------------------------------------------
;===============================================================================================
;
[StateDef -3]
;
;===============================================================================================
; - 各種設定 -
;===============================================================================================
;
;===========================================================================
;-| AI起動設定 |------------------------------------------------------------
[State -3, VS(59) AI起動コマンド]
Type       = VarSet
TriggerAll = (var(59) = 0) && (RoundState = 2)
TriggerAll = (!IsHelper) && (Ctrl)
Trigger1   = (Command = "AI_00") || (Command = "AI_01") || (Command = "AI_02") || (Command = "AI_03")
Trigger2   = (Command = "AI_04") || (Command = "AI_05") || (Command = "AI_06") || (Command = "AI_07")
Trigger3   = (Command = "AI_08") || (Command = "AI_09") || (Command = "AI_10") || (Command = "AI_11")
Trigger4   = (Command = "AI_12") || (Command = "AI_13") || (Command = "AI_14") || (Command = "AI_15")
Trigger5   = (Command = "AI_16") || (Command = "AI_17") || (Command = "AI_18") || (Command = "AI_19")
Trigger6   = (Command = "AI_20") || (Command = "AI_21") || (Command = "AI_22") || (Command = "AI_23")
Trigger7   = (Command = "AI_24") || (Command = "AI_25") || (Command = "AI_26") || (Command = "AI_27")
Trigger8   = (Command = "AI_28") || (Command = "AI_29") || (Command = "AI_30") || (Command = "AI_31")
Trigger9   = (Command = "AI_32") || (Command = "AI_33") || (Command = "AI_34") || (Command = "AI_35")
Trigger10  = (Command = "AI_36") || (Command = "AI_37") || (Command = "AI_38") || (Command = "AI_39")
Trigger11  = (Command = "AI_40") || (Command = "AI_41") || (Command = "AI_42") || (Command = "AI_43")
Trigger12  = (Command = "AI_44") || (Command = "AI_45") || (Command = "AI_46") || (Command = "AI_47")
Trigger13  = (Command = "AI_48") || (Command = "AI_49");    || (NumHelper(xxx)>0); Helper式起動フラグ
;-| AI常時起動フラグ |------------------------------------------------------
Trigger14  = 0;←ここを0か1で選んでください(0.AIOFF、1.AI常時起動)
;---------------------------------------------------------------------------
var(59) = var(58)
IgnoreHitPause = 1

;===========================================================================
;-| GameTime計測 |----------------------------------------------------------
; 未使用 
[State -3, VS(0)GameTime]
Type = VarSet
Trigger1 = 1
var(0) = GameTime
IgnoreHitPause = 1

;===========================================================================
;-| コンボ補正 |------------------------------------------------------------
[State -3, VS(f2)コンボ補正]
Type = VarSet
TriggerAll = (RoundState = 2)
Trigger1 = 1
fvar(2) = 1.0 - fvar(3)
IgnoreHitPause = 1

[State -3, VS(f3)補正カウント]
Type = VarSet
TriggerAll = (RoundState = 2) && (NumEnemy)
Trigger1 = (var(1) < 7) && (fvar(3) < 0.6);  補正上限・通常
Trigger1 = (EnemyNear(0),MoveType = H) && (EnemyNear(0),GetHitVar(Damage))
Trigger2 = (var(1) = [7,11]) && (fvar(3) < 0.5); 補正上限・魔神
Trigger2 = (EnemyNear(0),MoveType = H) && (EnemyNear(0),GetHitVar(Damage))
fvar(3) = (EnemyNear(0),GetHitVar(HitCount)*0.07)
IgnoreHitPause = 1

[State -3, Null補正リセット]
Type = Null
TriggerAll = (RoundState = 2) && (NumEnemy)
TriggerAll = (MoveType = A) && (Time = 1)
Trigger1 = (EnemyNear(0),MoveType != H); 補正リセット
Trigger1 = fvar(3) := 0.0
Trigger2 = (var(1) < 7) && (fvar(3) > 0.6);  コンボ補正最大値・通常
Trigger2 = fvar(3) := 0.6
Trigger3 = (var(1) = [7,11]) && (fvar(3) > 0.5); コンボ補正最大値・魔神
Trigger3 = fvar(3) := 0.5
IgnoreHitPause = 1

[State -3, Null超必永久防止]
Type = Null
TriggerAll = (RoundState = 2) && (NumEnemy)
TriggerAll = (EnemyNear(0),MoveType != H); 補正リセット
Trigger1 = var(15) != 0
Trigger1 = var(15) := 0
Trigger2 = var(16) != 0
Trigger2 = var(16) := 0
IgnoreHitPause = 1


;===============================================================================================
; - AI用記述 -
;===============================================================================================
;
;===========================================================================
;-| AI補助関係 |------------------------------------------------------------
[State -3, VS(59) AI監視]
Type = VarSet
TriggerAll = (var(59) > 0)
Trigger1 = (RoundState != 2)
Trigger2 = (Win = 1) || (Lose = 1) || (DrawGame = 1)
var(59) = -var(59)

[State -3, VS(59) AI監視]
Type = VarSet
TriggerAll = (var(59) <= -1)
Trigger1 = (RoundState = 2) && (Ctrl)
var(59) = -var(59)

;-| AIレベル・使用倍率 |----------------------------------------------------
[State -3, Null(f39)使用倍率]
Type = Null
TriggerAll = var(59) > 0
Trigger1 = var(59) = 1
Trigger1 = fvar(39) := 0.5
Trigger2 = var(59) = 2
Trigger2 = fvar(39) := 1.0
IgnoreHitPause = 1

;-| 攻撃失敗感知 |----------------------------------------------------------

;-| 連射防止 |--------------------------------------------------------------
; 変数圧迫してきたらヘルパーにお引っ越し
[State -3, Null連射防止]
Type = Null
Trigger1 = (StateNo = 2500) && (Time = 1)
Trigger1 = var(40) := 140+IfElse(var(59)=1,50,0)
Trigger2 = (StateNo = 2510) && (Time = 1)
Trigger2 = var(41) := 140+IfElse(var(59)=1,50,0)
Trigger3 = (StateNo = 1000) && (Time = 1)
Trigger3 = var(42) := 50+IfElse(var(59)=1,30,0)
Trigger4 = (StateNo = 1100) && (Time = 1)
Trigger4 = var(43) := 50+IfElse(var(59)=1,30,0)
Trigger5 = (StateNo = 2300) && (Time = 1)
Trigger5 = var(44) := 120+IfElse(var(59)=1,40,0)
Trigger6 = (StateNo = 2100) && (Time = 1)
Trigger6 = var(46) := 110+IfElse(var(59)=1,40,0)
Trigger7 = (StateNo = 3300) && (Time = 1)
Trigger7 = var(47) := 150+IfElse(var(59)=1,50,0)
Trigger8 = (StateNo = 3400) && (Time = 1)
Trigger8 = var(48) := 150+IfElse(var(59)=1,50,0)
;コンボ用リセット
Trigger8 = (StateNo = 1000) && (MoveHit) && (var(42) > 0)
Trigger8 = var(42) := 0
Trigger9 = (StateNo = 1100) && (MoveHit) && (var(43) > 0)
Trigger9 = var(43) := 0
Trigger10 = (StateNo = 2205) && (MoveHit) && (var(44) > 0)
Trigger10 = var(44) := 0
IgnoreHitPause = 1

[State -3, VAdd(40)]
Type = VarAdd
TriggerAll = (StateNo != 2500) && (var(40) > 0)
Trigger1 = (GameTime%2) = 0
var(40) = -1
IgnoreHitPause = 1
[State -3, VAdd(41)]
Type = VarAdd
TriggerAll = (StateNo != 2510) && (var(41) > 0)
Trigger1 = (GameTime%2) = 0
var(41) = -1
IgnoreHitPause = 1
[State -3, VAdd(42)]
Type = VarAdd
TriggerAll = (StateNo != 1000) && (var(42) > 0)
Trigger1 = (GameTime%2) = 0
var(42) = -1
IgnoreHitPause = 1
[State -3, VAdd(43)]
Type = VarAdd
TriggerAll = (StateNo != 1100) && (var(43) > 0)
Trigger1 = (GameTime%2) = 0
var(43) = -1
IgnoreHitPause = 1
[State -3, VAdd(44)]
Type = VarAdd
TriggerAll = (StateNo != 2300) && (var(44) > 0)
Trigger1 = (GameTime%2) = 0
var(44) = -1
IgnoreHitPause = 1
[State -3, VAdd(46)]
Type = VarAdd
TriggerAll = (StateNo != [2100,2105]) && (var(46) > 0)
Trigger1 = (GameTime%2) = 0
var(46) = -1
IgnoreHitPause = 1
[State -3, VAdd(47)]
Type = VarAdd
TriggerAll = (StateNo != 3300) && (var(47) > 0)
Trigger1 = (GameTime%2) = 0
var(47) = -1
IgnoreHitPause = 1
[State -3, VAdd(48)]
Type = VarAdd
TriggerAll = (StateNo != 3400) && (var(48) > 0)
Trigger1 = (GameTime%2) = 0
var(48) = -1
IgnoreHitPause = 1

;-| その他 |----------------------------------------------------------------
[State -3, Nullゲージ溜め持続判定]
Type = Null
TriggerAll = (RoundState = 2)
TriggerAll = (StateNo = 500)
Trigger1 = (Enemy(0),MoveType = H)
Trigegr1 = (var(54) := 1)
Trigger2 = (Enemy(0),StateType = L)
Trigegr2 = (var(54) := 1)
Trigger3 = (P2BodyDist X < 35)
Trigegr3 = (var(54) := 0)
Trigger4 = (Enemy(0),MoveType != H) && (Enemy(0),StateType != L)
Trigegr4 = (var(54) := 0)
IgnoreHitPause = 1

[State -3, Nullコンボルート]
Type = Null
TriggerAll = (RoundState = 2)
Trigger1 = (MoveHit) && ((StateNo = 2000) || (StateNo = 2050))
Trigger1 = (var(49) := 1); ジェノサイド空振り防止
Trigger2 = (MoveHit) && (StateNo = 2051) && (var(1) = 0)
Trigger2 = (var(55) := 1); 通常ねこつめルート
Trigger3 = (MoveHit) && (StateNo = 2051) && (var(1) != 0) && (Random < Ceil(fvar(39)*400))
Trigger3 = (var(55) := 1); 魔神ねこつめルート
Trigger4 = (MoveHit) && (StateNo = 2051) && (var(1) != 0) && (Power > 1000)
Trigger4 = (var(55) := 2); 轟炎ルート
Trigger4 = (MoveHit) && ((StateNo = 2100) || (StateNo = 2200) || (StateNo = 2300))
Trigger4 = (var(55) := 0); リセット
Trigger5 = (var(49) > 0) && ((Enemy(0),MoveType != H) || (Enemy(0),StateType = L))
Trigger5 = (var(49) := 0); リセット
IgnoreHitPause = 1

;===========================================================================
;-| え～あい |--------------------------------------------------------------
;
; Var(1)  - カラー判定
; FVar(39)  - AIレベルの使用倍率
;
;-| 超必殺技 |--------------------------------------------------------------
[State -3, 426z]; 死磔(バクステキャンセル)
Type       = ChangeState
Value      = 3600
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2)
TriggerAll = (Power > 1999)
TriggerAll = (P2BodyDist X = [0,90]) && (P2BodyDist Y = [-70,10]) && (Enemy(0),StateType != L)
Trigger1   = (StateNo = 105) && (Time > 3) || (StateNo = 106)
Trigger1   = (Random < Ceil(fvar(39)*20))
Trigger2   = (StateNo = 105) && (PrevStateNo = 3203) && (Time > 10) && (Random < Ceil(fvar(39)*500))

[State -3, 426z]; 死磔
Type       = ChangeState
Value      = 3600
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Power > 1999)
TriggerAll = (P2BodyDist X = [0,90]) && (P2BodyDist Y = [-70,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*30))


[State -3, 426y]; 闇界
Type       = ChangeState
Value      = 3500
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Power > 1999)
TriggerAll = (Enemy(0),StateType != L)
TriggerAll = (Ctrl)
Trigger1   = (Random < Ceil(fvar(39)*30))
Trigger2   = (Enemy(0),MoveType = A) && (P2BodyDist X = [-40,40]) && (Random < Ceil(fvar(39)*80))

[State -3, 426x]; 暗礁壁
Type       = ChangeState
Value      = 3400
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Power > 1999)
TriggerAll = (P2BodyDist X = [0,60])
TriggerAll = (var(48) = 0); 連射防止
Trigger1   = (Ctrl) && (Enemy(0),StateType = L) && (Random < Ceil(fvar(39)*400))
Trigger2   = (Ctrl) && (Enemy(0),StateType = A) && (Random < Ceil(fvar(39)*250))
Trigger3   = (StateNo = 2300) && (Time > 31) && (Random < Ceil(fvar(39)*150))

[State -1, J426x]; 聖炎
Type       = ChangeState
Value      = 3300
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (Power > 999)
TriggerAll = (P2BodyDist X = [10,145]) && (P2BodyDist Y > -120) && (Enemy(0),StateType != L)
TriggerAll = (var(47) = 0); 連射防止
Trigger1   = (Enemy(0),StateNo != [120,155])
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*60))
Trigger2   = (StateNo = 1300) && (MoveHit) && (Time > 12) && (Random < Ceil(fvar(39)*40))
Trigger3   = (StateNo = 1310) && (MoveHit) && (Time > 12) && (Random < Ceil(fvar(39)*200))
Trigger4   = (StateNo = 2600) && (MoveHit) && (Time > 9) && (Random < Ceil(fvar(39)*200))

[State -3, 214x]; 圧殺炎
Type       = ChangeState
Value      = 3200
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Power > 999)
Trigger1   = (StateNo = 2101) && (Time = [40,47]) && (Random < Ceil(fvar(39)*200))
Trigger2   = (Power > 2999)
Trigger2   = (StateNo = 2101) && (Time = [40,47]) && (Random < Ceil(fvar(39)*800))

[State -3, 236x]; 超ねこ
Type       = ChangeState
Value      = 3000
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Power > 999)
TriggerAll = (P2BodyDist X = [0,160]) && (P2BodyDist Y = [-75,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Enemy(0),MoveType != A) && (Random < Ceil(fvar(39)*30))
Trigger2   = (StateNo = 1310) && (MoveHit) && (Time > 9) && (Random < Ceil(fvar(39)*120))

;-| 必殺技 |----------------------------------------------------------------
[State -1, 214y]; 暗黒弾
Type       = ChangeState
Value      = 2510
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (NumHelper(7350)= 0) && (NumHelper(7360)= 0)
TriggerAll = (P2BodyDist X = [0,100]) && (P2BodyDist Y = [-80,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(41) = 0); 連射防止フラグ
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*100))

[State -1, 236y]; 火炎弾
Type       = ChangeState
Value      = 2500
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (NumHelper(7350)= 0) && (NumHelper(7360)= 0)
TriggerAll = (P2BodyDist X = [90,250]) && (P2BodyDist Y = [-80,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(40) = 0); 連射防止フラグ
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*100))

[State -1, A36b]; ねこついきっく
Type       = ChangeState
Value      = 2610
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (P2BodyDist X = [0,48]) && (P2BodyDist Y = [-150,20]) && (Enemy(0),StateType = A)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*100))
Trigger2   = (StateNo = 1310) && (MoveContact) && (Time > 10)
Trigger2   = (Power < 1300) && (Random < Ceil(fvar(39)*400))

[State -1, A36b]; ねこぱんち(空
Type       = ChangeState
Value      = 2600
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (P2BodyDist X = [0,48]) && (P2BodyDist Y = [-150,20]) && (Enemy(0),StateType = A)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*100))
Trigger2   = (StateNo = 1310) && (MoveContact) && (Time > 10)
Trigger2   = (Power > 1200) && (Random < Ceil(fvar(39)*500))

[State -1, A36a]; ねこきっく
Type       = ChangeState
Value      = 2400
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = C)
TriggerAll = (P2BodyDist X = [0,90]) && (P2BodyDist Y = [-35,10])
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*100))
Trigger2   = (StateNo = 1210) && (MoveContact) && (Time > 10)

[State -3, 214b]; 連脚(確定
Type       = ChangeState
Value      = 2050
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
Trigger1   = (StateNo = 2205) && (MoveHit) && (Time > 24)

[State -3, 214b]; 連脚
Type       = ChangeState
Value      = 2050
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,40]) && (P2BodyDist Y = [-160,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(49) = 0); AI用コンボ制限フラグ
Trigger1   = (Ctrl) &&(Random < Ceil(fvar(39)*120))
Trigger2   = (StateNo = 2205) && (MoveHit) && (Time > 23)

[State -3, 236b]; 迅脚
Type       = ChangeState
Value      = 2000
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,70]) && (P2BodyDist Y = [-100,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(49) = 0); AI用コンボ制限フラグ
Trigger1   = (Ctrl) &&(Random < Ceil(fvar(39)*180))
Trigger2   = (StateNo = 1130) && (MoveContact) && (Time > 25) && (Random < Ceil(fvar(39)*500))

[State -3, 214a]; 轟炎(通常)
Type       = ChangeState
Value      = 2100
TriggerAll = (var(59) > 0) && (Alive) && (var(1) = 0)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,45]) && (P2BodyDist Y = [-70,10])
TriggerAll = (Enemy(0),StateType != L) && (Enemy(0),MoveType != H)
TriggerAll = (var(46) = 0); 連射防止
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*120))

[State -3, 214a]; 轟炎(魔神),連脚ルート
Type       = ChangeState
Value      = 2100
TriggerAll = (var(59) > 0) && (Alive) && (var(1) != 0)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,45]) && (P2BodyDist Y = [-135,10])
TriggerAll = (var(46) = 0); 連射防止
Trigger1   = (StateNo = [0,99]) && (var(55) = 2) && (Random < Ceil(fvar(39)*600))
Trigger2   = (StateNo = 2205) && (MoveHit) && (Time > 20) && (Random < Ceil(fvar(39)*30))

[State -3, 214a]; 轟炎(魔神)
Type       = ChangeState
Value      = 2100
TriggerAll = (var(59) > 0) && (Alive) && (var(1) != 0)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,45]) && (P2BodyDist Y = [-70,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(46) = 0); 連射防止
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*200))
Trigger2   = (StateNo = 2001) && (Random < Ceil(fvar(39)*800))
Trigger2   = (Power < 2999) && (Random < Ceil(fvar(39)*800))
Trigger3   = (Ctrl) && (var(55) = 2) && (Random < Ceil(fvar(39)*600))

[State -1, 214a]; ねこつめ, 連脚ルート
Type       = ChangeState
Value      = 2300
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,80]) && (P2BodyDist Y = [-150,10])
TriggerAll = (var(44) = 0); 連射防止フラグ
Trigger1   = (StateNo = [0,99]) && (var(55) = 1)
Trigger2   = (StateNo = [0,99]) && (var(55) = 2); 轟炎の保険

[State -1, 214a]; ねこつめ
Type       = ChangeState
Value      = 2300
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,80]) && (P2BodyDist Y = [-70,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(44) = 0); 連射防止フラグ
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*120))
Trigger2   = (StateNo = 2205) && (MoveContact) && (Time > 23)
Trigger2   = (Power < 1200) && (Random < Ceil(fvar(39)*600))
Trigger3   = (StateNo = 2205) && (MoveContact) && (Time > 23)
Trigger3   = (Power > 1200) && (Random < Ceil(fvar(39)*200))
Trigger4   = (StateNo = 2001) && (Random < Ceil(fvar(39)*800))
Trigger4   = (Power < 1200) && (Random < Ceil(fvar(39)*600))

[State -3, 236a]; ねこP, 蹴りルート
Type       = ChangeState
Value      = 2200
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [10,90]) && (P2BodyDist Y = [-70,10]) && (Enemy(0),StateType != L)
Trigger1   = (StateNo = 1020) && (MoveContact) && (Time > 20)
Trigger2   = (StateNo = 1130) && (MoveContact) && (Time > 25)

[State -3, 236a]; ねこP
Type       = ChangeState
Value      = 2200
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [10,50]) && (P2BodyDist Y = [-70,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*200))
Trigger2   = (StateNo = 1020) && (MoveContact) && (Time > 20)
Trigegr3   = (Enemy(0),MoveType = H) && (FrontEdgeDist = [0,40])
Trigger3   = (StateNo = 2001) && (Random < Ceil(fvar(39)*800))

;-| 特殊技 |----------------------------------------------------------------
[State -1, Gx]; ガーキャン上
Type       = ChangeState
Value      = 900
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Power > 999)
TriggerAll = (P2BodyDist X = [0,40]) && (Enemy(0),MoveType = A)
TriggerAll = (StateNo = [150,155])
Trigger1   = (Life = [500,750]) && (Power > 2000) && (Random < Ceil(fvar(39)*50))
Trigger2   = (Life = [250,499]) && (Power > 1500) && (Random < Ceil(fvar(39)*70))
Trigger3   = (Life < 250) && (Random < Ceil(fvar(39)*120))

;[State -1, 22z]; 緊急回避F&&B
;Type       = ChangeState
;Value      = 900
;TriggerAll = (var(59) > 0) && (Alive)
;TriggerAll = (RoundState = 2) && (StateType != A)
;TriggerAll = (Power > 499)
;TriggerAll = (Ctrl)
;Trigger1   = (Command = "236z"); F
;Trigger1   = (var(20) := 1)
;Trigger2   = (Command = "214z"); B
;Trigger2   = (var(20) := 2)

[State -1, 22z]; 緊急回避
Type       = ChangeState
Value      = 900
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (Power > 499)
TriggerAll = (P2BodyDist X = [-30,30]) && (P2BodyDist Y = [-70,10]) && (Enemy(0),MoveType != H)
Trigger1   = (Ctrl) && (InGuardDist) && (Random < Ceil(fvar(39)*60))
Trigger2   = (StateNo = 5120) && (InGuardDist)
Trigger2   = (Power > 1499) && (Random < Ceil(fvar(39)*120))

[State -1, Charge]; 魔力解放
Type       = ChangeState
Value      = 700
TriggerAll = (var(59) = 0) && (Alive)
TriggerAll = (RoundState = 2) && (MoveType = H) && (StateNo = [5000,5999])
TriggerAll = (Power > 1999)
TriggerAll = (StateNo != 5120)
TriggerAll = (var(1) != 0); 7P以上限定
TriggerAll = (var(21) = 0); 回数制限
Trigger1   = (Life = [500,750]) && (Random < Ceil(fvar(39)*160))
Trigger2   = (Life = [250,499]) && (Random < Ceil(fvar(39)*240))
Trigger3   = (Life < 250) && (Random < Ceil(fvar(39)*400))

;[State -3, c_A]; 見切りA
;Type       = ChangeState
;Value      = 602
;TriggerAll = (var(59) > 0) && (Alive)
;TriggerAll = (RoundState = 2) && (StateType = A)
;TriggerAll = (Command != "holdfwd") && (Command != "holdback") && (Command != "holddown")
;TriggerAll = (Command = "c")
;Trigger1   = (Ctrl)

;[State -3, c_C]; 見切りC
;Type       = ChangeState
;Value      = 601
;TriggerAll = (var(59) > 0) && (Alive)
;TriggerAll = (RoundState = 2) && (StateType = C)
;TriggerAll = (Command != "holdfwd") && (Command != "holdback") && (StateNo = 11)
;TriggerAll = (Command = "c")
;Trigger1   = (Ctrl)

;[State -3, c_S]; 見切りS
;Type       = ChangeState
;Value      = 600
;TriggerAll = (var(59) > 0) && (Alive)
;TriggerAll = (RoundState = 2) && (StateType = S)
;TriggerAll = (Command != "holdfwd") && (Command != "holdback") && (Command != "holddown")
;TriggerAll = (Command = "c")
;Trigger1   = (Ctrl)

[State -3, Charge]; 魔力溜め
Type       = ChangeState
Value      = 500
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (P2BodyDist X > 150) && (Enemy(0),MoveType = H)
TriggerAll = (Power < 4000)
TriggerAll = (Enemy(0),MoveType = H) && (Enemy(0),StateNo != [12000,12300])
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*400))

;-| 通常技 |----------------------------------------------------------------
;
;-| 立ち技 |--------------------------------------
[State -1, Bb]; 立ちb強
Type       = ChangeState
Value      = 1130
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,76]) && (P2BodyDist Y = [-80,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*80))
Trigger2   = (StateNo = 1120) && (MoveContact) && (Time > 17)

[State -1, Fb]; 立ちb中
Type       = ChangeState
Value      = 1120
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,55]) && (P2BodyDist Y = [-50,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*80))
Trigger2   = (StateNo = 1110) && (MoveContact) && (Time > 10)

[State -1, bb]; 立ちb派生1
Type       = ChangeState
Value      = 1110
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,45]) && (P2BodyDist Y = [-50,10]) && (Enemy(0),StateType != L)
Trigger1   = (StateNo = 1100) && (var(7) != 0) && (MoveContact) && (Time > 10)

[State -1, b]; 立ちb弱
Type       = ChangeState
Value      = 1100
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,40]) && (P2BodyDist Y = [-50,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(43) = 0); 連射防止フラグ
Trigger1   = (Ctrl) && (Enemy(0),StateNo != [5110,5150]) && (Random < Ceil(fvar(39)*900))
Trigger2   = (StateNo = 1100) && (MoveContact) && (Time > 8) && (var(7) = 0); 連続ヒット制限2

[State -3, Ba]; 立ちa強
Type       = ChangeState
Value      = 1020
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,76]) && (P2BodyDist Y = [-80,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*120))
Trigger2   = (StateNo = 1010) && (MoveHit) && (Time > 13)
Trigger3   = (StateNo = 52) && (Time > 1); 着地キャンセル
Trigger3   = (Enemy(0),MoveType = H) && (Enemy(0),StateType != A)

[State -1, Fa]; 立ちa中
Type       = ChangeState
Value      = 1010
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,55]) && (P2BodyDist Y = [-80,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*60))
Trigger2   = (StateNo = 1005) && (MoveContact) && (Time > 12)

[State -3, aa]; 立ちa弱派生
Type       = ChangeState
Value      = 1005
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,65]) && (P2BodyDist Y = [-80,10]) && (Enemy(0),StateType != L)
Trigger1   = (StateNo = 1000) && (MoveContact) && (Time > 11) && (Random < Ceil(fvar(39)*900))

[State -3, a]; 立ちa弱
Type       = ChangeState
Value      = 1000
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = S)
TriggerAll = (P2BodyDist X = [0,45]) && (P2BodyDist Y = [-80,10]) && (Enemy(0),StateType != L)
TriggerAll = (var(42) = 0); 連射防止フラグ
Trigger1   = (Ctrl) && (Enemy(0),StateNo != [5110,5150]) && (Random < Ceil(fvar(39)*900))
Trigger2   = (StateNo = 1000) && (MoveContact) && (Time > 11)

;-| しゃがみ技 |----------------------------------
[State -3, Cb]; しゃがみ強
Type       = ChangeState
Value      = 1210
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = C)
TriggerAll = (P2BodyDist X = [0,55]) && (P2BodyDist Y = [-30,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*80))
Trigger2   = (StateNo = 1200) && (HitCount > 1) && (Time > 8)
Trigger3   = (StateNo = 1200) && (Enemy(0),StateNo = [120,155])
Trigger3   = (MoveContact) && (Time > 6)

[State -3, Ca]; しゃがみ弱
Type       = ChangeState
Value      = 1200
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (P2BodyDist X = [0,45]) && (P2BodyDist Y = [-30,10]) && (Enemy(0),StateType != L)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*240))
Trigger2   = (StateNo = 1200) && (MoveContact) && (HitCount < 1) && (Time > 8)
Trigger3   = (Enemy(0),StateType = C) && (Ctrl) && (Random < Ceil(fvar(39)*900))

;-| 空中技 |--------------------------------------
[State -1, Ab]; 空中強
Type       = ChangeState
Value      = 1310
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (P2BodyDist X = [0,48]) && (P2BodyDist Y = [-150,10]) && (Enemy(0),StateType = A)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*800))
Trigger2   = (StateNo = 1300) && (MoveContact) && (Time > 6)
Trigger3   = (StateNo = 1310) && (MoveContact) && (Time > 10)

[State -1, Aa]; 空中弱
Type       = ChangeState
Value      = 1300
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (P2BodyDist X = [0,48]) && (P2BodyDist Y = [-150,10]) && (Enemy(0),StateType = A)
Trigger1   = (Ctrl) && (Random < Ceil(fvar(39)*600))

;-| ガード |----------------------------------------------------------------
[State -3, Gu防止]; ガード中の挙動不審防止
Type = ChangeState
Value = 120
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (PrevStateNo = [120,140])
TriggerAll = (InGuardDist) && (Ctrl) && (!Time)
TriggerAll = (NumHelper(14500) = 0); 冥衣OFF
Trigger1 = (StateNo = 20)
Trigger2 = (StateNo = 10)
Trigger3 = (StateNo = 12)
Trigger4 = (StateNo = 40)

[State -3, GuA]; 空中ガード
Type       = ChangeState
Value      = 120
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (Ctrl) && (StateNo != [120,155])
TriggerAll = (NumHelper(14500) = 0); 冥衣OFF
Trigger1   = (InGuardDist) && (Random < Ceil(fvar(39)*250))

[State -3, GuSC]; 地上ガード
Type       = ChangeState
Value      = 120
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (InGuardDist) && (StateNo != [120,155])
TriggerAll = (NumHelper(14500) = 0); 冥衣OFF
Trigger1   = (Ctrl) &&  (Random < Ceil(fvar(39)*300))

;-| 移動動作 |--------------------------------------------------------------
;
[State -3, HiJump];
Type       = ChangeState
Value      = 55
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (NumHelper(7050) = 0) && (NumHelper(7205) = 0) && (NumHelper(7200) = 0)
Trigger1   = (Ctrl) && (Random < 20)
Trigger2   = (StateNo = [101,102]) && (Random < Ceil(fvar(39)*24))

;-| ダッシュ |------------------------------------
[State -3, Dash]; ダッシュ
Type       = ChangeState
Value      = 100
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (StateNo != [100,101]) && (StateNo != [105,106])
TriggerAll = (NumHelper(7050) = 0) && (NumHelper(7205) = 0) && (NumHelper(7200) = 0)
TriggerAll = (Ctrl) && (P2BodyDist X > 50)
Trigger1   = (Random < Ceil(fvar(39)*99))
Trigger2   = (BackEdgeBodyDist < 10) && (Random < 200)

[State -3, BStep]; バクステ
Type       = ChangeState
Value      = 105
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (StateNo != [100,101]) && (StateNo != [105,106])
TriggerAll = (NumHelper(7050) = 0) && (NumHelper(7205) = 0) && (NumHelper(7200) = 0)
TriggerAll = (Ctrl) && (P2BodyDist X > 0)
Trigger1   = (Random < 59)
Trigger1   = (P2MoveType = A) && (Random < 59)
Trigger2   = (StateNo = [11,12]) && (Random < 799)
Trigger3   = (StateNo = [0,9]) && (Time >= 35) && (Random < 49)
Trigger4   = (FrontEdgeBodyDist < 20) && (Random < 200)
Trigger5   = (P2StateType != A) && (Enemy(0),StateNo = [5000,5150])
Trigger5   = (FrontEdgeBodyDist < 60) && (Power < 1000) && (Random < 200)

[State -3, Dash(Air)]; 空中ダッシュ
Type       = ChangeState
Value      = 110
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (var(11) = 0); 連続使用制限
TriggerAll = (NumHelper(7050) = 0) && (NumHelper(7205) = 0) && (NumHelper(7200) = 0)
TriggerAll = (StateNo != 110) && (StateNo != 115)
TriggerAll = (P2BodyDist X > 1)
Trigger1   = (Ctrl) && (Random < 4)

[State -3, BackDash(Air)]; 空中バクステ
Type       = ChangeState
Value      = 115
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType = A)
TriggerAll = (var(11) = 0); 連続使用制限
TriggerAll = (NumHelper(7050) = 0) && (NumHelper(7205) = 0) && (NumHelper(7200) = 0)
TriggerAll = (StateNo != 110) && (StateNo != 115)
Trigger1   = (Ctrl) && (Random < 4)

[State -3, Fwd]; 前進(AI専用)
Type       = ChangeState
Value      = 21
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (StateNo != 100) && (StateNo != 105) && (P2BodyDist X > 10)
Trigger1   = (Ctrl) && (Random < 299)

[State -3, Back]; 後退(AI専用)
Type       = ChangeState
Value      = 22
TriggerAll = (var(59) > 0) && (Alive)
TriggerAll = (RoundState = 2) && (StateType != A)
TriggerAll = (StateNo != 100) && (StateNo != 105) && (P2BodyDist X > 7)
Trigger1   = (Ctrl) && (StateNo = [0,9]) && (Random < 49)

;===============================================================================================
;===============================================================================================