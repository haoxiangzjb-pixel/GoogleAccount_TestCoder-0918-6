namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Structure for an order item
struct OrderItem {
    1: required i32 product_id,
    2: required string product_name,
    3: required i32 quantity,
    4: required double price
}

// Structure for an order
struct Order {
    1: required i64 order_id,
    2: required i64 user_id,
    3: required list<OrderItem> items,
    4: required double total_amount,
    5: required string currency = "USD",
    6: required string status,
    7: required string created_at,
    8: optional string updated_at,
    9: optional string shipping_address,
    10: optional string billing_address
}

// Structure for order creation request
struct CreateOrderRequest {
    1: required i64 user_id,
    2: required list<OrderItem> items,
    3: optional string shipping_address,
    4: optional string billing_address
}

// Structure for order response
struct OrderResponse {
    1: required bool success,
    2: optional Order order,
    3: optional string error_message
}

// Exception for order-related errors
exception OrderException {
    1: string message,
    2: i32 code
}

// Main order service interface
service OrderService {
    // Create a new order
    OrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
    
    // Get order by ID
    OrderResponse getOrder(1: i64 order_id) throws (1: OrderException ex),
    
    // Update order status
    OrderResponse updateOrderStatus(1: i64 order_id, 2: string status) throws (1: OrderException ex),
    
    // Cancel an order
    OrderResponse cancelOrder(1: i64 order_id) throws (1: OrderException ex),
    
    // Get all orders for a user
    list<Order> getUserOrders(1: i64 user_id) throws (1: OrderException ex),
    
    // Health check method
    bool ping()
}