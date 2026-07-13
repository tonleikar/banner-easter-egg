text="SAMUEL-FREDERICK-GORMAN-HAILEY-SAMUEL-FREDERICK-GORMAN-HAILEY"
cols=$(tput cols)
lines=$(tput lines)
text_length=${#text}
tput civis
trap "tput cnorm; exit" SIGINT
freq=0.1

for (( t=0; ; t+=1 )); do
    char="${text:t % text_length:1}"
    angle=$(echo "($t) * $freq" | bc -l)
    sine_value=$(echo "s($angle)" | bc -l)
    x=$(echo "($cols / 2) + ($cols / 3) * $sine_value" | bc -l)
    x=$(printf "%.0f" "$x")
    if (( x < 0 )); then x=0; fi
    if (( x >= cols )); then x=$((cols - 1)); fi

    color_start=0
    color_end=100
    color_range=$((color_end - color_start))
    color=$((color_start + (color_range * t / lines) % color_range))

    echo -ne "\033[38;5;${color}m"$(tput cup $t $x)"$char\033[0m"

    echo ""
    sleep .04
done
