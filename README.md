# arm-cortex-m4-lessons

A hands-on course in bare-metal ARM Cortex-M4 programming using the **STM32 Nucleo-F401RE** development board.

## Target Hardware

| Item | Description |
|------|-------------|
| **Board** | STM32 Nucleo-F401RE |
| **MCU** | STM32F401RE (ARM Cortex-M4, 84 MHz) |
| **Flash** | 512 KB |
| **SRAM** | 96 KB |
| **FPU** | Single-precision floating-point unit |

## Host Environment

- **OS:** Linux (OpenSUSE)
- **Toolchain:** `arm-none-eabi-gcc`, `arm-none-eabi-as`, `arm-none-eabi-ld`, `arm-none-eabi-objcopy`
- **Debugger:** `arm-none-eabi-gdb` + OpenOCD
- **Flasher:** OpenOCD or `st-flash`

## Course Structure

All code is **pure ARM assembly** (ARMv7E-M / Thumb-2). No C runtime, no HAL, no libraries.

| Lesson | Branch | Topic | Status |
|--------|--------|-------|--------|
| 01 | `lesson/01-minimal-boot` | Vector table, reset handler, infinite loop | DONE |
| 02 | `lesson/02-blink-led` | GPIO configuration, LED blink (PA5) | TODO |
| 03 | `lesson/03-systick-delay` | SysTick timer for precise delays | TODO |
| 04 | `lesson/04-button-input` | Read user button (PC13) | TODO |
| 05 | `lesson/05-uart-tx` | USART2 transmit to host | TODO |
| 06 | `lesson/06-uart-rx` | USART2 receive from host | TODO |
| 07 | `lesson/07-interrupts` | NVIC and EXTI interrupts | TODO |
| 08 | `lesson/08-dma-basics` | DMA transfers | TODO |
| 09 | `lesson/09-fpu-intro` | Floating-point unit usage | TODO |
| 10 | `lesson/10-capstone` | Final project | TODO |

## Prerequisites

### Install Toolchain (OpenSUSE)
```bash
sudo zypper install cross-arm-none-eabi-gcc cross-arm-none-eabi-binutils
sudo zypper install openocd
```

If packages are unavailable, download from [ARM Developer](https://developer.arm.com/downloads/-/gnu-rm).

### Verify Installation
```bash
arm-none-eabi-as --version
arm-none-eabi-ld --version
arm-none-eabi-objcopy --version
openocd --version
```

## Repository Layout
```
arm-cortex-m4-lessons/
├── README.md              # This file
├── Makefile               # Top-level build
├── src/                   # Assembly source files
├── include/               # Shared macros and definitions
├── linker/                # Linker scripts
├── docs/                  # Lesson documentation
├── lessons/               # Per-lesson folders (optional extras)
└── .github/               # PR and Issue templates
```

## Workflow

1. Each lesson lives on its own branch: `lesson/NN-short-name`
2. Complete the lesson, then open a PR to `main`
3. PR must pass review checklist before merge
4. Merge method: **Squash and merge**

## How to Follow Along
```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/arm-cortex-m4-lessons.git
cd arm-cortex-m4-lessons

# Start a lesson (example: lesson 01)
git checkout lesson/01-minimal-boot

# Build
make

# Flash (connect Nucleo board via USB first)
make flash
```

## References

- [STM32F401RE Reference Manual (RM0368)](https://www.st.com/resource/en/reference_manual/rm0368.pdf)
- [STM32F401RE Datasheet](https://www.st.com/resource/en/datasheet/stm32f401re.pdf)
- [Cortex-M4 Technical Reference Manual](https://developer.arm.com/documentation/100166/latest/)
- [ARMv7-M Architecture Reference Manual](https://developer.arm.com/documentation/ddi0403/latest/)

## License

TBD
