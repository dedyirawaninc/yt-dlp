import json
import sys
from pathlib import Path


def main():
    path = Path(sys.argv[1])
    playlist = json.loads(path.read_text(encoding='utf-8'))
    path.write_text(json.dumps(playlist, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
