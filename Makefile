TARGET = led
MCU = cortex-m3

CC = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy

CFLAGS  = -mcpu=$(MCU) -mthumb -Wall -O0 -ffreestanding
LDFLAGS = -T linker.ld -nostdlib

SRC = src/main.c startup.s
INC = -Iinc

all: $(TARGET).bin

$(TARGET).elf:
	$(CC) $(CFLAGS) $(SRC) $(INC) $(LDFLAGS) -o $@

$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary $< $@

clean:
	rm -f *.elf *.bin
