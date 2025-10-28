## =======================================================
##  start.mcfunction
##  ゲーム開始時のtellrawを表示
## =======================================================
tellraw @a [{"text": "-------------------------------------------------"}]
tellraw @a [{"text": " "}]
tellraw @a [{"text": "        - ダイヤモンド掘り生き残りサバイバル - ","color": "red", "bold": true, "italic": true}]
tellraw @a [{"text": " "}]
tellraw @a [{"text": "       "},{"text": "[ 参加 ]", "bold": true, "color": "yellow", "clickEvent": {"action": "run_command", "value": "/execute if score $system onGame matches 0 as @s run tag @s add player"}, "hoverEvent": {"action":"show_text","value": "参加する"}},{"text": "   "},{"text": "[ 不参加 ]", "bold": true, "color": "yellow", "clickEvent": {"action": "run_command", "value": "/execute if score $system onGame matches 0 as @s run tag @s remove player"}, "hoverEvent": {"action":"show_text","value": "参加を取り消す"}}]
tellraw @a [{"text": " "}]
tellraw @a [{"text": "       クリックでゲームを開始します"}]
tellraw @a [{"text": " "}]
tellraw @a [{"text": "       "},{"text": "[ 開始 ]", "bold": true, "color": "yellow", "clickEvent": {"action": "run_command", "value": "/execute if score $system onGame matches 0 run function diamondrun:game/start"}, "hoverEvent": {"action":"show_text","value": "ゲームスタート"}}]
tellraw @a [{"text": " "}]