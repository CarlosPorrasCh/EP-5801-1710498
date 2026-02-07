# Variables para los compiladores y banderas
CC = gcc
AS = nasm
ASFLAGS = -f elf64 -g -F dwarf
CFLAGS = -Wall -Wextra
C_FILES = $(wildcard src/*.c)
ASM_FILES = $(wildcard src/*.asm)

# Definicion del target (ejecutable)
TARGET = build/bin/programa

# Definicion de los objetos a crear
OBJECTS = $(C_FILES:src/%.c=build/%.o)
ASM_OBJECTS = $(ASM_FILES:src/%.asm=build/%.o)

# Regla principal
all: $(TARGET)

# Regla para crear el ejecutable enlazando los .o
$(TARGET): $(OBJECTS) $(ASM_OBJECTS)
	mkdir -p build/bin
	$(CC) $(CFLAGS) $^ -o $@

# Regla para convertir .c a .o
build/%.o: src/%.c
	mkdir -p build
	$(CC) $(CFLAGS) -c $< -o $@

# Regla para convertir .asm a .o
build/%.o: src/%.asm
	mkdir -p build
	$(AS) $(ASFLAGS) $< -o $@

# Regla para limpiar los archivos y carpetas generados
clean:
	rm -r build

# Regla para compilar y ejecutar el programa
run: all
	./$(TARGET)