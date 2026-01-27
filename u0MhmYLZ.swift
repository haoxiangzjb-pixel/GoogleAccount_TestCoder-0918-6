struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

// Пример использования
let point = Point(x: 10.5, y: 20.3)
print("Point: (\(point.x), \(point.y))")
