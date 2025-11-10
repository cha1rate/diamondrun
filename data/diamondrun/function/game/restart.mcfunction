## =======================================================
##  restart.mcfunction
##  ラウンドのリスタート時に実行したい処理セット
## =======================================================
# カウントダウン
schedule function diamondrun:system/countdown/3 40
schedule function diamondrun:system/countdown/2 60
schedule function diamondrun:system/countdown/1 80
schedule function diamondrun:system/countdown/start 100

# gamemodeをアドベンチャーからサバイバルに変更
gamemode survival @a[tag=player]
# ゲームフェーズを変更
schedule function diamondrun:system/set_gamephase/2 100
# onGameの切り替え
schedule function diamondrun:system/set_on_game/1 100

# タイマーをリセット
scoreboard players set $timer phase2 1000
# ダイヤのカウントをリセット
scoreboard players set @a points 0
# スコアボードを削除
scoreboard objectives setdisplay sidebar