/*
 * Linker script for STM32F401RE
 * 512 KB Flash at 0x08000000
 * 96 KB SRAM at 0x20000000
 */

MEMORY
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
    SRAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 96K
}

SECTIONS
{
    /* Vctor table must be at the start of FLASH */
    .isr_vector :
    {
        . = ALIGN(4);
        _s_isr_vector = .;
        KEEP(*(.isr_vector))
        . = ALIGN(4);
        _e_isr_vector = .;
    } AT > FLASH

    .text :
    {
        . = ALIGN(4);
        _stext = .;
        *(.text)
        *(.text*)
        . = ALIGN(4);
        _etext = .;
    } AT > FLASH

    .rodata :
    {
        . = ALIGN(4);
        _srodata = .;
        *(.rodata)
        *(.rodata*)
        . = ALIGN(4);
        _erodata = .;
    } AT > FLASH

    _sidata = LOADADDR(.data);
    .data :
    {
        . = ALIGN(4);
        _sdata = .;
        *(.data)
        *(.data*)
        . = ALIGN(4);
        _edata = .;
    } > SRAM AT > FLASH

    .bss :
    {
        . = ALIGN(4);
        _sbss = .;
        *(.bss)
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
    } > SRAM

    /* Stack is at the end of the SRAM */
    _estack = ORIGIN(SRAM) + LENGTH(SRAM);
}
