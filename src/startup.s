/*
 * startup.s - Minimal boot for STM32F401RE (Cortex-M4)
 */
    .syntax unified
    .cpu cortex-m4
    .thumb                                      @ Generate Thumb-2 code

/*
 * Vector Table
 * Must be placed at 0x08000000 (start of Flash)
 * Cortex-M4 reads first two words on reset:
 *      [0x00] Initial stack pointer (MSP)
 *      [0x04] Reset handler address
 */
    .section .isr_vector, "a", %progbits
    .type vector_table, %object                 @ optional
vector_table:
    .word _estack                               @ 0x00: initial stack pointer MSP
    .word reset_handler                         @ 0x04: reset vector
    .size vector_table, . - vector_table        @ optional

/*
 * Reset Handler
 * Entry point after power-on or reset
 * For now, just loop forever
 */
    .section .text
    .type reset_handler, %function              @ important
    .global reset_handler
reset_handler:
    b .
    .size reset_handler, . - reset_handler      @ optional
    .end
