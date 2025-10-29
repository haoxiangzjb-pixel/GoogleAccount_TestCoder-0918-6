# Makefile with compile and clean targets

CC = gcc
CFLAGS = -Wall -g
SRCDIR = src
OBJDIR = obj
SOURCES = $(wildcard $(SRCDIR)/*.c)
OBJECTS = $(SOURCES:$(SRCDIR)/%.c=$(OBJDIR)/%.o)
TARGET = myprogram

.PHONY: all compile clean

all: compile

compile: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) -o $@ $^

$(OBJDIR)/%.o: $(SRCDIR)/%.c
	@mkdir -p $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Cleaned build files"

# Additional utility targets
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all      - Build the program (default)"
	@echo "  compile  - Compile the program"
	@echo "  clean    - Remove generated files"
	@echo "  help     - Show this help message"