## =======================================================
##  start.mcfunction
##  ゲーム開始時に実行したい処理セット
## =======================================================
# gamerule
gamerule doDaylightCycle true
gamerule doWeatherCycle true
gamerule doMobSpawning true
gamerule fallDamage true

# プレイヤー数を計算
execute as @a[tag=player] run scoreboard players add $system remain_player 1

# アイテム配布
execute as @e[tag=player] run function diamondrun:system/item

# カウントダウン
schedule function diamondrun:system/countdown/3 40
schedule function diamondrun:system/countdown/2 60
schedule function diamondrun:system/countdown/1 80
schedule function diamondrun:system/countdown/start 100

# ゲームフェーズを変更
schedule function diamondrun:system/set_gamephase/1 100
# onGameの切り替え
schedule function diamondrun:system/set_on_game/1 100