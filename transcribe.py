import sys
from faster_whisper import WhisperModel

# Use 'tiny' or 'base' for lowest latency; 'cuda' ensures it uses your GPU
model = WhisperModel("base", device="cuda", compute_type="float16")

# Read raw PCM audio from stdin
def stream_audio():
    segments, _ = model.transcribe(sys.stdin.buffer, beam_size=1, language="en")
    for segment in segments:
        print(f"> {segment.text}", flush=True)

if __name__ == "__main__":
    stream_audio()
