# ARM Cortex-M4 Assembly Course - Makefile
# Target: STM32F401RE (Nucleo-F401RE)

# Toolchain
AS      = arm-none-eabi-as
LD      = arm-none-eabi-ld
OBJCOPY = arm-none-eabi-objcopy
OBJDUMP = arm-none-eabi-objdump
SIZE    = arm-none-eabi-size
GDB     = arm-none-eabi-gdb

# Target
TARGET  = firmware

# Directories
SRC_DIR = src
BUILD_DIR = build
LINKER_DIR = linker

# Files
LINKER_SCRIPT = $(LINKER_DIR)/stm32f401re.ld
SOURCES = $(wildcard $(SRC_DIR)/*.s)
OBJECTS = $(patsubst $(SRC_DIR)/%.s,$(BUILD_DIR)/%.o,$(SOURCES))

# Assembler flags
ASFLAGS = -mcpu=cortex-m4 -mthumb -g

# Linker flags
LDFLAGS = -T $(LINKER_SCRIPT) -nostdlib

# OpenOCD configuration
OPENOCD_CFG = -f interface/stlink.cfg -f target/stm32f4x.cfg

# Default target
all: $(BUILD_DIR)/$(TARGET).bin $(BUILD_DIR)/$(TARGET).hex

# Create build directory
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Assemble source files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.s | $(BUILD_DIR)
	$(AS) $(ASFLAGS) -o $@ $<

# Link object files
$(BUILD_DIR)/$(TARGET).elf: $(OBJECTS)
	$(LD) $(LDFLAGS) -o $@ $^
	$(SIZE) $@

# Create binary file
$(BUILD_DIR)/$(TARGET).bin: $(BUILD_DIR)/$(TARGET).elf
	$(OBJCOPY) -O binary $< $@

# Create hex file
$(BUILD_DIR)/$(TARGET).hex: $(BUILD_DIR)/$(TARGET).elf
	$(OBJCOPY) -O ihex $< $@

# Disassemble
disasm: $(BUILD_DIR)/$(TARGET).elf
	$(OBJDUMP) -d -S $<

# Flash using OpenOCD
flash: $(BUILD_DIR)/$(TARGET).bin
	openocd $(OPENOCD_CFG) -c "program $< verify reset exit 0x08000000"

# Flash using st-flash (alternative)
flash-stlink: $(BUILD_DIR)/$(TARGET).bin
	st-flash write $< 0x08000000

# Start OpenOCD server for debugging
openocd:
	openocd $(OPENOCD_CFG)

# Start GDB session (run 'make openocd' in another terminal first)
debug: $(BUILD_DIR)/$(TARGET).elf
	$(GDB) -ex "target remote :3333" -ex "monitor reset halt" $<

# Clean build artifacts
clean:
	rm -rf $(BUILD_DIR)

# Phony targets
.PHONY: all clean flash flash-stlink openocd debug disasm
