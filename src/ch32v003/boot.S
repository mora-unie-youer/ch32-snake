.align 2

.section .init, "ax", @progbits
.globl InterruptVector
InterruptVector:
  j _start                        /* 0:  Entrypoint */
  .word 0                         /* 1:  <reserved> */
  .word NMI_Handler               /* 2:  NMI        */
  .word HardFault_Handler         /* 3:  HardFault  */
  .word 0                         /* 4:  <reserved> */
  .word 0                         /* 5:  <reserved> */
  .word 0                         /* 6:  <reserved> */
  .word 0                         /* 7:  <reserved> */
  .word 0                         /* 8:  <reserved> */
  .word 0                         /* 9:  <reserved> */
  .word 0                         /* 10: <reserved> */
  .word 0                         /* 11: <reserved> */
  .word SysTick_Handler           /* 12: SysTick    */
  .word 0                         /* 13: <reserved> */
  .word SW_Handler                /* 14: SW         */
  .word 0                         /* 15: <reserved> */
  .word WWDG_IRQHandler           /* 16: WWDG       */
  .word PVD_IRQHandler            /* 17: PVD        */
  .word FLASH_IRQHandler          /* 18: FLASH      */
  .word RCC_IRQHandler            /* 19: RCC        */
  .word EXTI7_0_IRQHandler        /* 20: EXTI7_0    */
  .word AWU_IRQHandler            /* 21: AWU        */
  .word DMA1_Channel1_IRQHandler  /* 22: DMA1_CH1   */
  .word DMA1_Channel2_IRQHandler  /* 23: DMA1_CH2   */
  .word DMA1_Channel3_IRQHandler  /* 24: DMA1_CH3   */
  .word DMA1_Channel4_IRQHandler  /* 25: DMA1_CH4   */
  .word DMA1_Channel5_IRQHandler  /* 26: DMA1_CH5   */
  .word DMA1_Channel6_IRQHandler  /* 27: DMA1_CH6   */
  .word DMA1_Channel7_IRQHandler  /* 28: DMA1_CH7   */
  .word ADC1_IRQHandler           /* 29: ADC1       */
  .word I2C1_EV_IRQHandler        /* 30: I2C1_EV    */
  .word I2C1_ER_IRQHandler        /* 31: I2C1_ER    */
  .word USART1_IRQHandler         /* 32: USART1     */
  .word SPI1_IRQHandler           /* 33: SPI1       */
  .word TIM1_BRK_IRQHandler       /* 34: TIM1BRK    */
  .word TIM1_UP_IRQHandler        /* 35: TIM1UP     */
  .word TIM1_TRG_COM_IRQHandler   /* 36: TIM1TRG    */
  .word TIM1_CC_IRQHandler        /* 37: TIM1CC     */
  .word TIM2_IRQHandler           /* 38: TIM2       */

.weak NMI_Handler
.weak HardFault_Handler
.weak SysTick_Handler
.weak SW_Handler
.weak WWDG_IRQHandler
.weak PVD_IRQHandler
.weak FLASH_IRQHandler
.weak RCC_IRQHandler
.weak EXTI7_0_IRQHandler
.weak AWU_IRQHandler
.weak DMA1_Channel1_IRQHandler
.weak DMA1_Channel2_IRQHandler
.weak DMA1_Channel3_IRQHandler
.weak DMA1_Channel4_IRQHandler
.weak DMA1_Channel5_IRQHandler
.weak DMA1_Channel6_IRQHandler
.weak DMA1_Channel7_IRQHandler
.weak ADC1_IRQHandler
.weak I2C1_EV_IRQHandler
.weak I2C1_ER_IRQHandler
.weak USART1_IRQHandler
.weak SPI1_IRQHandler
.weak TIM1_BRK_IRQHandler
.weak TIM1_UP_IRQHandler
.weak TIM1_TRG_COM_IRQHandler
.weak TIM1_CC_IRQHandler
.weak TIM2_IRQHandler

.section .init.NMI_Handler, "ax", @progbits
NMI_Handler:              j .
.section .init.HardFault_Handler, "ax", @progbits
HardFault_Handler:        j .
.section .init.SysTick_Handler, "ax", @progbits
SysTick_Handler:          j .
.section .init.SW_Handler, "ax", @progbits
SW_Handler:               j .
.section .init.WWDG_IRQHandler, "ax", @progbits
WWDG_IRQHandler:          j .
.section .init.PVD_IRQHandler, "ax", @progbits
PVD_IRQHandler:           j .
.section .init.FLASH_IRQHandler, "ax", @progbits
FLASH_IRQHandler:         j .
.section .init.RCC_IRQHandler, "ax", @progbits
RCC_IRQHandler:           j .
.section .init.EXTI7_0_IRQHandler, "ax", @progbits
EXTI7_0_IRQHandler:       j .
.section .init.AWU_IRQHandler, "ax", @progbits
AWU_IRQHandler:           j .
.section .init.DMA1_Channel1_IRQHandler, "ax", @progbits
DMA1_Channel1_IRQHandler: j .
.section .init.DMA1_Channel2_IRQHandler, "ax", @progbits
DMA1_Channel2_IRQHandler: j .
.section .init.DMA1_Channel3_IRQHandler, "ax", @progbits
DMA1_Channel3_IRQHandler: j .
.section .init.DMA1_Channel4_IRQHandler, "ax", @progbits
DMA1_Channel4_IRQHandler: j .
.section .init.DMA1_Channel5_IRQHandler, "ax", @progbits
DMA1_Channel5_IRQHandler: j .
.section .init.DMA1_Channel6_IRQHandler, "ax", @progbits
DMA1_Channel6_IRQHandler: j .
.section .init.DMA1_Channel7_IRQHandler, "ax", @progbits
DMA1_Channel7_IRQHandler: j .
.section .init.ADC1_IRQHandler, "ax", @progbits
ADC1_IRQHandler:          j .
.section .init.I2C1_EV_IRQHandler, "ax", @progbits
I2C1_EV_IRQHandler:       j .
.section .init.I2C1_ER_IRQHandler, "ax", @progbits
I2C1_ER_IRQHandler:       j .
.section .init.USART1_IRQHandler, "ax", @progbits
USART1_IRQHandler:        j .
.section .init.SPI1_IRQHandler, "ax", @progbits
SPI1_IRQHandler:          j .
.section .init.TIM1_BRK_IRQHandler, "ax", @progbits
TIM1_BRK_IRQHandler:      j .
.section .init.TIM1_UP_IRQHandler, "ax", @progbits
TIM1_UP_IRQHandler:       j .
.section .init.TIM1_TRG_COM_IRQHandler, "ax", @progbits
TIM1_TRG_COM_IRQHandler:  j .
.section .init.TIM1_CC_IRQHandler, "ax", @progbits
TIM1_CC_IRQHandler:       j .
.section .init.TIM2_IRQHandler, "ax", @progbits
TIM2_IRQHandler:          j .

.align 1
.globl _start
_start:
  /* Init `gp` and `sp` */
  .option push
  .option norelax
  la gp, _global_pointer$
  .option pop

  la sp, _stack_top

  /* Init processor status */
  li t0, 0x88
  csrw mstatus, t0

  li t0, 0x0b
  csrw 0x804, t0

  /* Init interrupt vector */
  la a0, InterruptVector
  ori a0, a0, 0x3
  csrw mtvec, a0

  /* Zero-init bss section */
  la a0, _bss_start
  la a1, _bss_end
  bgeu a0, a1, 2f
1:
  sw zero, (a0)
  addi a0, a0, 4
  bltu a0, a1, 1b
2:

  /* Copy data from flash to RAM */
  la a0, _data_start_flash
  la a1, _data_start_ram
  la a2, _data_end
  beq a1, a2, 2f
1:
  lw a3, (a0)
  sw a3, (a1)
  addi a0, a0, 4
  addi a1, a1, 4
  bne a1, a2, 1b
2:

  /* Calling main code */
  la a0, main
  csrw mepc, a0
  mret
