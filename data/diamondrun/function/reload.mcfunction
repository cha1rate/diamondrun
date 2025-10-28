## =======================================================
##  reload.mcfunction
## =======================================================
say 更新しました

# gamerule
time set day
weather clear
difficulty easy
gamemode survival @a
gamerule doDaylightCycle false
gamerule doWeatherCycle false
gamerule doMobSpawning true
gamerule fallDamage true

# scoreboard
function diamondrun:system/set_score

# tag：デバッグ用
tag @a remove isMinPlayer
tag @a remove player
tag @a remove loser