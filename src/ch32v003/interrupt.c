extern void USART1_IRQHandler_impl(void);

__attribute__((interrupt))
__attribute__((section (".init.USART1_IRQHandler")))
void USART1_IRQHandler(void) {
  USART1_IRQHandler_impl();
}
