import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Calculates the distance from the origin (0, 0)
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    /// Calculates the distance to another point
    func distance(to otherPoint: Point) -> Double {
        let deltaX = self.x - otherPoint.x
        let deltaY = self.y - otherPoint.y
        return sqrt(deltaX * deltaX + deltaY * deltaY)
    }
    
    /// Returns a new point translated by the given offsets
    func translated(byX deltaX: Double, byY deltaY: Double) -> Point {
        return Point(x: self.x + deltaX, y: self.y + deltaY)
    }
}

// Example usage:
let point1 = Point(x: 3.0, y: 4.0)
let point2 = Point(x: 0.0, y: 0.0)

print("Point 1: (\(point1.x), \(point1.y))")
print("Point 2: (\(point2.x), \(point2.y))")
print("Distance from point1 to origin: \(point1.distanceFromOrigin())")
print("Distance from point1 to point2: \(point1.distance(to: point2))")

let translatedPoint = point1.translated(byX: 2.0, byY: 3.0)
print("Point1 translated by (2, 3): (\(translatedPoint.x), \(translatedPoint.y))")