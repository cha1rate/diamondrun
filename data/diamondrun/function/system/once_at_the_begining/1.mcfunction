## =======================================================
##  once_at_the_begining.mcfunction
##  準備時間（5分）
## =======================================================
# タイマーの処理
execute if score $timer phase1 matches 1.. run scoreboard players remove $timer phase1 1
execute store result bossbar diamondrun:timer value run scoreboard players get $timer phase1

# ボスバー
bossbar add diamondrun:timer "残り時間"
bossbar set diamondrun:timer name {"text": "残り時間（5分）"}
bossbar set diamondrun:timer players @a
bossbar set diamondrun:timer max 6000
bossbar set diamondrun:timer color red
bossbar set diamondrun:timer visible true