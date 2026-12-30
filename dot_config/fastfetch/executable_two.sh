#!/bin/sh
# Draws two-left.jsonc and two-right.jsonc as two boxes of equal height.
# If the window is too narrow for both, they go one above the other.
export FFTS_IGNORE_PARENT=1 # look past fastfetch itself for the shell and terminal
size=$(stty size 2>/dev/null </dev/tty)
exec awk -v dir="${0%/*}" -v cols="${size#* }" '
function level(box, n, to,   last, blank) { # add empty rows above the bottom border
    last = blank = box[n]
    gsub(/└|┘/, "│", blank); gsub(/┗|┛/, "┃", blank); gsub(/─|━/, " ", blank)
    while (n < to) box[n++] = blank
    box[n] = last
}
BEGIN {
    left  = "fastfetch --pipe false -c \"" dir "/two-left.jsonc\""
    right = "fastfetch --pipe false -c \"" dir "/two-right.jsonc\""
    a = b = 1
    while (a || b) { # reading in turns lets both run at the same time
        if (a && (a = (left  | getline line) > 0)) L[++l] = line
        if (b && (b = (right | getline line) > 0)) R[++r] = line
    }
    if (cols > 0 && cols < 147) {
        for (i = 1; i <= l; i++) print L[i]
        for (i = 1; i <= r; i++) print R[i]
        exit
    }
    n = l > r ? l : r
    level(L, l, n); level(R, r, n)
    for (i = 1; i <= n; i++) print L[i] " " R[i]
}'
