#!/usr/bin/env bash

bars=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)

cava -p /dev/stdin <<EOF | while read -r line; do
[general]
bars = 12

[input]
method = pulse
source = auto

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
bar_delimiter = 32
frame_delimiter = 10
EOF

    out=""
    for n in $line; do
        out+="${bars[$n]}"
    done
    echo "$out"
done