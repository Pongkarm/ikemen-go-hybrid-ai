[Statedef 9999]
type = A
movetype = I
physics = N
velset = 0,4.5
anim = 41
sprpriority = -2

[State 9999]
type = ctrlset
trigger1 = 1
value = 1

[State -2, ClipBoard]
type = DisplayToClipBoard
trigger1 = 1
Text =  "%d"
Params = floor(ParentDist x)

[State 1000, 0]
type = veladd
trigger1 = 1
y = 0.5

[State 1000, 0]
type = PalFX
trigger1 = 1
time = -1
color = 100

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AIスイッチ切り替え
;--------------------------------------------------
[State -3, VarSet];副AIスイッチオン
Type = VarSet
TriggerAll = Var(50) = 0
TriggerAll = Life > 0
TriggerAll = RoundState = 2
Trigger1 = Command = "AI01" || Command = "AI02" || Command = "AI03" || Command = "AI04"
Trigger2 = Command = "AI05" || Command = "AI06" || Command = "AI07" || Command = "AI08"
Trigger3 = Command = "AI09" || Command = "AI10" || Command = "AI11" || Command = "AI12"
Trigger4 = Command = "AI13" || Command = "AI14" || Command = "AI15" || Command = "AI16"
Trigger5 = Command = "AI17" || Command = "AI18" || Command = "AI19" || Command = "AI20"
Trigger6 = Command = "AI21" || Command = "AI22" || Command = "AI23" || Command = "AI24"
Trigger7 = 1		; AI観戦するにはこの行の先頭のセミコロンを消去
V = 50
Value = 1

[State -3, VarSet];主スイッチオン
Type = VarSet
TriggerAll = Var(49) = 0
TriggerAll = Var(50) = 1
Trigger1 = RoundState = 2
V = 49
Value = 1

[State -3, VarSet];主AIスイッチオフ
Type = VarSet
TriggerAll = Var(49) = 1
Trigger1 = RoundState > 3
Trigger2 = Life = 0
V = 49
Value = 0

[State -3, VarRandom];AI行動百分率
Type = VarRandom
Trigger1 = Time = 1
Trigger2 = StateType != A && Ctrl
Trigger2 = TimeMod = 30, 1
V = 48
Range = 1,100

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI反応遅延時間（超反応防止）
;--------------------------------------------------
[State -3, VarSet]
Type = VarSet
TriggerAll = Var(47) > 0
Trigger1 = P2MoveType != A
Trigger2 = StateNo >= 160 && MoveType = H
Trigger3 = StateNo = [1020,1039]; デーモンロードクレイドル
Trigger4 = StateNo = [3020,3039]; 不夜城レッド系
V = 47
Value = 0

[State -3, VarAdd]
Type = VarAdd
Trigger1 = Var(47) > 1
V = 47
Value = -1

[State -3, VarRandom]
Type = VarRandom
Trigger1 = Var(47) = 0
Trigger1 = P2MoveType = A
;Trigger1 = MoveType != A
V = 47
Range = 5, 15; この程度の反応遅延

;これを用いてAIの反撃技の発生を遅らせるには、
;TriggerAll = Var(47) = 1
;を技の発生条件に追記する。

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AIのガード体勢
;--------------------------------------------------
[State -3, VarSet];基本
Type = VarSet
Trigger1 = 1
V = 28
Value = IfElse(P2StateType=C, 1, 0)
IgnoreHitPause = 1

[State -3, VarSet];下段ガード移行（対東方キャラ）
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = Var(28) = 0
Trigger1 = EnemyNear,Name = "Remilia_Scarlet"
Trigger1 = EnemyNear,AuthorName = "Nachel"
Trigger1 = P2StateNo = 220 || P2StateNo = 420 || P2StateNo = 440
Trigger2 = EnemyNear,Name = "Marisa Kirisame" || EnemyNear,Name = "Patchouli"
Trigger2 = EnemyNear,AuthorName = "Toma"
Trigger2 = P2StateNo = 1001 || P2StateNo = 1006
Trigger3 = EnemyNear,Name = "Alice_Margatroid"
Trigger3 = EnemyNear,AuthorName = "SUI"
Trigger3 = P2StateNo = 301 || P2StateNo = 643
Trigger4 = EnemyNear,Name = "Alice Margatroid"
Trigger4 = EnemyNear,AuthorName = "Souki"
Trigger4 = P2StateNo = 340
Trigger5 = EnemyNear,Name = "Yuyuko Saigyouji"
Trigger5 = EnemyNear,AuthorName = "Souki"
Trigger5 = P2StateNo = 440
Trigger6 = EnemyNear,Name = "Yakumo Yukari"
Trigger6 = EnemyNear,AuthorName = "Daiya (Diamond)"
Trigger6 = P2StateNo = 240 || P2StateNo = 710 || P2StateNo = 810 || P2StateNo = 910
Trigger7 = EnemyNear,Name = "Hong Meirin"
Trigger7 = EnemyNear,AuthorName = "Daiya(Diamond)"
Trigger7 = P2StateNo = 1300 || P2StateNo = 2400
Trigger8 = EnemyNear,Name = "Ibuki_Suika"
Trigger8 = EnemyNear,AuthorName = "ibukah"
Trigger8 = P2StateNo = 492
Trigger9 = EnemyNear,Name = "Izayoi Sakuya Brando"
Trigger9 = EnemyNear,AuthorName = "GATT"
Trigger9 = P2StateNo = 10044
Trigger10 = EnemyNear,Name = "Yukari_Yakumo"
Trigger10 = EnemyNear,AuthorName = "Kurogane"
Trigger10 = P2StateNo = [205,207]
Trigger11 = EnemyNear,Name = "Yuyuko_Saigyouji" || EnemyNear,Name = "Youmu_Konpaku"
Trigger11 = EnemyNear,AuthorName = "Kurogane"
Trigger11 = P2StateNo = 701
Trigger12 = EnemyNear,Name = "Sakuya_Izayoi"
Trigger12 = EnemyNear,AuthorName = "Aotsuki"
Trigger12 = P2StateNo = 710
Trigger13 = EnemyNear,Name = "Suika_Ibuki"
Trigger13 = EnemyNear,AuthorName = "Aotsuki"
Trigger13 = P2StateNo = 3026 || P2StateNo = 3029
V = 28
Value = 1
IgnoreHitPause = 1

[State -3, VarSet];下段ガード移行（対ＧＧキャラ）
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = Var(28) = 0
Trigger1 = EnemyNear,Name = "millia"
Trigger1 = EnemyNear,AuthorName = "muteki"
Trigger1 = P2StateNo = 1500
Trigger2 = EnemyNear,Name = "eddie"
Trigger2 = EnemyNear,AuthorName = "muteki"
Trigger2 = P2StateNo = 210 || P2StateNo = 1000 || P2StateNo = 1050 || P2StateNo = 1800 || P2StateNo = 1850
Trigger3 = EnemyNear,Name = "jam"
Trigger3 = EnemyNear,AuthorName = "muteki"
Trigger3 = P2StateNo = 210
Trigger4 = EnemyNear,Name = "potemkin"
Trigger4 = EnemyNear,AuthorName = "muteki"
Trigger4 = P2StateNo = 210
V = 28
Value = 1
IgnoreHitPause = 1

[State -3, VarSet];下段ガード移行（対ＢＢＢキャラ）
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = Var(28) = 0
Trigger1 = EnemyNear,Name = "SENNA"
Trigger1 = EnemyNear,AuthorName = "ahuron"
Trigger1 = P2StateNo = 1410
Trigger2 = EnemyNear,Name = "kunagi tenrou"
Trigger2 = EnemyNear,AuthorName = "kayui uma"
Trigger2 = P2StateNo = 1020
Trigger3 = EnemyNear,Name = "kendo nakanishi&kyudo nakanishi"
Trigger3 = EnemyNear,AuthorName = "kayui uma"
Trigger3 = P2StateNo = 220
V = 28
Value = 1
IgnoreHitPause = 1

;Trigger = EnemyNear,Name = ""
;Trigger = EnemyNear,AuthorName = ""
;Trigger = P2StateNo = 

;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI行動パターン
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　全モード共通　スペカ
;--------------------------------------------------
[State -3, SpellCard];スペル発動
Type = ChangeState
Value = 3510
TriggerAll = StateType != A
TriggerAll = Ctrl
TriggerAll = Var(50) = 1
TriggerAll = Var(46) = 1
TriggerAll = Var(52) > 0;どれかスペカを使用中
TriggerAll = RoundState = 2
Trigger1 = Time = 10
Trigger2 = Command = "a"
Trigger3 = Command = "b"
Trigger4 = Command = "c"
Trigger5 = Command = "x"
Trigger6 = Command = "y"
Trigger7 = Command = "z"
Trigger8 = Command = "holdup"
Trigger9 = Command = "holddown"

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　全モード共通　受身系
;--------------------------------------------------
[State -3, 5210]
Type = ChangeState
Value = 5210
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = StateType = A
Trigger1 = MoveType = H
Trigger1 = StateNo != [120,159]
Trigger1 = CanRecover
Trigger1 = Random%100 = 99

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　萃夢想①　反撃系
;--------------------------------------------------
;------------------------------　不夜城レッド／スカーレットデビル
[State -3, 3020]
Type = ChangeState
Value = 3020
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = Power >= 1000;	パワー有り
TriggerAll = (Var(40)>300)&&(Var(41)=0);	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = Var(48) = [1,10];	AI行動百分率
TriggerAll = Var(47) = 1;	超反応防止
Trigger1   = P2StateType != A		
Trigger1   = P2MoveType = A
Trigger1   = P2Dist X = [-65,65]
Trigger1   = StateType != A && Ctrl

;------------------------------　デーモンロードクレイドルＡ
[State -3, 1020]
Type = ChangeState
Value = 1020
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(41) = 0;	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = Var(48) = [1,100];	AI行動百分率
TriggerAll = Var(47) = 1;	超反応防止
TriggerAll = NumEnemy > 0
TriggerAll = P2MoveType = A
TriggerAll = P2StateNo = [200,2999]
TriggerAll = ((P2Dist X)+(Facing*EnemyNear,Facing)*9*(EnemyNear,Vel X)) = [-10, 40]
TriggerAll = (P2StateType !=A) || ((P2StateType = A)&&(P2Dist Y=[-60,10]))
TriggerAll = StateType != A
Trigger1   = Ctrl
Trigger2   = (StateNo=[200,239]) && MoveGuarded
Trigger3   = StateNo=400 && MoveGuarded
Trigger4   = ((StateNo=301)||(StateNo=306)) && (Time>0)
Trigger5   = (StateNo=302)||(StateNo=307)
Trigger6   = (StateNo = [320,349]) && (AnimElem =6, >0)
Trigger7   = (StateNo = 500) && (AnimElem =5, >0)
Trigger8   = (StateNo = 540) && (AnimElem =4, >0)

;------------------------------　デーモンロードクレイドルＢ
[State -3, 1030]
Type = ChangeState
Value = 1030
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(41) = 0;	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = Var(48) = [1,100];	AI行動百分率
TriggerAll = Var(47) = 1;	超反応防止
TriggerAll = NumEnemy > 0
TriggerAll = P2MoveType = A
TriggerAll = P2StateNo = [200,2999]
TriggerAll = ((P2Dist X)+(Facing*EnemyNear,Facing)*9*(EnemyNear,Vel X)) = [-10, 60]
TriggerAll = (P2StateType !=A) || ((P2StateType = A)&&(P2Dist Y=[-60,10]))
TriggerAll = StateType != A
Trigger1   = Ctrl
Trigger2   = (StateNo=[200,239]) && MoveGuarded
Trigger3   = StateNo=400 && MoveGuarded
Trigger4   = ((StateNo=301)||(StateNo=306)) && (Time>0)
Trigger5   = (StateNo=302)||(StateNo=307)
Trigger6   = (StateNo = [320,349]) && (AnimElem =6, >0)
Trigger7   = (StateNo = 500) && (AnimElem =5, >0)
Trigger8   = (StateNo = 540) && (AnimElem =4, >0)

[State -3, 200]
Type = ChangeState
Value = 200
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2Dist X = [0,60]
TriggerAll = P2Dist Y = [-30,0]
TriggerAll = P2StateNo < 3000
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,MoveType = A
Trigger1 = EnemyNear,Time < 3
Trigger1 = Var(48) = [1,40];	AI行動百分率
Trigger2 = EnemyNear,Time < 6
Trigger2 = Var(48) = [1,20];	AI行動百分率
Trigger3 = EnemyNear,Time < 9
Trigger3 = Var(48) = [1,10];	AI行動百分率
Trigger4 = EnemyNear,Time >= 9
Trigger4 = Var(48) = [1, 5];	AI行動百分率


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　萃夢想①　防御系
;--------------------------------------------------
;------------------------------　ＧＣ霊撃
[State -3, 802]
Type = ChangeState
Value = 802
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(43) > 0;	ボム有り
TriggerAll = Var(48) = [1,10];	AI行動百分率
TriggerAll = BackEdgeDist < 100
TriggerAll = P2MoveType = A
TriggerAll = P2StateNo < 3000
TriggerAll = P2Dist X = [-75,75]
Trigger1   = StateNo = 151 || StateNo = 153
Trigger2   = StateNo = 150 || StateNo = 152
Trigger2   = Time > 0

;------------------------------　ガード
[State -3, 120]
Type = ChangeState
Value = 120
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Ctrl = 1
TriggerAll = InGuardDist
TriggerAll = StateNo != [120,139]
TriggerAll = StateNo != [150,159]
Trigger1   = Var(41) = 0
Trigger2   = (Var(41) = 1) && (StateType != A)


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　萃夢想①　基本技連係系
;--------------------------------------------------

;------------------------------　立ち拳から
[State -3, 200to200]
Type = ChangeState
Value = 200
Trigger1 = StateNo = 200
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,60];	AI行動百分率

[State -3, 200to210]
Type = ChangeState
Value = 210
Trigger1 = StateNo = 200
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [61,100];	AI行動百分率

[State -3, 200to230]
Type = ChangeState
Value = 230
Trigger1 = StateNo = 200
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = P2Dist X = [1,30]
Trigger1 = P2Dist Y > -50
Trigger1 = P2StateType = A

[State -3, 200to200]
Type = ChangeState
Value = 200
Trigger1 = StateNo = 200
Trigger1 = PrevStateNo != 200
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = P2Dist X = [5,35]

[State -3, 200to210]
Type = ChangeState
Value = 210
Trigger1 = StateNo = 200
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,100];	AI行動百分率

;------------------------------　立ち蹴から
[State -3, 220to230]
Type = ChangeState
Value = 230
Trigger1 = StateNo = 220
Trigger1 = MoveContact
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = P2Dist X = [0,30]

[State -3, 220to210]
Type = ChangeState
Value = 210
Trigger1 = StateNo = 220
Trigger1 = MoveContact
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,100];	AI行動百分率

;------------------------------　レバー拳から（ヒットした場合）
[State -3, 211to3040]
Type = ChangeState
Value = 3040
TriggerAll = StateNo = 211
TriggerAll = MoveHit
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = (Var(40)>500)&&(Var(41)=0);	霊力有り
TriggerAll = RoundState = 2;	試合中
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(48) = [1,10];	AI行動百分率
Trigger2 = Power >= 2000;	パワー有り
Trigger2 = Var(48) = [1,50];	AI行動百分率

[State -3, 211to1000]
Type = ChangeState
Value = 1000
TriggerAll = StateNo = 211
TriggerAll = MoveHit
TriggerAll = P2StateType != A
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(41) = 0;	霊力有り
Trigger1 = Var(48) = [1,60];	AI行動百分率
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(43) > 0;		ボム有り
Trigger2 = Var(48) = [1,20];	AI行動百分率

[State -3, 211to1010]
Type = ChangeState
Value = 1010
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType != A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = Var(48) = [1,100];	AI行動百分率

[State -3, 211to1020]
Type = ChangeState
Value = 1020
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType = A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = P2Dist X < 80
Trigger1 = P2Dist Y >= -5

[State -3, 211to1030]
Type = ChangeState
Value = 1030
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType = A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = P2Dist X < 80
Trigger1 = P2Dist Y = [-30,-5]

[State -3, 211to345]
Type = ChangeState
Value = 345
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType = A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = P2Dist Y < -30

;------------------------------　レバー拳から（ガードされた場合）
[State -3, 211to440]
Type = ChangeState
Value = 440
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = P2StateType = S
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,10];	AI行動百分率

[State -3, 211to240]
Type = ChangeState
Value = 240
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = P2StateType = C
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,10];	AI行動百分率

[State -3, 211to1040]
Type = ChangeState
Value = 1040
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = Var(48) = [11,20];	AI行動百分率
Trigger1 = FrontEdgeDist < 100

[State -3, 211to1041]
Type = ChangeState
Value = 1041
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = Var(48) = [21,30];	AI行動百分率
Trigger1 = FrontEdgeDist < 100

[State -3, 211to340]
Type = ChangeState
Value = 340
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [11,70];	AI行動百分率

[State -3, 211to1060]
Type = ChangeState
Value = 1060
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [71,98];	AI行動百分率

;------------------------------　レバー蹴から（ヒットした場合）
[State -3, 230to3040]
Type = ChangeState
Value = 3040
Trigger1 = StateNo = 230
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(46) = 0;		ストーリーモード時無効
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = (Var(40)>500)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,5];	AI行動百分率

[State -3, 230to540]
Type = ChangeState
Value = 540
TriggerAll = StateNo = 230
TriggerAll = MoveHit
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = (Var(40)>300)&&(Var(41)=0);	霊力有り
Trigger1 = FrontEdgeDist >= 60

;------------------------------　レバー蹴から（ガードされた場合）
[State -3, 230to440]
Type = ChangeState
Value = 440
Trigger1 = StateNo = 230
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,10];	AI行動百分率

[State -3, 230to1040]
Type = ChangeState
Value = 1040
Trigger1 = StateNo = 230
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41)=0;		霊力有り
Trigger1 = Var(48) = [11,20];	AI行動百分率
Trigger1 = FrontEdgeDist < 100

[State -3, 230to1041]
Type = ChangeState
Value = 1041
Trigger1 = StateNo = 230
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41)=0;		霊力有り
Trigger1 = Var(48) = [21,30];	AI行動百分率
Trigger1 = FrontEdgeDist < 100

[State -3, 230to340]
Type = ChangeState
Value = 340
Trigger1 = StateNo = 230
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [11,98];	AI行動百分率

;------------------------------　屈蹴orクラッシュ蹴から（ヒットした場合）
[State -3, 420or440to3020]
Type = ChangeState
Value = 3020
Trigger1 = (StateNo = 420) || (StateNo = 440)
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(46) = 0;		ストーリーモード時無効
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = (Var(40)>500)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,30];	AI行動百分率
Trigger1 = P2StateType = A
Trigger1 = P2MoveType = H
Trigger1 = P2Dist X = [-60,60]

;------------------------------　屈蹴orクラッシュ蹴から（ガードされた場合）
[State -3, 420or440to801]
Type = ChangeState
Value = 801
TriggerAll = (StateNo = 420) || (StateNo = 440)
TriggerAll = MoveGuarded
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = Var(43) > 0;	ボム有り
TriggerAll = P2StateType != A
TriggerAll = P2MoveType = A
TriggerAll = P2Dist X = [-80,80]
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(48) = [1,90];	AI行動百分率
Trigger2 = Power >= 2000;	パワー有り

;------------------------------　デーモンロードウォークＡから
[State -3, 1000to801]
Type = ChangeState
Value = 801
TriggerAll = (Var(12) = 1000) && (StateNo = 119)
TriggerAll = MoveHit && (AnimElem =9, >0)
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = (Var(40)<500)||(Var(41)=1);	霊力少ない
TriggerAll = Var(43) > 0;	ボム有り
TriggerAll = P2Dist X = [-40, 0]
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(48) = [1,50];	AI行動百分率
Trigger2 = Power >= 2000;	パワー有り

[State -3, 1000to3020]
Type = ChangeState
Value = 3020
TriggerAll = (Var(12) = 1000) && (StateNo = 119)
TriggerAll = MoveHit && (AnimElem =9, >0)
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = (Var(40)>500)&&(Var(41)=0);	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2Dist X = [-40, 0]
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(48) = [1,50];	AI行動百分率
Trigger2 = Power >= 2000;	パワー有り

;------------------------------　霊撃から
[State -3, 801to3020]
Type = ChangeState
Value = 3020
Trigger1 = StateNo = 801
Trigger1 = AnimTime = 0
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(46) = 0;		ストーリーモード時無効
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(41)=0;		霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateType = A
Trigger1 = P2MoveType = H
Trigger1 = P2Dist X = [-60,60]

;------------------------------　着地から（空中蹴ヒット後）
[State -3, 52to3020]
Type = ChangeState
Value = 3020
Trigger1 = StateNo = 52
Trigger1 = Time = 1
Trigger1 = PrevStateNo = 620
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(46) = 0;		ストーリーモード時無効
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = (Var(40)>500)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [1,30];	AI行動百分率
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateType = A
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo != [120,159]
Trigger1 = P2Dist X = [-50,50]

;------------------------------　デーモンロードウォークＡorＢから（ガードされた場合）
[State -3, 1001or1012to801]
Type = ChangeState
Value = 801
TriggerAll = (StateNo = 1001) || (StateNo = 1012)
TriggerAll = MoveGuarded
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = (Var(40)<500)||(Var(41)=1);	霊力少ない
TriggerAll = Var(43) > 0;	ボム有り
TriggerAll = P2StateType != A
TriggerAll = P2MoveType = A
TriggerAll = P2Dist X = [-80,80]
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(48) = [1,90];	AI行動百分率
Trigger2 = Power >= 2000;	パワー有り

[State -3, 1001or1012to3020]
Type = ChangeState
Value = 3020
Trigger1 = (StateNo = 1001) || (StateNo = 1012)
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(46) = 0;		ストーリーモード時無効
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = (Var(40)>500)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [1,90];	AI行動百分率
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateType != A
Trigger1 = P2MoveType = A
Trigger1 = P2Dist X = [-80,80]


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　萃夢想①　射撃連係系
;--------------------------------------------------
;------------------------------　立ち射撃１から
[State -3, 340to103]
Type = ChangeState
Value = 103
Trigger1 = StateNo = 340
Trigger1 = AnimElem = 6, >0
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
;Trigger1 = (Var(40)>300)&&(Var(41)=0);	霊力有り

;------------------------------　屈射撃から
[State -3, 540to103]
Type = ChangeState
Value = 103
Trigger1 = StateNo = 540
Trigger1 = AnimElem = 4, >0
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
;Trigger1 = Var(48) = [1,90];	AI行動百分率
Trigger1 = P2MoveType = H

;------------------------------　サーヴァントフライヤーから
[State -3, 1060to103]
Type = ChangeState
Value = 103
Trigger1 = StateNo = 1060
Trigger1 = Time > 35
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
;Trigger1 = (Var(40)>300)&&(Var(41)=0);	霊力有り

;------------------------------　拳ショット系から
[State -3, 302to3060]
Type = ChangeState
Value = 3060
TriggerAll = StateNo = 302
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = (Var(40)>500)&&(Var(41)=0);	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = NumHelper(6000) > 4
TriggerAll = P2StateType = S
TriggerAll = P2MoveType = H
TriggerAll = P2StateNo != [120,159]
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(48) = [1,80];	AI行動百分率
Trigger2 = Power >= 2000;	パワー有り

[State -3, 302to103]
Type = ChangeState
Value = 103
Trigger1 = StateNo = 302
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = P2StateNo != [5100,5129]

;------------------------------　拳ショット系強制連続発射
[State -3, 301to301]
Type = ChangeState
Value = 301
Trigger1 = StateNo = 301
Trigger1 = AnimTime = 0
Trigger1 = Var(20) > 0;		ショット回数
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = P2StateNo != [5100,5129]

;------------------------------　高速ジャンプ分岐
[State -3, VarSet]
Type = VarSet
Trigger1 = StateNo = 103
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
sysvar(1) = 0

[State -3, VarSet]
Type = VarSet
Trigger1 = StateNo = 103
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = BackEdgeDist > 60
Trigger1 = P2Dist X = [0,100]
Trigger1 = !((P2StateType=A)&&(P2MoveType=H))
sysvar(1) = -1

[State -3, VarSet]
Type = VarSet
Trigger1 = StateNo = 103
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = FrontEdgeDist > 100
Trigger1 = PrevStateNo = 1060
Trigger1 = P2Dist X = [0,100]
Trigger1 = !((P2StateType=A)&&(P2MoveType=H))
sysvar(1) = 0

[State -3, Upper45Deg];空中射撃１
Type = ChangeState
Value = 740
Trigger1 = StateNo = 104
Trigger1 = Time >= 3
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [1, 100];	AI行動百分率
Trigger1 = P2Dist X > 0
Trigger1 = NumEnemy > 0
Trigger1 = (P2Dist X-12*(Vel X-Facing*EnemyNear,Facing*EnemyNear,Vel X)) > 2.4*Abs(P2Dist Y-Const(Size.Mid.Pos.Y)+EnemyNear,Const(Size.Mid.Pos.Y)-12*(Vel Y-EnemyNear,Vel Y))
;Trigger1 = P2Dist X > 2.4*Abs(P2Dist Y)
Trigger1 = P2Dist Y > -50

[State -3, Under45Deg];空中射撃２
Type = ChangeState
Value = 745
Trigger1 = StateNo = 104
Trigger1 = Time >= 3
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [1, 100];	AI行動百分率
Trigger1 = P2Dist X > 0
Trigger1 = P2Dist Y > 0
Trigger1 = NumEnemy > 0
Trigger1 = (P2Dist X-12*(Vel X-Facing*EnemyNear,Facing*EnemyNear,Vel X)) <= 2.4*Abs(P2Dist Y-Const(Size.Mid.Pos.Y)+EnemyNear,Const(Size.Mid.Pos.Y)-12*(Vel Y-EnemyNear,Vel Y))
Trigger1 = (P2Dist X-12*(Vel X-Facing*EnemyNear,Facing*EnemyNear,Vel X)) >  1.2*Abs(P2Dist Y-Const(Size.Mid.Pos.Y)+EnemyNear,Const(Size.Mid.Pos.Y)-12*(Vel Y-EnemyNear,Vel Y))
;Trigger1 = P2Dist X <= 2.4*Abs(P2Dist Y)
;Trigger1 = P2Dist X >  1.2*Abs(P2Dist Y)

[State -3, 104to115];空中バックダッシュ
Type = ChangeState
Value = 115
Trigger1 = StateNo = 104
Trigger1 = Time > 3
Trigger1 = Var(49) = 1;	AI操作
Trigger1 = Var(58) = 0;	萃夢想モード時
Trigger1 = BackEdgeDist > 30
Trigger1 = P2Dist X = [0,120]
Trigger1 = NumEnemy > 0
Trigger1 = (P2StateNo = [120,159]) || (EnemyNear,Ctrl)
Trigger1 = Pos Y < -50

;------------------------------　空中ダッシュ分岐
[State -3, Upper45Deg];空中射撃１
Type = ChangeState
Value = 740
Trigger1 = (StateNo = 111) || (StateNo = 116)
Trigger1 = Time > 9
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [1, 90];	AI行動百分率
Trigger1 = Pos Y < -40
Trigger1 = P2Dist X > 0
Trigger1 = NumEnemy > 0
Trigger1 = (P2Dist X-12*(Vel X-Facing*EnemyNear,Facing*EnemyNear,Vel X)) > 2.4*Abs(P2Dist Y-Const(Size.Mid.Pos.Y)+EnemyNear,Const(Size.Mid.Pos.Y)-12*(Vel Y-EnemyNear,Vel Y))
;Trigger1 = P2Dist X > 2.4*Abs(P2Dist Y)
Trigger1 = P2Dist Y > -50

[State -3, Under45Deg];空中射撃２
Type = ChangeState
Value = 745
Trigger1 = (StateNo = 111) || (StateNo = 116)
Trigger1 = Time > 9
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>200)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [1, 90];	AI行動百分率
Trigger1 = Pos Y < -40
Trigger1 = P2Dist X > 0
Trigger1 = P2Dist Y > 0
Trigger1 = NumEnemy > 0
Trigger1 = (P2Dist X-12*(Vel X-Facing*EnemyNear,Facing*EnemyNear,Vel X)) <= 2.4*Abs(P2Dist Y-Const(Size.Mid.Pos.Y)+EnemyNear,Const(Size.Mid.Pos.Y)-12*(Vel Y-EnemyNear,Vel Y))
Trigger1 = (P2Dist X-12*(Vel X-Facing*EnemyNear,Facing*EnemyNear,Vel X)) >  1.2*Abs(P2Dist Y-Const(Size.Mid.Pos.Y)+EnemyNear,Const(Size.Mid.Pos.Y)-12*(Vel Y-EnemyNear,Vel Y))
;Trigger1 = P2Dist X <= 2.4*Abs(P2Dist Y)
;Trigger1 = P2Dist X >  1.2*Abs(P2Dist Y)

;------------------------------　空中射撃系分岐
[State -3, After A-Shot];空中前ダッシュ
Type = ChangeState
Value = 110
TriggerAll = StateType = A
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(10) > 1;	ダッシュ回数
TriggerAll = Var(48) = [1, 95];	AI行動百分率
TriggerAll = Pos Y < -45
TriggerAll = (P2Dist X > 30) || (P2Dist X < 10)
Trigger1   = (StateNo=[700,709]) && (StateNo%5=2)
Trigger2   = (StateNo=[720,749]) && (StateNo%5=1) && (Time>0)

[State -3, After A-Shot];空中後ダッシュ
Type = ChangeState
Value = 115
TriggerAll = StateType = A
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = Var(10) > 1;	ダッシュ回数
TriggerAll = Var(48) = [1, 95];	AI行動百分率
TriggerAll = Pos Y < -45
TriggerAll = P2Dist X = [10,30]
Trigger1   = (StateNo=[700,709]) && (StateNo%5=2)
Trigger2   = (StateNo=[720,749]) && (StateNo%5=1) && (Time>0)


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　萃夢想①　始動系
;--------------------------------------------------

;------------------------------　立ち状態から（至近距離）
[State -3, 0to105]
Type = ChangeState
Value = 105
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [91,100];	AI行動百分率
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2MoveType = A
Trigger1 = P2Dist X = [0,100]
Trigger1 = P2MoveType = A
Trigger1 = InGuardDist
Trigger1 = BackEdgeDist > 80

[State -3, 0to105]
Type = ChangeState
Value = 105
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2Dist X = [0,40]
Trigger1 = P2StateType != A
Trigger1 = P2MoveType = I
Trigger1 = BackEdgeDist > 80
Trigger1 = Var(48) = [91,100];	AI行動百分率
Trigger1 = !InGuardDist

[State -3, 0to103]
Type = ChangeState
Value = 103
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2Dist X = [0,40]
Trigger1 = P2StateType != A
Trigger1 = P2MoveType = I
Trigger1 = Var(48) = [91,100];	AI行動百分率
Trigger1 = !InGuardDist

[State -3, 0to220]
Type = ChangeState
Value = 220
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2Dist X = [0,40]
Trigger1 = (P2StateType = S)||((P2StateType = C)&&(Var(48)=[1,50]))
Trigger1 = !InGuardDist

[State -3, 0to200]
Type = ChangeState
Value = 200
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2BodyDist X = [0,45]
Trigger1 = P2Dist Y > -50
Trigger1 = !InGuardDist

[State -3, 0to100]
Type = ChangeState
Value = 100
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2StateNo = [5100,5119]
TriggerAll = P2BodyDist X = [0,45]
TriggerAll = !InGuardDist
Trigger1 = BackEdgeDist <= 80

[State -3, 0to105]
Type = ChangeState
Value = 105
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2StateNo = [5100,5129]
TriggerAll = P2BodyDist X = [0,45]
TriggerAll = !InGuardDist
Trigger1 = BackEdgeDist > 80

;------------------------------　立ち状態から（近～中距離）
[State -3, 0to100]
Type = ChangeState
Value = 100
TriggerAll = NumEnemy > 0
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 0;	萃夢想モード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = !((P2StateNo=7042)&&(P2StateType=A)&&(P2MoveType=H))
;TriggerAll = P2Dist Y +((14*EnemyNear,Vel Y)+(14*(EnemyNear,Const(Movement.YAccel)))) = [-120,-60]
TriggerAll = P2Dist Y +((14*EnemyNear,Vel Y)+(14*0.34)) = [-120,-60]
TriggerAll = P2StateType = A
TriggerAll = !InGuardDist
Trigger1 = P2MoveType = I
Trigger1 = P2Dist X = [1,160]
Trigger1 = FrontEdgeDist < 100
Trigger1 = Var(48) = [1,20];	AI行動百分率
Trigger2 = P2MoveType = H
Trigger2 = P2Dist X = [1,160]
Trigger2 = FrontEdgeDist < 100
Trigger3 = P2MoveType = H
Trigger3 = P2Dist X = [20,160]

;------------------------------　立ち状態から（近距離）
[State -3, 0to105]
Type = ChangeState
Value = 105
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,10];	AI行動百分率
Trigger1 = P2BodyDist X = [60,100]
Trigger1 = !((P2StateType=A)&&(P2MoveType=H))

[State -3, 0to1030]
Type = ChangeState
Value = 1030
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [11,20];	AI行動百分率
Trigger1 = P2BodyDist X = [60,100]
Trigger1 = BackEdgeDist < 60

[State -3, 0to20]
Type = ChangeState
Value = 20
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2BodyDist X = [45,100]
Trigger1 = !InGuardDist

;------------------------------　立ち状態から（中距離、相手が倒れている）
[State -3, 0to20]
Type = ChangeState
Value = 20
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo = [5100,5129]
Trigger1 = !InGuardDist

;------------------------------　立ち状態から（中距離、相手が倒れていない）
[State -3, 0to100]
Type = ChangeState
Value = 100
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,30];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2MoveType != A
Trigger1 = !InGuardDist

[State -3, 0to420]
Type = ChangeState
Value = 420
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [31,60];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5119]
Trigger1 = P2MoveType != A
Trigger1 = !InGuardDist

[State -3, 0to1040]
Type = ChangeState
Value = 1040
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [61,70];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5119]
;Trigger1 = P2MoveType != A
;Trigger1 = !InGuardDist

[State -3, 0to340]
Type = ChangeState
Value = 340
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>600)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [31,90];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2StateType != A
Trigger1 = !InGuardDist
Trigger1 = P2MoveType != A

[State -3, 0to345]
Type = ChangeState
Value = 345
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>600)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [31,90];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2StateType = A
Trigger1 = !InGuardDist
Trigger1 = P2MoveType != A

[State -3, 0to105]
Type = ChangeState
Value = 105
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [91,95];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
;Trigger1 = P2MoveType != A
;Trigger1 = !InGuardDist

[State -3, 0to20]
Type = ChangeState
Value = 20
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = !InGuardDist

;------------------------------　立ち状態から（遠距離）
[State -3, 0to1010]
Type = ChangeState
Value = 1010
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,20];	AI行動百分率
Trigger1 = P2BodyDist X > 160
Trigger1 = P2StateNo != [5100,5119]

[State -3, 0to1040]
Type = ChangeState
Value = 1040
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [21,30];	AI行動百分率
Trigger1 = P2BodyDist X > 160
Trigger1 = P2StateNo != [5100,5119]

[State -3, 0to340]
Type = ChangeState
Value = 340
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>600)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,40];	AI行動百分率
Trigger1 = P2BodyDist X > 160
Trigger1 = !InGuardDist
Trigger1 = P2MoveType != A

[State -3, 0to40]
Type = ChangeState
Value = 40
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [41,60];	AI行動百分率
Trigger1 = P2BodyDist X = [180, 220]

[State -3, 0to300]
Type = ChangeState
Value = 300
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>600)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [41,70];	AI行動百分率
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2MoveType != A
Trigger1 = P2BodyDist X > 200
Trigger1 = !InGuardDist
Trigger1 = P2MoveType != A

[State -3, 0to340]
Type = ChangeState
Value = 340
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>600)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [71,95];	AI行動百分率
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2MoveType != A
Trigger1 = P2BodyDist X > 200
Trigger1 = !InGuardDist
Trigger1 = P2MoveType != A

[State -3, 0to1060]
Type = ChangeState
Value = 1060
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = (Var(40)>600)&&(Var(41)=0);	霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [96,100];	AI行動百分率
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2MoveType != A
Trigger1 = P2BodyDist X > 200
Trigger1 = !InGuardDist
Trigger1 = P2MoveType != A

;------------------------------　空中状態から
[State -3, 101to600]
Type = ChangeState
Value = 600
Trigger1 = StateType = A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,60];	AI行動百分率
Trigger1 = (P2Dist X -(Vel X*10)) = [-120,50]
Trigger1 = Pos Y+10*(Vel Y) < 0

;------------------------------　ダッシュから
[State -3, 101to600]
Type = ChangeState
Value = 600
Trigger1 = StateNo = 101
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Time = [4,10]
Trigger1 = (P2Dist X -75) = [-120,50]
Trigger1 = P2Dist Y = [-60,100]
Trigger1 = P2StateType != A
Trigger1 = Pos Y+10*(Vel Y) < 0

[State -3, 101to620]
Type = ChangeState
Value = 620
Trigger1 = StateNo = 101
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = Time = [4,10]
Trigger1 = (P2Dist X -60) = [-80,50]
Trigger1 = P2Dist Y = [-100,60]
Trigger1 = P2StateType = A

;------------------------------　ジャンプから
[State -3, 50to110]
Type = ChangeState
Value = 110
Trigger1 = StateNo = 50
Trigger1 = Time = 9
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = P2BodyDist X = [160, 240]

;------------------------------　空中ダッシュから
[State -3, 111to600]
Type = ChangeState
Value = 600
Trigger1 = StateNo = 111
Trigger1 = Time = 10
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 0;		萃夢想モード時
Trigger1 = P2Dist X = [10, 100]
;Trigger1 = Pos Y > -60
Trigger1 = Pos Y+10*(Vel Y) < 0


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　アレンジ①　反撃系
;--------------------------------------------------
;------------------------------　デーモンキングレイ
[State -3, 3240]
Type = ChangeState
Value = 3240
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = Power >= 1000;	パワー有り
TriggerAll = (Var(40)>300)&&(Var(41)=0);	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = Var(48) = [1,10];	AI行動百分率
TriggerAll = Var(47) = 1;	超反応防止
Trigger1   = P2StateType = A	
Trigger1   = P2MoveType = A || P2MoveType = H
Trigger1   = P2Dist X = [-30,30]
Trigger1   = P2Dist Y = [-200,-60]
Trigger1   = StateType != A && Ctrl

;------------------------------　デーモンロードバレット地上Ａ
[State -3, 1140]
Type = ChangeState
Value = 1140
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = Var(41) = 0;	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = Var(48) = [1,30];	AI行動百分率
TriggerAll = Var(47) = 1;	超反応防止
TriggerAll = NumEnemy > 0
TriggerAll = P2MoveType = A
TriggerAll = P2StateNo = [200,2999]
TriggerAll = P2Dist X = [0, 120]
TriggerAll = (P2StateType !=A)
TriggerAll = StateType != A
Trigger1   = Ctrl
Trigger2   = (StateNo=[200,239]) && MoveGuarded
Trigger3   = StateNo=400 && MoveGuarded
Trigger4   = ((StateNo=301)||(StateNo=306)) && (Time>0)
Trigger5   = (StateNo=302)||(StateNo=307)
Trigger6   = (StateNo = [320,349]) && (AnimElem =6, >0)
Trigger7   = (StateNo = 500) && (AnimElem =5, >0)
Trigger8   = (StateNo = 540) && (AnimElem =4, >0)

;------------------------------　デーモンロードバレット地上Ｂ
[State -3, 1145]
Type = ChangeState
Value = 1145
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = Var(41) = 0;	霊力有り
TriggerAll = RoundState = 2;	試合中
TriggerAll = Var(48) = [1,30];	AI行動百分率
TriggerAll = Var(47) = 1;	超反応防止
TriggerAll = NumEnemy > 0
TriggerAll = P2MoveType = A
TriggerAll = P2StateNo = [200,2999]
TriggerAll = P2Dist X = [0, 100]
TriggerAll = ((P2StateType = A)&&(P2Dist Y=[-80,10]))
TriggerAll = StateType != A
Trigger1   = Ctrl
Trigger2   = (StateNo=[200,239]) && MoveGuarded
Trigger3   = StateNo=400 && MoveGuarded
Trigger4   = ((StateNo=301)||(StateNo=306)) && (Time>0)
Trigger5   = (StateNo=302)||(StateNo=307)
Trigger6   = (StateNo = [320,349]) && (AnimElem =6, >0)
Trigger7   = (StateNo = 500) && (AnimElem =5, >0)
Trigger8   = (StateNo = 540) && (AnimElem =4, >0)

[State -3, 200]
Type = ChangeState
Value = 200
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2Dist X = [0,60]
TriggerAll = P2Dist Y = [-30,0]
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,MoveType = A
Trigger1 = EnemyNear,Time < 3
Trigger1 = Var(48) = [1,40];	AI行動百分率
Trigger2 = EnemyNear,Time < 6
Trigger2 = Var(48) = [1,20];	AI行動百分率
Trigger3 = EnemyNear,Time < 9
Trigger3 = Var(48) = [1,10];	AI行動百分率
Trigger4 = EnemyNear,Time >= 9
Trigger4 = Var(48) = [1, 5];	AI行動百分率


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　アレンジ①　防御系
;--------------------------------------------------

;------------------------------　ＧＣ霊撃
[State -3, 802]
Type = ChangeState
Value = 802
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = Var(43) > 0;	ボム有り
TriggerAll = Var(48) = [1,2];	AI行動百分率
Trigger1   = StateNo = 151 || StateNo = 153
Trigger1   = BackEdgeDist = [0,60]
Trigger1   = P2MoveType = A
Trigger1   = P2StateNo < 3000
Trigger1   = P2BodyDist X = [0,30]

;------------------------------　ガード
[State -3, 120]
Type = ChangeState
Value = 120
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = Ctrl = 1
TriggerAll = InGuardDist
TriggerAll = StateNo != [120,139]
TriggerAll = StateNo != [150,159]
Trigger1   = Var(41) = 0
Trigger2   = (Var(41) = 1) && (StateType != A)


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　アレンジ①　基本技連係系
;--------------------------------------------------

;------------------------------　立ち拳から
[State -3, 200to200]
Type = ChangeState
Value = 200
Trigger1 = StateNo = 200
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,80];	AI行動百分率

[State -3, 200to210]
Type = ChangeState
Value = 210
Trigger1 = StateNo = 200
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [81,100];	AI行動百分率

[State -3, 200to230]
Type = ChangeState
Value = 230
Trigger1 = StateNo = 200
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = P2Dist X = [1,30]
Trigger1 = P2Dist Y > -50
Trigger1 = P2StateType = A

[State -3, 200to200]
Type = ChangeState
Value = 200
Trigger1 = StateNo = 200
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = P2Dist X = [5,40]

[State -3, 200to210]
Type = ChangeState
Value = 210
Trigger1 = StateNo = 200
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,100];	AI行動百分率

;------------------------------　立ち蹴から
[State -3, 220to230]
Type = ChangeState
Value = 230
Trigger1 = StateNo = 220
Trigger1 = MoveContact
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = P2Dist X = [0,30]

[State -3, 220to210]
Type = ChangeState
Value = 210
Trigger1 = StateNo = 220
Trigger1 = MoveContact
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,100];	AI行動百分率

;------------------------------　レバー拳から（ヒットした場合）
[State -3, 211to1100]
Type = ChangeState
Value = 1100
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType != A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = Var(48) = [1,50];	AI行動百分率

[State -3, 211to1110]
Type = ChangeState
Value = 1110
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType != A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = Var(48) = [51,100];	AI行動百分率

[State -3, 211to1145]
Type = ChangeState
Value = 1145
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType = A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = P2Dist X < 80
Trigger1 = P2Dist Y >= -60

[State -3, 211to345]
Type = ChangeState
Value = 345
Trigger1 = StateNo = 211
Trigger1 = MoveHit
Trigger1 = P2StateType = A
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = (Var(40)>300)&&(Var(41)=0);	霊力有り
Trigger1 = P2Dist Y < -60

;------------------------------　レバー拳から（ガードされた場合）
[State -3, 211to440]
Type = ChangeState
Value = 440
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = P2StateType = S
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,20];	AI行動百分率

[State -3, 211to240]
Type = ChangeState
Value = 240
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = P2StateType = C
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,20];	AI行動百分率

[State -3, 211to340]
Type = ChangeState
Value = 340
Trigger1 = StateNo = 211
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = (Var(40)>300)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [21,90];	AI行動百分率
Trigger1 = FrontEdgeDist >= 100

;------------------------------　レバー蹴から（ヒットした場合）
[State -3, 230to3240]
Type = ChangeState
Value = 3240
Trigger1 = StateNo = 230
Trigger1 = MoveHit
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(46) = 0;		ストーリーモード時無効
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = (Var(40)>300)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [1,30];	AI行動百分率
Trigger1 = FrontEdgeDist < 60

[State -3, 230to540]
Type = ChangeState
Value = 540
TriggerAll = StateNo = 230
TriggerAll = MoveHit
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = (Var(40)>300)&&(Var(41)=0);	霊力有り
TriggerAll = P2Dist Y < -40
Trigger1 = FrontEdgeDist >= 100
Trigger2 = FrontEdgeDist < 100
Trigger2 = Var(48) = [1,60];	AI行動百分率

[State -3, 230to1145]
Type = ChangeState
Value = 1145
TriggerAll = StateNo = 230
TriggerAll = MoveHit
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = Var(41) = 0;	霊力有り
Trigger1 = FrontEdgeDist >= 100
Trigger2 = FrontEdgeDist < 100
Trigger2 = Var(48) = [1,60];	AI行動百分率

;------------------------------　レバー蹴から（ガードされた場合）
[State -3, 230to440]
Type = ChangeState
Value = 440
Trigger1 = StateNo = 230
Trigger1 = MoveGuarded
Trigger1 = P2StateType = S
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,20];	AI行動百分率

[State -3, 230to240]
Type = ChangeState
Value = 240
Trigger1 = StateNo = 230
Trigger1 = MoveGuarded
Trigger1 = P2StateType = C
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,20];	AI行動百分率

[State -3, 230to340]
Type = ChangeState
Value = 340
Trigger1 = StateNo = 230
Trigger1 = MoveGuarded
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = (Var(40)>300)&&(Var(41)=0);	霊力有り
Trigger1 = Var(48) = [21,90];	AI行動百分率
Trigger1 = FrontEdgeDist >= 100

;------------------------------　デーモンロードステップＢから
[State -3, 1114to801]
Type = ChangeState
Value = 801
TriggerAll = (Var(12) = 1114) && (StateNo = 119)
TriggerAll = MoveHit
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = Var(46) = 0;	ストーリーモード時無効
TriggerAll = (Var(40)>300)&&(Var(41)=0);	霊力有り
TriggerAll = Var(43) > 0;	ボム有り
TriggerAll = P2Dist X = [0, 50]
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(48) = [1,50];	AI行動百分率
Trigger2 = Power >= 2000;	パワー有り

;------------------------------　霊撃から
[State -3, 801to3240]
Type = ChangeState
Value = 3240
Trigger1 = StateNo = 801
Trigger1 = AnimTime = 0
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(46) = 0;		ストーリーモード時無効
Trigger1 = Power >= 1000;	パワー有り
Trigger1 = Var(41)=0;		霊力有り
Trigger1 = RoundState = 2
Trigger1 = P2StateType = A
Trigger1 = P2MoveType = H
Trigger1 = P2Dist X = [-60,60]


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	AI操作　アレンジ①　始動系
;--------------------------------------------------

;------------------------------　立ち状態から（至近距離）
[State -3, 0to220]
Type = ChangeState
Value = 220
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,80];	AI行動百分率
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2Dist X = [0,45]
Trigger1 = P2StateType = S
Trigger1 = !InGuardDist

[State -3, 0to200]
Type = ChangeState
Value = 200
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2BodyDist X = [0,45]
Trigger1 = P2Dist Y > -50
Trigger1 = !InGuardDist

[State -3, 0to100]
Type = ChangeState
Value = 100
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2StateNo = [5100,5129]
TriggerAll = P2BodyDist X = [0,45]
TriggerAll = !InGuardDist
Trigger1 = Var(48) = [1,50];	AI行動百分率
Trigger1 = BackEdgeDist > 80
Trigger2 = BackEdgeDist <= 80

[State -3, 0to105]
Type = ChangeState
Value = 105
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2StateNo = [5100,5129]
TriggerAll = P2BodyDist X = [0,45]
TriggerAll = !InGuardDist
Trigger1 = Var(48) = [51,100];	AI行動百分率
Trigger1 = BackEdgeDist > 80

;------------------------------　立ち状態から（近～中距離）
[State -3, 0to100]
Type = ChangeState
Value = 100
TriggerAll = NumEnemy > 0
TriggerAll = StateType != A && Ctrl
TriggerAll = Alive;		生存
TriggerAll = Var(49) = 1;	AI操作
TriggerAll = Var(58) = 1;	アレンジモード時
TriggerAll = RoundState = 2;	試合中
TriggerAll = P2Dist Y +((14*EnemyNear,Vel Y)+(14*0.34)) = [-120,-60]
TriggerAll = P2StateType = A
TriggerAll = !InGuardDist
Trigger1 = P2MoveType = I
Trigger1 = P2Dist X = [1,160]
Trigger1 = FrontEdgeDist < 100
Trigger1 = Var(48) = [1,20];	AI行動百分率
Trigger2 = P2MoveType = H
Trigger2 = P2Dist X = [1,160]
Trigger2 = FrontEdgeDist < 100
Trigger3 = P2MoveType = H
Trigger3 = P2Dist X = [20,160]

;------------------------------　立ち状態から（近距離）
[State -3, 0to105]
Type = ChangeState
Value = 105
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,10];	AI行動百分率
Trigger1 = P2BodyDist X = [60,100]
Trigger1 = !((P2StateType=A)&&(P2MoveType=H))

[State -3, 0to20]
Type = ChangeState
Value = 20
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2BodyDist X = [45,100]
Trigger1 = !InGuardDist

;------------------------------　立ち状態から（中距離、相手が倒れている）
[State -3, 0to20]
Type = ChangeState
Value = 20
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo = [5100,5129]
Trigger1 = !InGuardDist

;------------------------------　立ち状態から（中距離、相手が倒れていない）
[State -3, 0to100]
Type = ChangeState
Value = 100
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,30];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2MoveType != A
Trigger1 = !InGuardDist

[State -3, 0to420]
Type = ChangeState
Value = 420
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [31,60];	AI行動百分率
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = P2MoveType != A
Trigger1 = !InGuardDist

[State -3, 0to20]
Type = ChangeState
Value = 20
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = P2BodyDist X = [100,160]
Trigger1 = P2StateNo != [5100,5129]
Trigger1 = !InGuardDist

;------------------------------　立ち状態から（遠距離）
[State -3, 0to1110]
Type = ChangeState
Value = 1110
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,5];	AI行動百分率
Trigger1 = P2BodyDist X > 160

[State -3, 0to1140]
Type = ChangeState
Value = 1140
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Var(41) = 0;		霊力有り
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [6,20];	AI行動百分率
Trigger1 = P2BodyDist X = [140,190]

[State -3, 0to40]
Type = ChangeState
Value = 40
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [21,50];	AI行動百分率
Trigger1 = P2BodyDist X = [180, 220]

[State -3, 0to20]
Type = ChangeState
Value = 20
Trigger1 = StateType != A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,100];	AI行動百分率
Trigger1 = P2BodyDist X > 160

;------------------------------　空中状態から
[State -3, 101to600]
Type = ChangeState
Value = 600
Trigger1 = StateType = A && Ctrl
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = RoundState = 2;	試合中
Trigger1 = Var(48) = [1,60];	AI行動百分率
Trigger1 = (P2Dist X -(Vel X*10)) = [-120,50]

;------------------------------　ダッシュから
[State -3, 101to600]
Type = ChangeState
Value = 600
Trigger1 = StateNo = 101
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Time = [7,10]
Trigger1 = (P2Dist X -75) = [-120,50]
Trigger1 = P2Dist Y = [-60,100]
Trigger1 = P2StateType != A

[State -3, 101to620]
Type = ChangeState
Value = 620
Trigger1 = StateNo = 101
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = Time = [6,10]
Trigger1 = (P2Dist X -60) = [-80,50]
Trigger1 = P2Dist Y = [-100,60]
Trigger1 = P2StateType = A

;------------------------------　ジャンプから
[State -3, 50to110]
Type = ChangeState
Value = 110
Trigger1 = StateNo = 50
Trigger1 = Time = 9
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = P2BodyDist X = [160, 240]

;------------------------------　空中ダッシュから
[State -3, 111to600]
Type = ChangeState
Value = 600
Trigger1 = StateNo = 111
Trigger1 = Time = 10
Trigger1 = Alive;		生存
Trigger1 = Var(49) = 1;		AI操作
Trigger1 = Var(58) = 1;		アレンジモード時
Trigger1 = P2BodyDist X = [10, 100]
Trigger1 = Pos Y > -60
