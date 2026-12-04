#!/bin/bash

print_workspaces() {
    current=$(hyprctl activeworkspace -j | jq -r '.id')
    output=""

    for i in {1..10}; do
        if [ $i -eq $current ]; then
            if [ $i -lt 10 ]; then
                output+="&lt;[0$i]&gt; "
            else
                output+="&lt;[$i]&gt; "
            fi
        else
            if [ $i -lt 10 ]; then
                output+="[0$i] "
            else
                output+="[$i] "
            fi
        fi
    done

    echo "{\"text\":\"$output\", \"class\":\"workspaces\", \"tooltip\":\"\"}"
}

# Print initial state
print_workspaces

# Listen to Hyprland events for instant updates
socat -U - UNIX-CONNECT:/tmp/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock | while read -r line; do
    if [[ $line == workspace\>\>* ]]; then
        print_workspaces
    fi
done
