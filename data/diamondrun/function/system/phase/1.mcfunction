## =======================================================
##  phase.mcfunction
##  準備時間（5分）
## =======================================================
# タイマーの処理
execute if score $timer phase1 matches 1.. run scoreboard players remove $timer phase1 1
execute store result bossbar diamondrun:timer value run scoreboard players get $timer phase1

# 終了カウントダウン
execute if score $timer phase1 matches 60 run function diamondrun:system/countdown/3
execute if score $timer phase1 matches 40 run function diamondrun:system/countdown/2
execute if score $timer phase1 matches 20 run function diamondrun:system/countdown/1
execute if score $timer phase1 matches 0 run function diamondrun:system/countdown/start