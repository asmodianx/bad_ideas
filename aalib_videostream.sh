#!/bin/bash
# 1. Start the video and pipe ASCII to a named pipe
# 2. Start the transcriber and pipe text to the same pipe
# 3. Use 'socat' to send that pipe to the multicast address

# Create a temporary pipe
mkfifo /tmp/stream_pipe

# Launch Video (MPlayer to Pipe)
# We use -quiet to keep mplayer's own logs out of the stream
CACA_DRIVER=ncurses mplayer tv:// -tv driver=v4l2:device=/dev/video0 \
    -vo caca -nosound -quiet > /tmp/stream_pipe &

# Launch Transcriber (Appends to same Pipe)
python3 transcribe.py >> /tmp/stream_pipe &

# Broadcast the Pipe via Multicast UDP on Port 5000
cat /tmp/stream_pipe | socat - UDP4-DATAGRAM:239.0.0.1:5000,broadcast
