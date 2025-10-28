## =======================================================
##  get_max.mcfunction
##  最大スコアとそのプレイヤーを特定＋最大値の人数カウント
## =======================================================

# 初期化
scoreboard players set $system max 0
scoreboard players set $system maxCount 0
tag @a remove isMaxPlayer

# 最大値の探索
execute as @a if score @s points > $system max run scoreboard players operation $system max = @s points

# 最大値のタグ付与
execute as @a if score @s points = $system max run tag @s add isMaxPlayer

# カウント初期化（再確認）
scoreboard players set $system maxCount 0

# カウントアップ：isMaxPlayer タグを持つプレイヤーの数を集計
execute as @a[tag=isMaxPlayer] run scoreboard players add $system maxCount 1
execute as @a[tag=isMaxPlayer] run gamemode spectator