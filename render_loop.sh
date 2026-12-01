#!/usr/bin/env bash
cd /data/data/com.termux/files/home/reels/ifugao-short
export NODE_OPTIONS="--require=/data/data/com.termux/files/usr/tmp/opencode/pw-preload.js"
N=2965
CHUNK=50
i=0
while [ $i -lt $N ]; do
  j=$(( i + CHUNK - 1 ))
  if [ $j -ge $N ]; then j=$(( N - 1 )); fi
  echo "=== chunk $i-$j ===" >> work/render_loop.log
  node render.mjs frames "$i-$j" >> work/render_loop.log 2>&1
  rc=$?
  echo "chunk $i-$j rc=$rc" >> work/render_loop.log
  i=$(( j + 1 ))
done
echo "ALL DONE" >> work/render_loop.log
