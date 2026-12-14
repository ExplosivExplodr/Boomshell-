#!/bin/bash
set -euo pipefail

read -p "Continue? (Y/N): " confirm
[[ "$confirm" == [yY] || "$confirm" == [yY][eE][sS] ]] || exit 1

mkdir -p build bin

echo "assembling..."
nasm -f elf32 src/boomshell.asm -o build/boomshell.o
ld -m elf_i386 build/boomshell.o -o bin/boomshell

echo "copying to /bin ..."
sudo cp bin/boomshell /bin
echo "done"

