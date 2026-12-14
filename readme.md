##      BOOMSHELL!      ##


This is a shell for linux.
written in linux x86 assembly (IA-32) 
its so small that you can fit it inside your cpu cache. 
To assemble it, make the installing script executable and execute: 
```Bash
chmod +x install.sh
# execute
./install.sh
```
its a really small script, so you can also just run the assembler and linker commands separately
```Bash
nasm -f elf32 src/boomshell.asm -o build/boomshell.o # Assemble
ld -m elf_i386 build/boomshell.o -o bin/boomshell    # Link
```

### Project layout
```
src/boomshell.asm   # shell source
build/              # object files (generated)
bin/                # linked binary (generated)
install.sh          # build + install script
```
