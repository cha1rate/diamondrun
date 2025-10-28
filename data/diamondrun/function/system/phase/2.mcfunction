## =======================================================
##  phase.mcfunction
##  採掘時間（30分）
## =======================================================
# タイマーの処理
execute if score $timer phase2 matches 1.. run scoreboard players remove $timer phase2 1
execute store result bossbar diamondrun:timer value run scoreboard players get $timer phase2

# アクションバーに現在のスコアを表示
execute as @a store result score @s points run clear @s diamond 0
execute as @a run title @s actionbar [{"text":"現在のダイヤモンド数: ","color":"gold","bold":true},{"score":{"name":"@s","objective":"points"},"color":"gold","bold":true}]

# 終了カウントダウン
execute if score $timer phase2 matches 60 run function diamondrun:system/countdown/3
execute if score $timer phase2 matches 40 run function diamondrun:system/countdown/2
execute if score $timer phase2 matches 20 run function diamondrun:system/countdown/1
execute if score $timer phase2 matches 0 run function diamondrun:system/countdown/end