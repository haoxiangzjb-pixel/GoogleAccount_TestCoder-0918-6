const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    std.crypto.random.bytes(random_name[0..]);
    
    // Преобразуем байты в шестнадцатеричное представление для имени файла
    var file_name: [33]u8 = undefined;
    _ = std.fmt.bufPrint(&file_name, "point_data_{}.txt", .{std.fmt.fmtSliceHexLower(random_name[0..])}) catch "point_data_default.txt";
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name[0..32], .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point Data:\n");
    try file.writeAll("X: ");
    try file.writer().print("{d}\n", .{point.x});
    try file.writeAll("Y: ");
    try file.writer().print("{d}\n", .{point.y});
    
    print("Данные точки сохранены в файл: {s}\n", .{file_name[0..32]});
}