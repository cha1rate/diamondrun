## =======================================================
##  set_score.mcfunction
## =======================================================
# ゲームフェーズ
scoreboard objectives add gamephase dummy
scoreboard players set $system gamephase 0

scoreboard objectives add onGame dummy
scoreboard players set $system onGame 0

# 残り人数
scoreboard objectives add remain_player dummy
scoreboard players set $system remain_player 0
# ラウンド数
scoreboard objectives add round dummy
scoreboard players set $system round 1

# タイマー
## フェーズ1：準備時間（5分）
scoreboard objectives add phase1 dummy
scoreboard players set $timer phase1 1000
## フェーズ2：準備時間（30分）
scoreboard objectives add phase2 dummy
scoreboard players set $timer phase2 1000

# utility
## get_max.mcfunction
scoreboard objectives add max dummy
scoreboard objectives add maxCount dummy
scoreboard objectives add points dummy
scoreboard players set @a points 0
## get_min.mcfunction
scoreboard objectives add min dummy
scoreboard objectives add minCount dummy