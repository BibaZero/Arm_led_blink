ENTRY(Reset_Handler)

MEMORY
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 64K
    RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 20K
}

SECTIONS
{
    /* --- VECTOR TABLE --- */
    .isr_vector :
    {
        KEEP(*(.isr_vector))      /* BẮT BUỘC */
    } > FLASH

    /* --- CODE --- */
    .text :
    {
        *(.text*)
        *(.rodata*)
    } > FLASH

    /* --- DATA --- */
    .data : AT(ADDR(.text) + SIZEOF(.text))
    {
        _sdata = .;
        *(.data*)
        _edata = .;
    } > RAM

    /* --- BSS --- */
    .bss :
    {
        _sbss = .;
        *(.bss*)
        *(COMMON)
        _ebss = .;
    } > RAM
}
