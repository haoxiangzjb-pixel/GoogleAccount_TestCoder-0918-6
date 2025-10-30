// Define a custom error set
const MyError = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Define a union enum for result type
const Result = union(enum) {
    ok: i32,
    err: MyError,
};

// Function that might return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    return Result{ .ok = a / b };
}

// Function that handles the result
fn handleResult(result: Result) void {
    switch (result) {
        .ok => |value| {
            std.debug.print("Division result: {}\n", .{value});
        },
        .err => |err| {
            std.debug.print("Error occurred: {}\n", .{@errorName(err)});
        },
    }
}

const std = @import("std");

pub fn main() void {
    // Example 1: Successful division
    const result1 = divide(10, 2);
    handleResult(result1);

    // Example 2: Division by zero error
    const result2 = divide(10, 0);
    handleResult(result2);

    // Example 3: Another successful division
    const result3 = divide(15, 3);
    handleResult(result3);
}