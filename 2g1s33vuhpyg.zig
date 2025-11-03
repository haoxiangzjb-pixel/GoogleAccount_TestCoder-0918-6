// Error handling in Zig using union enums
const std = @import("std");

// Define a custom error set
const MyError = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Define a union to represent either a success value or an error
const Result = union(enum) {
    value: i32,
    err: MyError,

    // Helper function to check if the result is an error
    fn isError(self: Result) bool {
        return switch (self) {
            .err => true,
            .value => false,
        };
    }

    // Helper function to get the value, panic if it's an error
    fn unwrap(self: Result) i32 {
        return switch (self) {
            .value => |v| v,
            .err => |e| {
                std.debug.print("Error occurred: {}\n", .{e});
                @panic("Attempted to unwrap an error");
            },
        };
    }
};

// Function that might return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    return Result{ .value = a / b };
}

// Function that demonstrates error handling with switch
fn processDivision(a: i32, b: i32) void {
    const result = divide(a, b);
    
    switch (result) {
        .value => |value| {
            std.debug.print("Division result: {} / {} = {}\n", .{ a, b, value });
        },
        .err => |err| {
            std.debug.print("Error in division: {}\n", .{err});
        },
    }
}

// Another example with a more complex operation
fn safeParseInt(str: []const u8) Result {
    if (str.len == 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    
    var value: i32 = 0;
    var i: usize = 0;
    
    // Check for negative sign
    var is_negative = false;
    if (str[0] == '-') {
        is_negative = true;
        i = 1;
    }
    
    // Parse digits
    while (i < str.len) : (i += 1) {
        if (str[i] < '0' or str[i] > '9') {
            return Result{ .err = MyError.InvalidInput };
        }
        const digit = @as(i32, @intCast(str[i] - '0'));
        
        // Check for overflow
        if (value > (std.math.maxInt(i32) - digit) / 10) {
            return Result{ .err = MyError.OutOfMemory };
        }
        
        value = value * 10 + digit;
    }
    
    if (is_negative) {
        if (value == 0) {  // Handle "-0" case
            value = 0;
        } else {
            value = -value;
        }
    }
    
    return Result{ .value = value };
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    try stdout.print("Zig Error Handling with Union Enums\n", .{});
    try stdout.print("==================================\n\n", .{});
    
    // Test division function
    try stdout.print("Testing division function:\n", .{});
    processDivision(10, 2);   // Should work
    processDivision(10, 0);   // Should error
    
    try stdout.print("\n", .{});
    
    // Test parsing function
    try stdout.print("Testing parse function:\n", .{});
    
    const test_strings = [_][]const u8{ "123", "-456", "abc", "", "999999999999999999999" };
    
    for (test_strings) |test_str| {
        const result = safeParseInt(test_str);
        
        switch (result) {
            .value => |value| {
                try stdout.print("Parsed '{s}' as: {}\n", .{ test_str, value });
            },
            .err => |err| {
                try stdout.print("Failed to parse '{s}': {}\n", .{ test_str, err });
            },
        }
    }
    
    try stdout.print("\n", .{});
    
    // Demonstrate error propagation using catch
    try stdout.print("Using catch to handle errors:\n", .{});
    const good_result = safeParseInt("42") catch |err| {
        try stdout.print("Caught error: {}\n", .{err});
        0;
    };
    try stdout.print("Value from safeParseInt with catch: {}\n", .{good_result});
    
    const bad_result = safeParseInt("invalid") catch |err| {
        try stdout.print("Caught error: {}\n", .{err});
        -1;
    };
    try stdout.print("Value from safeParseInt with catch: {}\n", .{bad_result});
}