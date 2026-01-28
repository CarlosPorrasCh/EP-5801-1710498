# Definición de rutas
SRC := ./src
BUILD := ./build
BIN := $(BUILD)/bin

# Evita que se borren los archivos intermedios
.PRECIOUS: $(BUILD)/%.s $(BUILD)/%.o

# Compila los binarios finales (hello y calculator)
all: $(BIN)/hello $(BIN)/calculator

# Archivos binarios (.o -> ejecutable)
$(BIN)/%: $(BUILD)/%.o
	mkdir -p $(BUILD)/bin
	gcc $< -o $@

# Ensamblado (.s -> .o)
$(BUILD)/%.o: $(BUILD)/%.s
	gcc -c $< -o $@

# Compilación (.c -> .s)
$(BUILD)/%.s: $(SRC)/%.c
	mkdir -p $(BUILD)
	gcc -S $< -o $@

# Elimina la carpeta build y sus archivos
clean:
	rm -rf $(BUILD)