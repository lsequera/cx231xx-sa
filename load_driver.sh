#!/bin/bash

# Script to unload the system driver and load the locally compiled one
# Make sure to run this with sudo: sudo ./load_driver.sh

echo "--- Unloading existing cx231xx modules ---"
sudo modprobe -r cx231xx-alsa cx231xx-dvb cx231xx 2>/dev/null

echo "--- Loading locally compiled modules ---"
if [[ -f "./cx231xx.ko" ]]; then
    sudo insmod ./cx231xx.ko
    if [[ $? -eq 0 ]]; then
        echo "Successfully loaded cx231xx.ko"
    else
        echo "Error loading cx231xx.ko"
        exit 1
    fi
else
    echo "cx231xx.ko not found. Did you run 'make'?"
    exit 1
fi

if [[ -f "./cx231xx-alsa.ko" ]]; then
    sudo insmod ./cx231xx-alsa.ko
    if [[ $? -eq 0 ]]; then
        echo "Successfully loaded cx231xx-alsa.ko"
    else
        echo "Error loading cx231xx-alsa.ko"
    fi
fi

echo "--- Module status ---"
lsmod | grep cx231xx

echo "--- Last dmesg logs ---"
dmesg | tail -n 20
