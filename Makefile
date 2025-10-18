# Makefile with compile and clean targets

# Compiler
CC = gcc
# Compiler flags
CFLAGS = -Wall -g
# Target executable name
TARGET = program
# Source files
SOURCES = main.c
# Object files
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compile target
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Object compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all (including any other generated files)
clean-all: clean
	rm -f *.o *.gch

.PHONY: all clean clean-all