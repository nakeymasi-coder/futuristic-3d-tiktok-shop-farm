#!/bin/bash
set -e
cd ~/workspace/farm-runs/run-2026-11-25-3/steps/step9-builds/rebuild-dec18
FONT=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf
# Trim each clip to speech window (+breath), normalize 1080x1920/24fps/yuv420p/AAC
ffmpeg -v error -y -ss 0    -to 6.95 -i C01.mp4 -vf "scale=1080:1920,fps=24,format=yuv420p" -c:v libx264 -profile:v high -c:a aac -ar 48000 -ac 2 t1.mp4
ffmpeg -v error -y -ss 0    -to 5.35 -i C02.mp4 -vf "scale=1080:1920,fps=24,format=yuv420p" -c:v libx264 -profile:v high -c:a aac -ar 48000 -ac 2 t2.mp4
ffmpeg -v error -y -ss 1.85 -to 7.20 -i C03.mp4 -vf "scale=1080:1920,fps=24,format=yuv420p" -c:v libx264 -profile:v high -c:a aac -ar 48000 -ac 2 t3.mp4
ffmpeg -v error -y -ss 0.30 -to 7.65 -i C04.mp4 -vf "scale=1080:1920,fps=24,format=yuv420p" -c:v libx264 -profile:v high -c:a aac -ar 48000 -ac 2 t4.mp4
# 2s real listing-photo close-up, blurred fill, silent AAC
ffmpeg -v error -y -loop 1 -t 2 -i ../../step4-photo/00.jpg -f lavfi -t 2 -i anullsrc=r=48000:cl=stereo -filter_complex "[0:v]split[a][b];[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=40:2[bg];[b]scale=1080:1080[fg];[bg][fg]overlay=(W-w)/2:(H-h)/2,fps=24,format=yuv420p[v]" -map "[v]" -map 1:a -c:v libx264 -profile:v high -c:a aac -shortest t5.mp4
# Concat filter re-encode + hook text 0-3s + linked below through clips
TOTAL_CLIPS=25.4
ffmpeg -v error -y -i t1.mp4 -i t2.mp4 -i t3.mp4 -i t4.mp4 -i t5.mp4 -filter_complex "[0:v][0:a][1:v][1:a][2:v][2:a][3:v][3:a][4:v][4:a]concat=n=5:v=1:a=1[v][a];[v]drawtext=fontfile=$FONT:text='Girls over forty,':fontsize=64:fontcolor=white:borderw=3:bordercolor=black:x=(w-text_w)/2:y=140:enable='between(t,0,3)',drawtext=fontfile=$FONT:text='your shower shelf is doing too much':fontsize=56:fontcolor=white:borderw=3:bordercolor=black:x=(w-text_w)/2:y=225:enable='between(t,0,3)',drawtext=fontfile=$FONT:text='linked below':fontsize=48:fontcolor=white:borderw=3:bordercolor=black:x=(w-text_w)/2:y=h-220:enable='between(t,0,$TOTAL_CLIPS)'[vo]" -map "[vo]" -map "[a]" -c:v libx264 -profile:v high -pix_fmt yuv420p -r 24 -c:a aac -movflags +faststart FINAL.mp4
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height,pix_fmt -of default=nw=1 FINAL.mp4
ffmpeg -i FINAL.mp4 -af silencedetect=noise=-35dB:d=0.35 -f null - 2>&1 | grep -E "silence_(start|end)" || echo "no silences >0.35s"
sha256sum C01.mp4 C02.mp4 C03.mp4 C04.mp4 FINAL.mp4
