// Zig error handling with union enums
// Demonstrates how to handle errors using union types

// Define a custom error set
const FileError = error{
    NotFound,
    PermissionDenied,
    InvalidFormat,
};

// Define a union enum that can either contain data or an error
const FileReaderResult = union(enum) {
    data: []const u8,
    error: FileError,
};

// Another example with different types
const CalculationResult = union(enum) {
    value: f64,
    error: error{ DivisionByZero, Overflow },
};

// Function that simulates reading a file and might return an error
fn readFile(path: []const u8) FileReaderResult {
    // Simulate different scenarios based on the path
    if (std.mem.eql(u8, path, "valid_file.txt")) {
        return FileReaderResult{ .data = "File contents here" };
    } else if (std.mem.eql(u8, path, "missing_file.txt")) {
        return FileReaderResult{ .error = FileError.NotFound };
    } else {
        return FileReaderResult{ .error = FileError.PermissionDenied };
    }
}

// Function that performs division and handles division by zero
fn safeDivide(a: f64, b: f64) CalculationResult {
    if (b == 0.0) {
        return CalculationResult{ .error = error.DivisionByZero };
    }
    
    const result = a / b;
    // Simple overflow check
    if (@abs(result) > 1e308) {
        return CalculationResult{ .error = error.Overflow };
    }
    
    return CalculationResult{ .value = result };
}

const std = @import("std");

pub fn main() !void {
    std.debug.print("Zig Error Handling with Union Enums\\n", .{});
    std.debug.print("===============================\\n", .{});
    
    // Example 1: File reading with error handling
    std.debug.print("\\nExample 1: File Reading\\n", .{});
    const fileResult = readFile("valid_file.txt");
    switch (fileResult) {
        .data => |content| {
            std.debug.print("Successfully read file: {s}\\n", .{content});
        },
        .error => |err| {
            std.debug.print("File error: {}\\n", .{@errorName(err)});
        },
    }
    
    // Example 2: Error case for file reading
    std.debug.print("\\nExample 2: File Reading (Error Case)\\n", .{});
    const fileResult2 = readFile("missing_file.txt");
    switch (fileResult2) {
        .data => |content| {
            std.debug.print("Successfully read file: {s}\\n", .{content});
        },
        .error => |err| {
            std.debug.print("File error: {}\\n", .{@errorName(err)});
        },
    }
    
    // Example 3: Safe division
    std.debug.print("\\nExample 3: Safe Division\\n", .{});
    const divResult = safeDivide(10.0, 2.0);
    switch (divResult) {
        .value => |val| {
            std.debug.print("Division result: {}\\n", .{val});
        },
        .error => |err| {
            std.debug.print("Division error: {}\\n", .{@errorName(err)});
        },
    }
    
    // Example 4: Division by zero error
    std.debug.print("\\nExample 4: Division by Zero (Error Case)\\n", .{});
    const divResult2 = safeDivide(10.0, 0.0);
    switch (divResult2) {
        .value => |val| {
            std.debug.print("Division result: {}\\n", .{val});
        },
        .error => |err| {
            std.debug.print("Division error: {}\\n", .{@errorName(err)});
        },
    }
    
    std.debug.print("\\nProgram completed successfully\\n", .{});
}