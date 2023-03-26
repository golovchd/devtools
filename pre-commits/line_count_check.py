#!/usr/bin/env python3

import argparse
from pathlib import Path
from typing import Optional, Sequence


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("filenames", nargs="*", type=Path)
    parser.add_argument(
        "--max-lines",
        default=30,
        type=int,
        action="store",
        help="Maximum allowed number of lines",
    )
    args = parser.parse_args(argv)

    for file_name in args.filenames:
        file_content = file_name.open().readlines()
        number_of_lines = len(file_content)
        if number_of_lines > args.max_lines:
            print(f"{file_name} ({number_of_lines} lines) exceeds {args.max_lines} lines.")

    return 0


if __name__ == "__main__":
    exit(main())
