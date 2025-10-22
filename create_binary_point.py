#!/usr/bin/env python3
import struct
import sys

if len(sys.argv) != 2:
    print("Usage: python3 create_binary_point.py <filename>")
    sys.exit(1)

filename = sys.argv[1]

# Записываем два числа с плавающей точкой в формате IEEE 754 (4 байта каждое)
with open(filename, 'wb') as f:
    f.write(struct.pack('ff', 3.5, 7.2))

print(f'Binary file {filename} created with point data (x=3.5, y=7.2)')