# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: $(TARGET)

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (assumes there's a test.cpp file or unit tests)
test: $(TARGET)
	@echo "Running tests..."
	# Add your test command here, for example:
	# ./test_runner
	# Or if you have unit tests in separate files:
	# $(CXX) $(CXXFLAGS) -o test_runner test.cpp && ./test_runner

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Additional clean for test artifacts
distclean: clean
	rm -f test_runner

.PHONY: all build test clean distclean