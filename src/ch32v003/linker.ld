ENTRY(InterruptVector)

MEMORY
{
  FLASH (rx)  : ORIGIN = 0x00000000, LENGTH = 16K
  RAM   (xrw) : ORIGIN = 0x20000000, LENGTH = 2K
}

SECTIONS
{
  .init :
  {
    . = ALIGN(4);
    PROVIDE(_init_start = .);

    /* KEEP(*(SORT_NONE(.init))) */
    *(.init)
    *(.init.*)

    . = ALIGN(4);
    PROVIDE(_init_end = .);
  } >FLASH AT>FLASH

  .text :
  {
    . = ALIGN(4);
    PROVIDE(_text_start = .);

    *(.text .text.*)

    . = ALIGN(4);
    PROVIDE(_text_end = .);
  } >FLASH AT>FLASH

  .data_ram :
  {
    . = ALIGN(4);
    PROVIDE(_data_start_ram = .);
  } >RAM AT>FLASH

  .data_flash :
  {
    . = ALIGN(4);
    PROVIDE(_data_start_flash = .);
  } >FLASH AT>FLASH

  .data :
  {
    . = ALIGN(4);
    PROVIDE(_data_start = .);

    *(.data .data.*)

    . = ALIGN(8);
    PROVIDE(_global_pointer$ = . + 0x800);

    *(.sdata .sdata.*)

    PROVIDE(_data_end = .);
  } >RAM AT>FLASH

  .bss :
  {
    . = ALIGN(4);
    PROVIDE(_bss_start = .);

    *(.bss*)
    *(.sbss*)

    . = ALIGN(4);
    PROVIDE(_bss_end = .);
  } >RAM AT>FLASH

  PROVIDE(_stack_top = ORIGIN(RAM) + LENGTH(RAM));
}
