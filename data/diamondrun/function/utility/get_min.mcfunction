## =======================================================
##  get_min.mcfunction
##  最小スコアとそのプレイヤーを特定＋最小値の人数カウント
## =======================================================

# 初期化
scoreboard players set $system min 9999
scoreboard players set $system minCount 0
tag @a remove isMinPlayer

# 最小値の探索
execute as @a if score @s points <= $system min run scoreboard players operation $system min = @s points

# 最小値のタグ付与
execute as @a if score @s points = $system min run tag @s add isMinPlayer

# カウント初期化（再確認）
scoreboard players set $system minCount 0

# カウントアップ：isMinPlayer タグを持つプレイヤーの数を集計
execute as @a[tag=isMinPlayer] run scoreboard players add $system minCount 1
tellraw @a [{"text": "[!]","color": "green","bold": true},{"text": "今回の脱落者は","color": "green","bold": true},{"selector":"@a[tag=player, tag=isMinPlayer]"},{"text": "です","color": "green","bold": true}]

execute as @a[tag=player, tag=isMinPlayer] run scoreboard players remove $system remain_player 1
execute as @a[tag=player, tag=isMinPlayer] run tag @s add loser
execute as @a[tag=player, tag=isMinPlayer] run tag @s remove player

# execute as @a[tag=loser] run gamemode spectator

scoreboard players set $system minCount 0