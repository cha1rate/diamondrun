## =======================================================
##  once_at_the_begining.mcfunction
##  採掘時間（30分）
## =======================================================
# タイマーの処理
execute if score $timer phase1 matches 1.. run scoreboard players remove $timer phase2 1
execute store result bossbar diamondrun:timer value run scoreboard players get $timer phase2

# ボスバー
bossbar add diamondrun:timer "残り時間"
bossbar set diamondrun:timer name {"text": "残り時間（30分）"}
bossbar set diamondrun:timer players @a
bossbar set diamondrun:timer max 36000
bossbar set diamondrun:timer color red
bossbar set diamondrun:timer visible true