.syntax unified
.cpu cortex-m3
.thumb

.global Reset_Handler
.global _estack

/* Stack top (RAM 20KB: 0x2000 0000 → 0x2000 5000) */
_estack = 0x20005000

/* ==== VECTOR TABLE ==== */
.section .isr_vector,"a",%progbits
.word _estack
.word Reset_Handler   /* entry point */

/* ==== RESET HANDLER ==== */
.section .text
.thumb_func
Reset_Handler:

    bl main

1:  b 1b         /* loop forever if main returns */

