#!/bin/bash
set -e
cd ~/workspace/farm-runs/run-2026-11-25-3/steps/step9-builds/rebuild-dec18
FONT=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf
# Full 8.04s clips (runner law) + 2s listing close-up + original soft pad bed under everything (no silent gaps)
ffmpeg -v error -y -loop 1 -t 2 -i ../../step4-photo/00.jpg -f lavfi -t 2 -i anullsrc=r=48000:cl=stereo -filter_complex "[0:v]split[a][b];[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=40:2[bg];[b]scale=1080:1080[fg];[bg][fg]overlay=(W-w)/2:(H-h)/2,fps=24,format=yuv420p[v]" -map "[v]" -map 1:a -c:v libx264 -profile:v high -c:a aac -ar 48000 -ac 2 -shortest closeup.mp4
ffmpeg -v error -y -i C01.mp4 -i C02.mp4 -i C03.mp4 -i C04.mp4 -i closeup.mp4 -i bed.wav -filter_complex "[0:v]scale=1080:1920,fps=24,format=yuv420p[v0];[1:v]scale=1080:1920,fps=24,format=yuv420p[v1];[2:v]scale=1080:1920,fps=24,format=yuv420p[v2];[3:v]scale=1080:1920,fps=24,format=yuv420p[v3];[4:v]scale=1080:1920,fps=24,format=yuv420p[v4];[v0][0:a][v1][1:a][v2][2:a][v3][3:a][v4][4:a]concat=n=5:v=1:a=1[v][a];[5:a]aresample=48000,pan=stereo|c0=c0|c1=c0,atrim=0:34.2,volume=3.0[bed];[a][bed]amix=inputs=2:duration=first:dropout_transition=0:normalize=0[am];[v]drawtext=fontfile=$FONT:text='Girls over forty,':fontsize=64:fontcolor=white:borderw=3:bordercolor=black:x=(w-text_w)/2:y=140:enable='between(t,0,3)',drawtext=fontfile=$FONT:text='your shower shelf is doing too much':fontsize=56:fontcolor=white:borderw=3:bordercolor=black:x=(w-text_w)/2:y=225:enable='between(t,0,3)',drawtext=fontfile=$FONT:text='linked below':fontsize=48:fontcolor=white:borderw=3:bordercolor=black:x=(w-text_w)/2:y=h-220:enable='between(t,0,32.17)',scale=in_range=full:out_range=tv,format=yuv420p[vo]" -map "[vo]" -map "[am]" -c:v libx264 -profile:v high -pix_fmt yuv420p -r 24 -c:a aac -movflags +faststart FINAL.mp4
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height,pix_fmt -of default=nw=1 FINAL.mp4
ffmpeg -i FINAL.mp4 -af silencedetect=noise=-35dB:d=0.35 -f null - 2>&1 | grep -E "silence_(start|end)" || echo "no silences >0.35s at -35dB"
sha256sum FINAL.mp4
cp FINAL.mp4 ../FINAL.mp4
