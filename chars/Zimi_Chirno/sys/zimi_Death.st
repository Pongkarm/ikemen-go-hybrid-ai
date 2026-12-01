
;---------------------------------------------------------------------------
; Taunt
; CNS difficulty: easy
[Statedef 195]
type = S
ctrl = 0
anim = 190
velset = 0,0
movetype = I
physics = S
sprpriority = 2

[state ]
type=varset
trigger1=1
sysfvar(3)=1


[State 1001, Effect]
type = Explod
trigger1 = time=1
anim = 6002
scale = 1,1
postype = left
pos = 0,0
bindtime=-1
sprpriority = 7
supermove = 1
removeongethit = 1
removetime=100

;直死
;保存した相手のアドレスを使い相手のaliveに0を書き込みます
[state ,相手一人目に対して]
type = displaytoclipboard
trigger1 = !time
trigger1 = const(data.sparkno) > 262144
text = "%.*d%n%d"
params = 0, 0, const(data.sparkno)+3620
ignorehitpause = 1

[state ,相手二人目に対して]
type = displaytoclipboard
trigger1 = !time
trigger1 = const(data.guard.sparkno) > 262144
text = "%.*d%n%d"
params = 0, 0, const(data.guard.sparkno)+3620
ignorehitpause = 1


;【オプション】プレイヤー消去
;直死のタイミングに合わせてP消去を撃ち込みます
;エラー防止のために消した後は戻しましょう
;現在は消去したプレイヤーを元に戻し切れないようなのであまり推奨しません
;親捏造でNOKO解除でもすればいいのでしょうか．．．？


[state ,相手一人目に対して]
type = displaytoclipboard

trigger1 = 0;ここを0にするとP消去しなくなります

trigger1 = const(data.sparkno) > 262144
text = "%.*d%n%d"
params = ifelse(time=2,0,1), 0, const(data.sparkno)+344
ignorehitpause = 1

[state ,相手二人目に対して]
type = displaytoclipboard

trigger1 = 0;ここを0にするとP消去しなくなります

trigger1 = const(data.guard.sparkno) > 262144
text = "%.*d%n%d"
params = ifelse(time=2,0,1), 0, const(data.guard.sparkno)+344
ignorehitpause = 1


[State 195, 1]
type = CtrlSet
trigger1 = Time = 40
value = 1

[State 195, 2]
type = ChangeState
trigger1 = AnimTime = 0
value = 195
ctrl = 1






;=============================
;	被弾ヘルパーの処理
;=============================
[statedef 233233233]
anim = 1000200;←全画面の食らい判定animにしてください
[state ]
type = hitby
trigger1 = 1
value = SCA,NA
ignorehitpause = 1

[state ]
type=destroyself
trigger1=anim!=1000200
ignorehitpause=1

[state 被弾ヘルパー消去]
type = destroyself
trigger1 = root,const(data.airjuggle) > 262144
ignorehitpause = 1



;=============================
;	本体のアドレス取得処理
;=============================
[statedef 140140140]
anim = 1000100;←全画面の攻撃判定animにしてください
movetype = A

[state ]
type = hitdef
trigger1 = const(data.airjuggle) < 262144
trigger1 = !hitpausetime
attr = ,NA
pausetime = 2147483647, 0
affectteam = F
sparkxy = 1000,1000
ignorehitpause = 1

[state ,アドレス取得用親捏造]
type = changestate
trigger1 = hitpausetime
trigger1 = const(data.airjuggle) < 262144
value = 142142142
ignorehitpause = 1
persistent=256

[State ,凍結解除]
type = DisplayToClipBoard
trigger1 = const(data.airjuggle) > 262144
text = "%.*d%n%d"
params = 0, 0, const(data.airjuggle) + 3608
ignorehitpause = 1


;親捏造でアドレスを終了し終わったので通常の動作に戻ります

[state ,親捏造処理終了]
type = changestate
trigger1 = const(data.airjuggle) > 262144
value = ifelse(roundstate=1,5900,0)

