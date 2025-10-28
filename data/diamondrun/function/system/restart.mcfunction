## =======================================================
##  restart.mcfunction
##  ラウンドのリスタート時のtellrawを表示
## =======================================================
tellraw @a [{"text": "-------------------------------------------------"}]
tellraw @a [{"text": " "}]
tellraw @a [{"text": "        - ダイヤモンド掘り生き残りサバイバル ","color": "red", "bold": true, "italic": true},{"score": {"name": "$system","objective": "round"},"color": "red", "bold": true, "italic": true},{"text": "回戦 - ","color": "red", "bold": true, "italic": true}]
tellraw @a [{"text": " "}]
tellraw @a [{"text": "       クリックで次のラウンドを開始します"}]
tellraw @a [{"text": " "}]
tellraw @a [{"text": "       "},{"text": "[ 開始 ]", "bold": true, "color": "yellow", "clickEvent": {"action": "run_command", "value": "/execute if score $system onGame matches 0 run function diamondrun:game/restart"}, "hoverEvent": {"action":"show_text","value": "次のラウンドを始める"}}]
tellraw @a [{"text": " "}]