#!/bin/bash

function color_box_green()
{
    local s="$*"
    tput setaf 13
    echo " -${s//?/-}
| $(tput setaf 2)$s$(tput setaf 13) |
 -${s//?/-}-"
    tput sgr 0
}

function color_box_red()
{
    local s="$*"
    tput setaf 3
    echo " -${s//?/-}-
| $(tput setaf 1)$s$(tput setaf 3) |
 -${s//?/-}-"
    tput sgr 0
}

color_box_green "rm exe"
sleep 1
rm exe 
echo "done"
color_box_green "rm *.o & make fclean"
sleep 1
rm *.o 
make fclean
echo "done"
color_box_red "rm libasm.so"
sleep 1
rm libasm.so
echo "done"
