#!/bin/bash
# Stream video to YouTube Live from Google Drive link
ffmpeg -re -stream_loop -1 -i "https://drive.google.com/uc?export=download&id=YOUR_FILE_ID" \
  -c:v libx264 -preset veryfast -b:v 2500k -maxrate 2500k -bufsize 5000k \
  -c:a aac -b:a 128k -ar 44100 -ac 2 \
  -f flv "rtmp://a.rtmp.youtube.com/live2/${YOUTUBE_KEY}"
