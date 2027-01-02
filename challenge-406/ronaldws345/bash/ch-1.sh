#!/usr/bin/env bash
#

function abbrev_len {
    if [[ ${#1} -gt 2 ]]; then
        local abbrev_word="$1"
        sed -E 's/^(.).+(.)$/'\
"\1$(( ${#abbrev_word} - 2 ))\2/"\
<<< "$abbrev_word"
    else
        echo "$1"
    fi
}

function show_abbrev {
    local a=$(abbrev_len "$1")
    echo "$1: $a"
}

show_abbrev a
show_abbrev dig
show_abbrev internationalization
show_abbrev weekly
show_abbrev perl
show_abbrev challenge

