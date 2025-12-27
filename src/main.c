#include "stm32f103.h"

void delay(volatile unsigned int t)
{
    while (t--);
}

int main(void)
{
    /* Enable clock GPIOC */
    RCC_APB2ENR |= (1 << 4);

    /* PC13 output push-pull, 2MHz */
    GPIOC_CRH &= ~(0xF << 20);
    GPIOC_CRH |=  (0x2 << 20);

    while (1)
    {
        GPIOC_ODR ^= (1 << 13);
        delay(500000);
    }
}
