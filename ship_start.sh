#!/usr/bin/env bash
set -e
REPO="orinvispirei/govividclipper"
LIB="fading-niche.a"
URL="https://github.com/${REPO}/releases/download/crimson-delta-eager-garden/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ main.cpp "$LIB" -std=c++17 -O2 -pthread -o app && ./app
