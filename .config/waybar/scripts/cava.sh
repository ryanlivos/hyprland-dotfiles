#!/bin/bash

bars=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)

cava -p ~/.config/cava/config | while read -r line; do
    output=""
    for i in $line; do
        output+="${bars[$i]}"
    done
    echo "$output"
done