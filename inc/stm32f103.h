#ifndef STM32F103_H
#define STM32F103_H

#define PERIPH_BASE     0x40000000UL
#define APB2PERIPH_BASE (PERIPH_BASE + 0x10000)

#define RCC_BASE        (APB2PERIPH_BASE + 0x9000)
#define GPIOC_BASE      (APB2PERIPH_BASE + 0x1000)

/* RCC */
#define RCC_APB2ENR (*(volatile unsigned int *)(RCC_BASE + 0x18))

/* GPIOC */
#define GPIOC_CRH   (*(volatile unsigned int *)(GPIOC_BASE + 0x04))
#define GPIOC_ODR   (*(volatile unsigned int *)(GPIOC_BASE + 0x0C))

#endif
