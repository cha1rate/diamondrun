## =======================================================
##  once_at_the_closing.mcfunction
##  準備時間（5分）
## =======================================================
# ボスバーを非表示
bossbar set diamondrun:timer visible false
# 準備時間に獲得したダイヤモンドはリセット
clear @a diamond
# フェーズ変更
scoreboard players set $system gamephase 2