namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an Order struct
struct Order {
    1: i64 id,
    2: string customer_id,
    3: list<OrderItem> items,
    4: double total_amount,
    5: string status,
    6: i64 created_at,
    7: i64 updated_at
}

// Define an OrderItem struct
struct OrderItem {
    1: i64 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

// Define exceptions
exception OrderNotFoundException {
    1: string message
}

exception InvalidOrderException {
    1: string message
}

// Define the main OrderService
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get an order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Update an existing order
    bool updateOrder(1: i64 orderId, 2: Order order) throws (1: OrderNotFoundException e, 2: InvalidOrderException e),
    
    // Delete an order
    bool deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // List orders for a customer
    list<Order> getOrdersByCustomer(1: string customerId),
    
    // Change order status
    bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),
    
    // Get all orders
    list<Order> getAllOrders()
}