#!/usr/bin/env python3
import torch


def main() -> None:
    print("cuda available:", torch.cuda.is_available())
    if torch.cuda.is_available():
        print("device:", torch.cuda.get_device_name(0))


if __name__ == "__main__":
    main()
