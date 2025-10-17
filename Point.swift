import Foundation

struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    func description() -> String {
        return "Point(x: \(x), y: \(y))"
    }
}

// Пример использования
let point = Point(x: 3.5, y: 7.2)
print(point.description())