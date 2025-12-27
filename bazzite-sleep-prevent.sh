#!/bin/bash

pgrmtest=("firefox" "vacuumtube")

while true; do
        result=""
        for n in "${pgrmtest[@]}"; do
                echo "checking for $n"
                result=$(pidof $n)
                if [ ! -z "$result" ]; then
                        echo "$n found, pid(s) below"
                        echo $result

                        audiotest=$(pactl list | grep 'State: RUNNING')
                        if [ -z "$audiotest" ]; then
                                echo "no audio is playing"
                                sleep 1m
                        elif [ ! -z "$audiotest" ]; then
                                echo "audio is playing"
                                ydotool key 0x1dd:1 0x1dd:0
                                sleep 1m
                        fi
                fi
        done
        sleep 10m
done
