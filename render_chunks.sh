#!/usr/bin/env bash
cd /data/data/com.termux/files/home/reels/ifugao-short
export NODE_OPTIONS="--require=/data/data/com.termux/files/usr/tmp/opencode/pw-preload.js"
N=2965
CHUNK=200
i=0
while [ $i -lt $N ]; do
  j=$(( i + CHUNK - 1 ))
  if [ $j -ge $N ]; then j=$(( N - 1 )); fi
  # skip if all frames in chunk already exist
  missing=0
  for ((f=i; f<=j; f++)); do
    if [ ! -s "frames/f$(printf '%04d' $f).jpg" ]; then missing=1; break; fi
  done
  if [ $missing -eq 0 ]; then
    echo "skip $i-$j" >> work/render_chunks.log
    i=$(( j + 1 ))
    continue
  fi
  echo "=== chunk $i-$j ===" >> work/render_chunks.log
  attempt=0
  while [ $attempt -lt 3 ]; do
    node render.mjs frames "$i-$j" >> work/render_chunks.log 2>&1
    rc=$?
    echo "chunk $i-$j attempt $attempt rc=$rc" >> work/render_chunks.log
    if [ $rc -eq 0 ]; then break; fi
    attempt=$((attempt+1))
    sleep 2
  done
  i=$(( j + 1 ))
done
echo "ALL DONE" >> work/render_chunks.log
