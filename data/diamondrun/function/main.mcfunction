## =======================================================
##  main.mcfunction
## =======================================================
# フェーズ1の処理
execute if score $system gamephase matches 1 if score $timer phase1 matches 1000 run function diamondrun:system/once_at_the_begining/1
execute if score $system gamephase matches 1 if score $timer phase1 matches 0 run function diamondrun:system/once_at_the_closing/1
execute if score $system gamephase matches 1 run function diamondrun:system/phase/1

# フェーズ2の処理
execute if score $system gamephase matches 2 if score $timer phase2 matches 1000 run function diamondrun:system/once_at_the_begining/2
execute if score $system gamephase matches 2 if score $timer phase2 matches 0 run function diamondrun:system/once_at_the_closing/2
execute if score $system gamephase matches 2 run function diamondrun:system/phase/2

# フェーズ3の処理
execute if score $system gamephase matches 3 if score $system onGame matches 1 run function diamondrun:system/phase/3