gamerule do_daylight_cycle false
gamerule do_weather_cycle false
time set midnight
weather rain
function abandoned_mall:phase1_shell
function abandoned_mall:phase2_interior
function abandoned_mall:phase3_shops_cinema
function abandoned_mall:phase4_exterior_parking
function abandoned_mall:phase5_final_details
function abandoned_mall:phase6_abandoned_atmosphere
function abandoned_mall:phase7_hide_seek_spots
tp @a 0 66 0
title @a title {text:"ABANDONED MALL",color:"dark_purple",bold:true}
title @a subtitle {text:"Hide & Seek • 2–8 players",color:"gray"}
data modify storage abandoned_mall:state built set value 1b
