
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	常時監視ステート
;■■■■■■■■■■■■■■■■■■■■■■■■■
[Statedef -2]

[State -2];笑い声のスイッチ
type = varrandom
trigger1 = 1
v= 38
range = 30

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	オプション関係
;--------------------------------------------------
[State -2, VarSet];霊力ゲージ表示位置 X
Type = VarSet
Trigger1 = 1
V = 36
Value = 109

[State -2, VarSet];霊力ゲージ表示位置 Y
Type = VarSet
Trigger1 = 1
V = 37
Value = 234

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	システム関係
;--------------------------------------------------
[State -2, Helper];霊力表示用ヘルパー呼び出し
Type = Helper
Trigger1 = NumHelper(6900) = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6900
StateNo = 6900
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State -2, VarSet];空中ダッシュ制御　初期化
Type = VarSet
Trigger1 = Time = 0
Trigger1 = StateType != A
V = 10
Value = 3

[State -2, VarSet];高速ジャンプ　入力時間設定
Type = VarSet
Trigger1 = Command = "2"
V = 11
Value = 10

[State -2, VarAdd];高速ジャンプ　入力時間減少
Type = VarAdd
Trigger1 = Var(11) > 0
V = 11
Value = -1

[State -2, AfterImage];ダメージ時残像消去
Type = AfterImage
Trigger1 = MoveType = H
Trigger2 = StateNo = [0,40]
Trigger3 = StateNo = 52
Time = 0
IgnoreHitPause = 1

[State -2, AssertSpecial];空中防御不可能（霊力無しの時）
Type = AssertSpecial
Trigger1 = Var(41) = 1
Flag = NoAirGuard

[State -2, VarSet];ガードクラッシュ判定　初期化
Type = VarSet
Trigger1 = MoveType = H
Trigger2 = Ctrl
V = 33
Value = 0

[State -2, VarSet];カウンターヒット判定　初期化
Type = VarSet
Trigger1 = MoveType = H
Trigger2 = Ctrl
V = 35
Value = 0

[State -2, VarSet];起き上がり遅延時間の設定
Type = VarSet
Trigger1 = MoveType != H
V = 9
Value = 60

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	グレイズ処理（対 東方キャラ用）
;--------------------------------------------------
[State -2, VarSet];グレイズON
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = Var(16) = 0
TriggerAll = StateNo = [100,119]
Trigger1   = (EnemyNear,Name="Marisa Kirisame")		&&(EnemyNear,AuthorName="Toma")
Trigger2   = (EnemyNear,Name="Patchouli")		&&(EnemyNear,AuthorName="Toma")
Trigger3   = (EnemyNear,Name="remilia")			&&(EnemyNear,AuthorName="kuri")
Trigger4   = (EnemyNear,Name="youmu_konpaku")		&&(EnemyNear,AuthorName="rouge noir")
Trigger5   = (EnemyNear,Name="Yakumo Yukari")		&&(EnemyNear,AuthorName="Daiya (Diamond)")
Trigger6   = (EnemyNear,Name="Hong Meirin")		&&(EnemyNear,AuthorName="Daiya(Diamond)")
Trigger7   = (EnemyNear,Name="Alice_Margatroid")	&&(EnemyNear,AuthorName="SUI")
Trigger8   = (EnemyNear,Name="Alice Margatroid")	&&(EnemyNear,AuthorName="Souki")
Trigger9   = (EnemyNear,Name="Sakuya Izayoi")		&&(EnemyNear,AuthorName="nukenashi")
Trigger10  = (EnemyNear,Name="Yukari Yakumo")		&&(EnemyNear,AuthorName="Shiroto")
Trigger11  = (EnemyNear,Name="Izayoi Sakuya Brando")	&&(EnemyNear,AuthorName="GATT")
Trigger12  = (EnemyNear,Name="Reimu_Hakurei")		&&(EnemyNear,AuthorName="Kurogane")
Trigger13  = (EnemyNear,Name="Yukari_Yakumo")		&&(EnemyNear,AuthorName="Kurogane")
Trigger14  = (EnemyNear,Name="Yuyuko_Saigyouji")	&&(EnemyNear,AuthorName="Kurogane")
Trigger15  = (EnemyNear,Name="Youmu_Konpaku")		&&(EnemyNear,AuthorName="Kurogane")
Trigger16  = (EnemyNear,Name="Patchouli_Knowledge")	&&(EnemyNear,AuthorName="Kurogane")
Trigger17  = (EnemyNear,Name="Sakuya_Izayoi")		&&(EnemyNear,AuthorName="Aotsuki")
Trigger18  = (EnemyNear,Name="Suika_Ibuki")		&&(EnemyNear,AuthorName="Aotsuki")
Trigger19  = (EnemyNear,Name="Aya_Syameimaru")		&&(EnemyNear,AuthorName="Aotsuki")
Trigger20  = (EnemyNear,Name="Hong_Meirin")		&&(EnemyNear,AuthorName="Aotsuki")
V = 16
Value = 1

[State -2, VarSet];グレイズOFF
Type = VarSet
TriggerAll = Var(16) = 1
Trigger1   = StateNo != [100,119]
V = 16
Value = 0

[State -2, NotHitBy]
Type = NotHitBy
Trigger1 = Var(16) = 1
Value2 = , AP
Time = 1

[State -2, Helper]
Type = Helper
Trigger1 = NumHelper(6960) = 0
Trigger1 = Var(16) = 1
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6960
StateNo = 6960
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	霊力管理
;--------------------------------------------------
[State -2, VarSet];霊力最低値は 0
Type = VarSet
Trigger1 = Var(40) < 0
IgnoreHitPause = 1
V = 40
Value = 0

[State -2, VarSet];霊力最大値は 1000
Type = VarSet
Trigger1 = Var(40) > 1000
IgnoreHitPause = 1
V = 40
Value = 1000

[State -2, PlaySnd];霊力回復通知
Type = PlaySnd
Trigger1 = Var(40) = 1000
Trigger1 = Var(41) = 1
IgnoreHitPause = 1
Value = S100, 34

[State -2, VarSet];1000になったら霊力使用可能（制御 0）
Type = VarSet
Trigger1 = Var(40) = 1000
Trigger1 = Var(41) = 1
IgnoreHitPause = 1
V = 41
Value = 0

[State -2, PlaySnd];霊力切れ通知
Type = PlaySnd
Trigger1 = RoundState = 2
Trigger1 = Var(40) = 0
Trigger1 = Var(41) = 0
Trigger1 = !IsHelper
IgnoreHitPause = 1
Value = S100, 30

[State -2, VarSet];0まで減ったら霊力使用不可（制御 1）
Type = VarSet
Trigger1 = Var(40) = 0
Trigger1 = Var(41) = 0
IgnoreHitPause = 1
V = 41
Value = 1

[State -2, VarAdd];0まで減ったら上昇
Type = VarAdd
Trigger1 = Var(41) = 1
IgnoreHitPause = 1
V = 40
Value = 2

[State -2, VarAdd];自動回復
Type = VarAdd
Trigger1 = Var(42) = 0
Trigger1 = Var(40) < 1000
Trigger1 = Var(41) = 0
IgnoreHitPause = 1
V = 40
Value = 3

[State -2, VarAdd];霊力回復無効時間
Type = VarAdd
Trigger1 = Var(42) > 0
IgnoreHitPause = 1
V = 42
Value = -1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ボム管理
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
Trigger1 = Var(43) > 2
IgnoreHitPause = 1
V = 43
Value = 2

[State -2, VarSet]
Type = VarSet
Trigger1 = Var(43) < 0
IgnoreHitPause = 1
V = 43
Value = 0

[State -2, VarSet]
Type = VarSet
Trigger1 = Var(44) < 0
IgnoreHitPause = 1
V = 44
Value = 0

[State -2, VarAdd]
Type = VarAdd
Trigger1 = RoundState = 2
Trigger1 = Var(43) < 2
Trigger1 = Var(44) = 1
IgnoreHitPause = 1
V = 43
Value = 1

[State -2, VarAdd]
Type = VarAdd
Trigger1 = RoundState = 2
Trigger1 = Var(44) > 0
IgnoreHitPause = 1
V = 44
Value = -1

[State -2, VarSet]
Type = VarSet
Trigger1 = RoundState = 2
Trigger1 = Var(44) = 0
Trigger1 = Var(43) < 2
IgnoreHitPause = 1
V = 44
Value = 1800

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ダメージ補正
;--------------------------------------------------
[State -2, VarSet];最大値は100％
Type = VarSet
Trigger1 = FVar(10) != 1.00
Trigger1 = !(P2MoveType = H && (P2StateNo != [150,159]))
IgnoreHitPause = 1
FV = 10
Value = 1.00

[State -2, VarSet];最小値は１％
Type = VarSet
Trigger1 = FVar(10) < 0.01
IgnoreHitPause = 1
FV = 10
Value = 0.01

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	攻撃力上昇
;--------------------------------------------------
;体力最大時 1.00倍　体力最小時 1.20倍

[State -2, AttackMulSet]
Type = AttackMulSet
Trigger1 = Life < LifeMax
IgnoreHitPause = 1
Value = 1.00+(0.20*(LifeMax-Life)/LifeMax)

[State -2, VarSet]
Type = VarSet
Trigger1 = 1
IgnoreHitPause = 1
FV = 11
Value = 1.00+(0.20*(LifeMax-Life)/LifeMax)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	防御力上昇（被ダメージ量減少）
;--------------------------------------------------
;体力最大時 1.00倍　体力最小時 0.75倍

[State -2, DefenceMulSet]
Type = DefenceMulSet
Trigger1 = Life < LifeMax
IgnoreHitPause = 1
Value = 0.75+(0.25*Life/LifeMax)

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
Trigger1 = StateNo != [3040,3043]
Trigger1 = StateNo != [3050,3053]
Trigger1 = StateNo != [3525,3527]
Edge = 3,

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ガードエフェクト表示
;--------------------------------------------------
[State -2, Explod];立ちガードエフェクト
Type = Explod
TriggerAll = Time = 0
TriggerAll = NumExplod(6950) < 3
Trigger1 = StateNo = 150
Anim = 6950
ID = 6950
Pos = 14, -40
PosType = P1
Facing = 1
BindTime = -1
SprPriority = 10
OwnPal = 1

[State -2, Explod];屈ガードエフェクト
Type = Explod
TriggerAll = Time = 0
TriggerAll = NumExplod(6950) < 3
Trigger1 = StateNo = 152
Anim = 6950
ID = 6950
Pos = 20, -24
PosType = P1
Facing = 1
BindTime = -1
SprPriority = 10
OwnPal = 1

[State -2, Explod];空中ガードエフェクト
Type = Explod
TriggerAll = Time = 0
TriggerAll = NumExplod(6950) < 3
Trigger1 = StateNo = 154
Anim = 6950
ID = 6950
Pos = 31, -48
PosType = P1
Facing = 1
BindTime = -1
SprPriority = 10
OwnPal = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	攻撃エフェクト消去
;--------------------------------------------------
[State -2, RemoveExplod];レバー拳
Type = RemoveExplod
Trigger1 = StateNo != [210,211]
Trigger1 = NumExplod(210) > 0
IgnoreHitPause = 1
ID = 210

[State -2, RemoveExplod];レバー拳
Type = RemoveExplod
Trigger1 = StateNo != [210,211]
Trigger1 = NumExplod(211) > 0
IgnoreHitPause = 1
ID = 211

[State -2, RemoveExplod];クラッシュ拳
Type = RemoveExplod
Trigger1 = StateNo != 240
Trigger1 = NumExplod(240) > 0
IgnoreHitPause = 1
ID = 240

[State -2, RemoveExplod];クラッシュ蹴
Type = RemoveExplod
Trigger1 = StateNo != 440
Trigger1 = NumExplod(440) > 0
IgnoreHitPause = 1
ID = 440

[State -2, RemoveExplod];空中拳
Type = RemoveExplod
Trigger1 = StateNo != 600
Trigger1 = NumExplod(600) > 0
IgnoreHitPause = 1
ID = 600

[State -2, RemoveExplod];空中拳
Type = RemoveExplod
Trigger1 = StateNo != 600
Trigger1 = NumExplod(600) > 0
IgnoreHitPause = 1
ID = 600

[State -2, RemoveExplod];デーモンロードクレイドルＡ
Type = RemoveExplod
Trigger1 = StateNo != [1021,1022]
Trigger1 = NumExplod(6220) > 0
IgnoreHitPause = 1
ID = 6220

[State -2, RemoveExplod];デーモンロードクレイドルＢ
Type = RemoveExplod
Trigger1 = StateNo != [1031,1032]
Trigger1 = NumExplod(6230) > 0
IgnoreHitPause = 1
ID = 6230

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	モード別仕様
;--------------------------------------------------
[State -2, VarSet];霊力MAX
Type = Null;VarSet
Trigger1 = TeamMode = Single
Trigger1 = PalNo = [11,12]
V = 40
Value = 1000

[State -2, PowerSet];パワーMAX
Type = PowerSet
Trigger1 = TeamMode = Single
Trigger1 = PalNo = [11,12]
Value = PowerMax

[State -2, VarSet];萃夢想モード
Type = VarSet
Trigger1 = PalNo = [1,8]
Trigger2 = PalNo = 12
V = 58
Value = 0

[State -2, VarSet];アレンジモード
Type = VarSet
Trigger1 = PalNo = [9,11]
V = 58
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	追撃可否判定
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
Trigger1 = 1
V = 34
Value = 1

[State -2, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
Trigger1 = EnemyNear,StateType = A
Trigger1 = EnemyNear,MoveType = H
Trigger1 = EnemyNear,StateNo != [120,159]
Trigger1 = EnemyNear,CanRecover
V = 34
Value = 0

[State -2, NotHitBy]
Type = NotHitBy
Trigger1 = StateNo = 5050
Trigger1 = CanRecover
Value = SCA
Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	敗北判定
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
Trigger1 = StateNo = 5150
Trigger1 = Lose
V = 51
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ダメージ中継
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
Trigger1 = Var(29) > 300
V = 29
Value = 300

[State -2, LifeAdd]
Type = LifeAdd
Trigger1 = NumHelper(6965) > 0
Trigger1 = Var(29) > 0
Value = -Var(29)

[State -2, VarSet]
Type = VarSet
Trigger1 = Var(29) != 0
V = 29
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ダッシュ後の攻撃の軌道
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
Trigger1 = StateType != A
Trigger2 = StateNo = [110,116]
Trigger3 = MoveType = H
V = 13
Value = 0

[State -2, VarAdd]
Type = VarAdd
Trigger1 = StateNo = 101
Trigger2 = Var(13) > 0
Trigger2 = StateNo = [600,649]
Trigger3 = Var(13) > 0
Trigger3 = (StateNo = [720,749]) && (StateNo%5 = 0)
V = 13
Value = 1
IgnoreHitPause = 1; これを入れると空中蹴コンボがし易くなる？

[State -2, VelSet]
Type = VelSet
TriggerAll = Var(13) = [3,5]
Trigger1 = StateNo = [600,621]
Trigger2 = (StateNo = [720,749]) && (StateNo%5 = 0)
Y = IfElse(Var(13)=3, -9.0, IfElse(Var(13)=4, -8.4, -7.8))

[State -2, VelSet]
Type = VelSet
TriggerAll = Var(13) = [6,8]
Trigger1 = StateNo = [600,621]
Trigger2 = (StateNo = [720,749]) && (StateNo%5 = 0)
Y = IfElse(Var(13)=6, -7.2, IfElse(Var(13)=7, -6.6, -5.2))

[State -2, VelSet]
Type = VelSet
TriggerAll = Var(13) = [9,11]
Trigger1 = StateNo = [600,621]
Trigger2 = (StateNo = [720,749]) && (StateNo%5 = 0)
Y = IfElse(Var(13)=9, -3.8, IfElse(Var(13)=10, -2.4, -1.0))

[State -2, VelSet]
Type = VelSet
TriggerAll = Var(13) = [12,14]
Trigger1 = StateNo = [600,621]
Trigger2 = (StateNo = [720,749]) && (StateNo%5 = 0)
Y = IfElse(Var(13)=12, 0.4, IfElse(Var(13)=13, 1.8, 3.2))

[State -2, VelSet]
Type = VelSet
TriggerAll = Var(13) = [15,17]
Trigger1 = StateNo = [600,621]
Trigger2 = (StateNo = [720,749]) && (StateNo%5 = 0)
Y = IfElse(Var(13)=15, 4.6, IfElse(Var(13)=16, 6.0, 7.4))

[State -2, VelSet]
Type = VelSet
TriggerAll = Var(13) >= 18
Trigger1 = StateNo = [600,621]
Trigger2 = (StateNo = [720,749]) && (StateNo%5 = 0)
;Y = IfElse(Var(13)=18, 8.8, IfElse(Var(13)=19, 10.2, 11.6))
Y = 8.8+1.4*(Var(13)-18)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	相手判別
;--------------------------------------------------
[State -2, VarRandom];AI行動ランダムを流用
Type = VarRandom
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = 1
V = 48
Range = 1,100

[State -2, VarSet];ランダム共通１
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = Var(48) = [1,15]
V = 45
Value = 1

[State -2, VarSet];ランダム共通２
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = Var(48) = [16,30]
V = 45
Value = 2

[State -2, VarSet];ランダム共通３
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = Var(48) = [31,50]
V = 45
Value = 3

[State -2, VarSet];vs霊夢
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = P2Name = "Reimu_Hakurei"
Trigger2 = P2Name = "reimu_hakurei"
Trigger3 = P2Name = "Reimu Hakurei"
Trigger4 = P2Name = "reimu hakurei"
Trigger5 = P2Name = "Hakurei_Reimu"
Trigger6 = P2Name = "hakurei_reimu"
Trigger7 = P2Name = "Hakurei Reimu"
Trigger8 = P2Name = "hakurei reimu"
V = 45
Value = 10

[State -2, VarSet];vs魔理沙
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = P2Name = "Marisa_Kirisame"
Trigger2 = P2Name = "marisa_kirisame"
Trigger3 = P2Name = "Marisa Kirisame"
Trigger4 = P2Name = "marisa kirisame"
Trigger5 = P2Name = "Kirisame_Marisa"
Trigger6 = P2Name = "kirisame_marisa"
Trigger7 = P2Name = "Kirisame Marisa"
Trigger8 = P2Name = "kirisame marisa"
V = 45
Value = 11

[State -2, VarSet];vs咲夜
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = P2Name = "Sakuya_Izayoi"
Trigger2 = P2Name = "sakuya_izayoi"
Trigger3 = P2Name = "Sakuya Izayoi"
Trigger4 = P2Name = "sakuya izayoi"
Trigger5 = P2Name = "Izayoi_Sakuya"
Trigger6 = P2Name = "izayoi_sakuya"
Trigger7 = P2Name = "Izayoi Sakuya"
Trigger8 = P2Name = "izayoi sakuya"
V = 45
Value = 12

[State -2, VarSet];vsパチュリー
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = P2Name = "Patchouli_Knowledge"
Trigger2 = P2Name = "patchouli_knowledge"
Trigger3 = P2Name = "Patchouli Knowledge"
Trigger4 = P2Name = "patchouli knowledge"
Trigger5 = P2Name = "Patchouli"
V = 45
Value = 14

[State -2, VarSet];vs美鈴
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = P2Name = "Hong_Meirin"
Trigger2 = P2Name = "hong_meirin"
Trigger3 = P2Name = "Hong Meirin"
Trigger4 = P2Name = "hong meirin"
V = 45
Value = 20

[State -2, VarSet];vs咲夜ブランドー
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = P2Name = "Izayoi Sakuya Brando"
V = 45
Value = 30

[State -2, VarSet];共通１
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = Var(48) = [51,65]
V = 45
Value = 1

[State -2, VarSet];共通２
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = Var(48) = [66,80]
V = 45
Value = 2

[State -2, VarSet];共通３
Type = VarSet
TriggerAll = Var(45) = 0
TriggerAll = NumEnemy > 0
TriggerAll = TeamMode = Single
TriggerAll = Enemy,TeamMode = Single
TriggerAll = RoundState = 1
Trigger1 = Var(48) = [81,100]
V = 45
Value = 3

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	合戦準備
;--------------------------------------------------
;①彼我ともにシングルモードの場合のみ
;②以下の相手キャラがCPU操作ではストーリーモードへ移行しない
;　　・レミリア		（Nachel）
;　　・霊夢		（Nachel）
;　　・ＭＰ萃香		（Nachel）
;　　・魔理沙		（とま氏）
;　　・パチュリー	（とま氏）
;　　・紫		（ダイヤ氏）
;　　・紫		（シロト氏）
;　　・霊夢		（クロガネ氏）
;　　・紫		（クロガネ氏）
;　　・幽々子		（クロガネ氏）
;　　・妖夢		（クロガネ氏）
;　　・パチュリー	（クロガネ氏）
;　　・萃香		（蒼月氏）
;
[State -2, VarSet]
Type = VarSet
TriggerAll = Var(54) = 0
TriggerAll = NumEnemy > 0
Trigger1  = !(TeamMode = Single)
Trigger2  = !(Enemy,TeamMode = Single)
Trigger3  = EnemyNear,AuthorName="Nachel"
Trigger3  =(EnemyNear,Name="Remilia_Scarlet") || (EnemyNear,Name="Reimu_Hakurei") || (EnemyNear,Name="MP-Suika")
Trigger3  = EnemyNear,Var(50)
Trigger4  = EnemyNear,AuthorName="Toma"
Trigger4  =(EnemyNear,Name="Marisa Kirisame") || (EnemyNear,Name="Patchouli")
Trigger4  = EnemyNear,Var(59)
Trigger5  = EnemyNear,AuthorName="Daiya (Diamond)"
Trigger5  = EnemyNear,Name="Yakumo Yukari"
Trigger5  = EnemyNear,Var(59)
Trigger6  = EnemyNear,AuthorName="Shiroto"
Trigger6  = EnemyNear,Name="Yukari Yakumo"
Trigger6  = EnemyNear,Var(1)
Trigger7  =(EnemyNear,AuthorName="Reimu_Hakurei") || (EnemyNear,AuthorName="Yukari_Yakumo")
Trigger7  = EnemyNear,Name="Kurogane"
Trigger7  = EnemyNear,Var(59)
Trigger8  =(EnemyNear,AuthorName="Yuyuko_Saigyouji") || (EnemyNear,AuthorName="Youmu_Konpaku")
Trigger8  = EnemyNear,Name="Kurogane"
Trigger8  = EnemyNear,Var(59)
Trigger9  = EnemyNear,AuthorName="Patchouli_Knowledge"
Trigger9  = EnemyNear,Name="Kurogane"
Trigger9  = EnemyNear,Var(59)
Trigger10 = EnemyNear,AuthorName="Suika_Ibuki"
Trigger10 = EnemyNear,Name="Aotsuki"
Trigger10 = EnemyNear,Var(59)
V = 54
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ストーリーモード
;--------------------------------------------------
;Var(52)の内容
; 0 = 未宣言
; 1 = バッドレディスクランブル
; 2 = マイハートブレイク
; 3 = ヘルカタストロフィ
; 4 = クイーン・オブ・ミッドナイト

[State -2, LifeSet]
Type = LifeSet
Trigger1 = PalNo = [7,8]
Trigger1 = Var(50) = 1
Trigger1 = Var(51) = 1;敗北済み
Trigger1 = Var(52) < 2;この符までは終わらない
Trigger1 = Var(54) = 0
Trigger1 = Life = [1,299]
Value = 300
IgnoreHitPause = 1

[State -2, AssertSpecial]
Type = AssertSpecial
TriggerAll = Alive
TriggerAll = PalNo = [7,8]
TriggerAll = Var(50) = 1
Trigger1 = Var(52) > 0
Trigger2 = StateNo = [3500,3509]
IgnoreHitPause = 1
Flag = TimerFreeze

[State -2, VarSet];CPU符停止
Type = VarSet
TriggerAll = Var(46) = 1
Trigger1 = Lose
Trigger2 = !Alive
V = 46
Value = 0

[State -2, VarSet];CPU符初期化
Type = VarSet
Trigger1 = Lose
Trigger1 = Var(52) > 0
V = 52
Value = 0

[State -2, ChangeState]
Type = ChangeState
Trigger1 = PalNo = [7,8]
Trigger1 = Var(50) = 1
Trigger1 = Var(51) = 1;敗北済み
Trigger1 = Var(52) < 2;この符までは終わらない
Trigger1 = Var(54) = 0
Trigger1 = Life = [1,300]
Trigger1 = StateNo = [5000,5099]
Value = 3505

[State -2, ChangeState]
Type = ChangeState
Trigger1 = PalNo = [7,8]
Trigger1 = Var(50) = 1
Trigger1 = Var(51) = 1;敗北済み
Trigger1 = Var(52) < 2;この符までは終わらない
Trigger1 = Var(54) = 0
Trigger1 = Life = [1,300]
Trigger1 = StateNo = 5110
Value = 3508

[State -2, VarSet];CPU符発動（イントロがすっ飛ばされた時の保険）
Type = VarSet
Trigger1 = Var(46) = 0
Trigger1 = Var(52) > 0;どれかスペカを発動中
Trigger1 = StateNo = 0
Trigger1 = Ctrl
V = 46
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ゲージオフ
;--------------------------------------------------
[State -2, VarAdd]
Type = Null;VarAdd
TriggerAll = Var(30)%10 = 0
Trigger1 = Var(46) = 1
Trigger1 = Var(52) = 9
V = 30
Value = 1

[State -2, AssertSpecial]
Type = AssertSpecial
Trigger1 = Var(30)%10 = 1
Flag = NoBarDisplay
IgnoreHitPause = 1

[State -2, VarAdd]
Type = VarAdd
TriggerAll = (Var(30)/10)%10 = 0
TriggerAll = NumEnemy > 0
Trigger1 = Enemy,Name = "Reimu_Hakurei"
Trigger1 = Enemy,AuthorName = "Nachel"
Trigger1 = Enemy,Var(30)%10 = 1
;Trigger2 = Var(46) = 1
;Trigger2 = Var(52) = 9
V = 30
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ローカルルール
;--------------------------------------------------
;
;　　各製作者が用意したステコンを追加しましたが、
;　一部変更もしました。
;
;　　　変更、または追加したトリガー
;　　　・『TriggerAll = NumEnemy > 0』
;　　　・『Enemy,』→『EnemyNear,』
;
;--------------------------------------------------
;	⑨氏の赤朱秋葉の「獣を焦がす」
;--------------------------------------------------
[State -2, Local-Rules]
Type = LifeAdd
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,AuthorName = "⑨"
TriggerAll = EnemyNear,Name = "Akiha_Vermilion"
Trigger1   = EnemyNear,Var(47) = 1
Value = -5
Kill = 0

[State -2, Local-Rules]
Type = PowerAdd
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,AuthorName = "⑨"
TriggerAll = EnemyNear,Name = "Akiha_Vermilion"
Trigger1   = EnemyNear,Var(47) = 1
Value = -26

;--------------------------------------------------
;	奏貴氏の幽々子の「霊符・寿命」
;--------------------------------------------------
[State -2, Local-Rules]
Type       = LifeAdd
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,AuthorName = "Souki"
TriggerAll = EnemyNear,Name = "Yuyuko Saigyouji"
Trigger1   = (EnemyNear,Var(3)=1) || (EnemyNear,Var(3)=2)
Trigger1   = GameTime%6 = 0
Value = IfElse(EnemyNear,Var(3) = 1, -2, -3)
Kill = 0

;--------------------------------------------------
;	水影氏の萃香の「鬼縛りの術 & 施餓鬼縛りの術」
;--------------------------------------------------
[State -2, Local-Rules]
Type = VarAdd
TriggerAll = Var(41) = 0; クラッシュ中は除外
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,Name = "Suika Ibuki"
TriggerAll = EnemyNear,AuthorName = "Mikage"
Trigger1 = EnemyNear,FVar(23) > 0
Trigger2 = EnemyNear,FVar(24) > 0
V = 40
Value = -3

[State -2, Local-Rules]
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,Name = "Suika Ibuki"
TriggerAll = EnemyNear,AuthorName = "Mikage"
Trigger1 = EnemyNear,FVar(23) > 0
Trigger2 = EnemyNear,FVar(24) > 0
V = 42
Value = 1

;--------------------------------------------------
;	ドロウィン氏のアルカナキャラの魔アルカナの毒効果
;--------------------------------------------------
[State -2, Local-Rules]
Type = PowerAdd
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,AuthorName = "Drowin arcana"
TriggerAll = EnemyNear,FVar(20) > 0
Trigger1 = Power > 0
Value = -1

[State -2, Local-Rules]
Type = LifeAdd
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,AuthorName = "Drowin arcana"
TriggerAll = EnemyNear,FVar(20) > 0
Trigger1 = GameTime % 7 = 0
Value = -1
Kill = 0

[State -2, Local-Rules]
Type = PalFx
TriggerAll = NumEnemy > 0
TriggerAll = EnemyNear,Authorname = "Drowin arcana"
Trigger1 = EnemyNear,FVar(20) > 0
Add = 100,0,110
Mul = 220,220,220
Time = 5
IgnoreHitPause = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	デバック
;--------------------------------------------------
[State -2, DisplayToClipboard]
Type = DisplayToClipboard
Trigger1 = 1
Text = "AI:%1d, DMG:%6.2f, P2-X:%3.0f, P2B-X:%3.0f, P2-Y:%3.0f"
Params = Var(49), FVar(10)*100, P2Dist X, P2BodyDist X, P2Dist Y
IgnoreHitPause = 1

[State -2, AppendToClipboard]
Type = AppendToClipboard
Trigger1 = 1
Text = "\nPOW:%2d, BOMB:%4d, COUNTER:%1d"
Params = Var(42), Var(44), Var(35)
IgnoreHitPause = 1

[State -2]
type = posset
trigger1 = command = "holddown"
x=0
y=0

[State -2]
type = HitDef
trigger1 = (GameTime%60) = 0
trigger1 = PalNo != 12
attr = S, NA
damage = 0, 0
animtype = Light
guardflag = MA
hitflag = MAF
priority = 3, Hit
pausetime = 8, 8
sparkno = 0
sparkxy = 0, 0
hitsound = s7979, 0
guardsound = s6, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 10
ground.velocity = -4
airguard.velocity = 0,200
air.type = High
air.velocity = 0,200
air.hittime = 12
fall = 1

[State -2]
type = HitDef
trigger1 = command = "holdfwd"
trigger1 = PalNo = 12
attr = S, NA
damage = -2147483648
animtype = Light
guardflag = MA
hitflag = MAF
priority = 3, Hit
pausetime = 8, 8
sparkno = 0
sparkxy = 0, 0
hitsound = s7979, 0
guardsound = s6, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 10
ground.velocity = -4
airguard.velocity = 0,200
air.type = High
air.velocity = 0,200
air.hittime = 12
fall = 1
p2stateno = 6501

[State -2]
type = HitDef
trigger1 = command = "holdfwd"
trigger1 = PalNo = 12
attr = S, NA
damage = 2147483648
animtype = Light
guardflag = MA
hitflag = MAF
priority = 3, Hit
pausetime = 8, 8
sparkno = 0
sparkxy = 0, 0
hitsound = s7979, 0
guardsound = s6, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 10
ground.velocity = -4
airguard.velocity = 0,200
air.type = High
air.velocity = 0,200
air.hittime = 12
fall = 1
p2stateno = 6501

[State -2]
type = HitDef
trigger1 = command = "holdback"
trigger1 = PalNo = 12
attr = S, NA
damage = 0, 0
animtype = Light
guardflag = MA
hitflag = MAF
priority = 3, Hit
pausetime = 8, 8
sparkno = 0
sparkxy = 0, 0
hitsound = s7979, 0
guardsound = s6, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 10
ground.velocity = -4
airguard.velocity = 0,200
air.type = High
air.velocity = 0,200
air.hittime = 12
fall.damage = 9999999999999999999999
fall = 1
p2stateno = 6501

[State -2]
type = AngleDraw
trigger1 = 1

[State -2]
type = AngleAdd
trigger1 = command = "holdback"
value = 30

[State -2]
type = AngleAdd
trigger1 = Random = [0, 400]
trigger1 = NumHelper(1014) != 0
trigger1 = IsHelper
value = 30

[State 400, 1]
type = VelSet
trigger1 = Random = [0, 200]
trigger1 = NumHelper(1014) != 0
trigger1 = IsHelper
x = 150

[State 400, 1]
type = VelSet
trigger1 = Random = [201, 400]
trigger1 = NumHelper(1014) != 0
trigger1 = IsHelper
x = -100

[State 400, 1]
type = VelSet
trigger1 = Random = [401, 600]
trigger1 = NumHelper(1014) != 0
trigger1 = IsHelper
y = -10

[State 400, 1]
type = VelSet
trigger1 = Random = [601, 800]
trigger1 = NumHelper(1014) != 0
trigger1 = IsHelper
y = 10

[State -2, ヘルパーを出す]
type = Helper
trigger1 = NumHelper(6498) = 0
stateno = 6498
id = 6498
name = "WW"
pos = 0,0
postype = P2
keyctrl = 0
ownpal = 1
ignorehitpause = 1
size.xscale = 1
size.yscale = 1


[State -2, ヘルパーを出す]
type = Helper
trigger1 = NumHelper(6499) = 0
stateno = 6499
id = 6499
name = "WW"
pos = 100,0
postype = P2
keyctrl = 0
ownpal = 1
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

[State -2, ヘルパーを出す]
type = Helper
trigger1 = NumHelper(6500) = 0
stateno = 6500
id = 6500
name = "WW"
pos = -100,0
postype = P2
keyctrl = 0
ownpal = 1
ignorehitpause = 1
size.xscale = 1
size.yscale = 1

;-----主な監視対象-----
;
;  Var(16)	グレイズ可否
;  Var(33)	ガードクラッシュ判定
;  Var(35)	カウンターヒット判定
;  Var(40)	霊力残量
;  Var(41)	霊力制御フラグ（0:通常、1:クラッシュ時）
;  Var(42)	霊力回復停止時間
;  Var(43)	ボムストック数
;  Var(44)	ボム回復時間
;  Var(49)	AIフラグ（0:オフ、1:オン）
;
; FVar(10)	ダメージ補正
;
; NumExplod	表示しているExplodの数
;
;----------------------

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 0
value = 7878, 0

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 1
value = 7878, 1

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 2
value = 7878, 2

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 3
value = 7878, 3

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 4
value = 7878, 4

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 5
value = 7878, 5

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 6
value = 7878, 6

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 7
value = 7878, 7

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 8
value = 7878, 8

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 9
value = 7878, 9

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 10
value = 7878, 10

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 11
value = 7878, 11

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 12
value = 7878, 12

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 13
value = 7878, 13

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 14
value = 7878, 14

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 15
value = 7878, 15

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 16
value = 7878, 16

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 17
value = 7878, 17

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 18
value = 7878, 18

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 19
value = 7878, 19

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 20
value = 7878, 20

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 21
value = 7878, 21

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 22
value = 7878, 22

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 23
value = 7878, 23

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 24
value = 7878, 24

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 25
value = 7878, 25

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 26
value = 7878, 26

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 27
value = 7878, 27

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 28
value = 7878, 28

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 29
value = 7878, 29

[State -2, 音を鳴らす]
type = PlaySnd
trigger1 = (GameTime%80) = 0
trigger1 = var(38) = 30
value = 7878, 30

[State -2]
type = nothitby
trigger1 = PalNo = 12
trigger1 = command = "holdback"
value = .NP
time = 180

[State -2]
type = nothitby
trigger1 = PalNo = 12
trigger1 = command = "holddown"
value = .NT
time = 180

[State -2, 3倍]
type = attackmulset
trigger1 = PalNo = 11
value = 3

[State -2, 体力増加]
type = lifeadd
trigger1 = PalNo = 11
trigger1 = GameTime%10 = 1
value = 10

[State -2, 3倍]
type = attackmulset
trigger1 = PalNo = 12
value = 6

[State -2, 3倍]
type = defencemulset
trigger1 = PalNo = 12
value = 0.5

[State -2, 体力増加]
type = lifeadd
trigger1 = PalNo = 12
value = 10

[State -2]
type = PalFX
trigger1 = PalNo = 12
trigger1 = command = "holddown"
add = (random%256),(random%256),(random%256) 
mul = (random%256),(random%256),(random%256) 
sinadd = (random%256),(random%256),(random%256),6 
time = 60
ignorehitpause = 1

[State -2]
type = hitoverride
triggerall = movetype = H
trigger1 = PalNo = 12
trigger1 = command = "holddown"
slot = 1                         ;(1～8)
attr = SCA,AA,AP,AT,NA,NT,NP,SA,SP,ST,HA,HP,HT
time = 30                         ;有効時間、-1で制限なし
forceair = 1
stateno = 3020

[State -2]
type = reversaldef
trigger1 = command = "holdback"
trigger1 = PalNo = 12
reversal.attr = SCA,AA,AP,AT,NA,NT,NP,SA,SP,ST,HA,HP,HT
pausetime = 1, 1
sparkno = 0
sparkxy = 0, 0
p1stateno = 6502
p2stateno = 6501
hitsound = s7979,0

[state -2]
type = NotHitby
triggerall = Life <= 1
trigger1 = PalNo = 12
trigger1 = command = "holdfwd"
value = SCA,AA,AP,AT,NA,NT,NP,SA,SP,ST,HA,HP,HT

[state -2];Iwant
type=ChangeAnim
trigger1=stateno=3100&&movetype=H&&anim=10
value=7651

[State 100];ヘルパー1001を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper1"
id = 1014
pos = 40,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1002を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper2"
id = 1014
pos = 120,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1003を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper3"
id = 1014
pos = 200,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1004を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper4"
id = 1014
pos = 280,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1005を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper5"
id = 1014
pos = 40,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1006を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper6"
id = 1014
pos = 120,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1007を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper7"
id = 1014
pos = 200,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1008を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper8"
id = 1014
pos = 280,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1009を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper9"
id = 1014
pos = 40,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1010を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper10"
id = 1014
pos = 120,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1011を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper11"
id = 1014
pos = 200,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1012を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper12"
id = 1014
pos = 280,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0


[State 100];ヘルパー1013を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper13"
id = 1014
pos = 300,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0

[State 100];ヘルパー1014を作成
type = Helper
triggerall = RoundState = 2
triggerall = NumHelper(1014) < 32
trigger1 = PalNo = 10
trigger2 = PalNo = 12
name = "Helper14"
id = 1014
pos = 290,0
postype = left
stateno = 9999
Helpertype = player
keyctrl = 0
ownpal = 1
size.ground.back = 0
size.ground.front = 0
size.air.back = 0
size.air.front = 0