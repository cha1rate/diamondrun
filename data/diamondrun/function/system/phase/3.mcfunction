## =======================================================
##  phase.mcfunction
##  結果発表（制限時間なし）
## =======================================================
# onGameの切り替え
scoreboard players set $system onGame 0

# gamemodeを一時的にアドベンチャーに変更
gamemode adventure @a

# 獲得スコアの算出と脱落者の算出 / インベントリからダイヤモンドを削除
execute as @a store result score @s points run clear @s diamond 0
function diamondrun:utility/get_min
clear @a diamond
scoreboard objectives setdisplay sidebar points

# ラウンド数の更新
scoreboard players add $system round 1

# ゲームの継続とゲームの終了
schedule function diamondrun:system/restart 100
# execute if score $system remain_player matches 2.. run schedule function diamondrun:system/restart 100
# execute if score $system remain_player matches 1 run schedule function diamondrun:system/announcement/end 100