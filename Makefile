# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
SRCDIR = src
OBJDIR = obj
BINDIR = bin
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main
EXECUTABLE_NAME = $(notdir $(TARGET))

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@
	@echo "Build completed successfully!"

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Test target
test: build
	@echo "Running tests..."
	@if [ -f $(TARGET) ]; then \
		./$(TARGET); \
	else \
		echo "No executable found. Run 'make build' first."; \
	fi

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean completed!"

# Generate executable name in random file
generate_random_file:
	@echo $(EXECUTABLE_NAME) > $$(mktemp /tmp/executable_name_XXXXXX)
	@echo "Nombre del ejecutable guardado en archivo temporal"

# Phony targets
.PHONY: all build test clean generate_random_file