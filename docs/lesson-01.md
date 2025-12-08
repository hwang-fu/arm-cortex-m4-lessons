# Lesson 01: Minimal Boot

## Learning Goals

1. Understand the ARM Cortex-M4 boot process
2. Write a minimal vector table in assembly
3. Implement a reset handler that loops forever
4. Build and inspect the binary

## Prerequisites

- arm-none-eabi toolchain installed
- OpenOCD installed
- Nucleo-F401RE board (for flashing)

## Hardware

| Item | Connection |
| :-- | :-- |
| Nucleo-F401RE | USB to host PC |

No external wiring required.

## Theory

### Cortex-M4 Boot Sequence

When the STM32F401RE powers on or resets:

1. CPU reads 32-bit value at 0x08000000 -> loads into MSP (stack pointer)
2. CPU reads 32-bit value at 0x08000004 -> jumps to this address (reset vector)

### Vector Table Layout

| Offset | Content |
|--------|---------|
| 0x00 | Initial stack pointer |
| 0x04 | Reset handler address |

The reset vector must have bit 0 set to 1 (Thumb mode indicator).

## Files

- `src/startup.s` — Vector table and reset handler

## Code Walkthrough

### Assembler Configuration
```asm
.syntax unified         @ Use UAL syntax
.cpu cortex-m4          @ Target CPU
.thumb                  @ Generate Thumb-2 code
```

### Vector Table
```asm
.section .isr_vector, "a", %progbits
.word _estack           @ Initial stack pointer (from linker script)
.word reset_handler     @ Reset vector (bit 0 set automatically)
```

### Reset Handler
```asm
.section .text
.type reset_handler, %function
.global reset_handler
reset_handler:
    b .                 @ Infinite loop
```

## Build Commands
```bash
make clean
make
```

## Expected Build Output
```
text    data     bss     dec     hex filename
  12       0       0      12       c build/firmware.elf
```

- 8 bytes: vector table (two 32-bit words)
- 2 bytes: `b .` instruction
- 2 bytes: padding

## Inspect the Binary

Disassemble:
```bash
arm-none-eabi-objdump -d build/firmware.elf
```

View vector table:
```bash
arm-none-eabi-objdump -s -j .isr_vector build/firmware.elf
```

## Flash Commands
```bash
make flash
```

Or:
```bash
make flash-stlink
```

## Debug with GDB

Terminal 1:
```bash
make openocd
```

Terminal 2:
```bash
make debug
```

In GDB:
```gdb
(gdb) info registers
(gdb) x/2xw 0x08000000
(gdb) stepi
```

## Expected Behavior

- Board accepts the program without errors
- CPU loops forever at 0x08000008
- Stack pointer initialized to 0x20018000

## Troubleshooting

| Problem | Solution |
|---------|----------|
| OpenOCD cannot find device | Check USB connection, run `lsusb` |
| Permission denied | `sudo usermod -aG dialout $USER`, then log out/in |
| Flash verification failed | Check linker script addresses |

## Git Commands
```bash
git checkout -b lesson/01-minimal-boot
git add src/startup.s docs/lesson-01.md
git commit -m "feat(lesson-01): add minimal vector table and reset handler"
git push -u origin lesson/01-minimal-boot
gh pr create --base main --head lesson/01-minimal-boot --title "Lesson 01: Minimal Boot"
```

## Quiz

1. What value does the CPU read from address 0x08000000 at boot?
2. Why is the reset vector 0x08000009 instead of 0x08000008?
3. What does the `.type reset_handler, %function` directive do?
4. What is the purpose of `.syntax unified`?

## Answers

1. The initial stack pointer (MSP), which is 0x20018000.
2. Bit 0 is set to indicate Thumb mode. The CPU clears it when jumping.
3. Tells the assembler this is a function, so bit 0 is set in any pointer to it.
4. Enables Unified Assembler Language syntax, which works for both ARM and Thumb.

## Next Lesson

Lesson 02: Blink LED — Configure GPIO and toggle the onboard LED (PA5).
