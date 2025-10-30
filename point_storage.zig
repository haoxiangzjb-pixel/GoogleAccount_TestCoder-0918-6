const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "unnamed_point",
};

pub fn main() !void {
    // Создаем экземпляр структуры Point
    var point = Point{
        .x = 10.5,
        .y = 20.3,
        .name = "my_point",
    };

    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    for (&random_name) |*c| {
        const random_char = @as(u8, @truncate(std.crypto.random.int(u32) % 26)) + 'a';
        c.* = random_char;
    }
    
    // Добавляем расширение .txt
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename = try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{std.fmt.fmtSliceHexLower(&random_name)});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(allocator, 
        "Point Information:\nName: {s}\nX: {d:.2}\nY: {d:.2}\n", 
        .{ point.name, point.x, point.y }));
    
    print("Point data saved to file: {s}\n", .{filename});
    
    // Также выводим информацию о точке в консоль
    print("Point details:\n", .{});
    print("  Name: {s}\n", .{point.name});
    print("  X: {d:.2}\n", .{point.x});
    print("  Y: {d:.2}\n", .{point.y});
}