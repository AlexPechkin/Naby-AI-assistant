from pathlib import Path
import sys

try:
    raw = Path(sys.argv[1]).read_bytes()
    correct = raw.strip() == b"898"
except OSError:
    correct = False
Path(sys.argv[2]).write_text("1" if correct else "0", encoding="ascii")
