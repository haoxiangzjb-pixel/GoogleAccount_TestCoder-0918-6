// Определение Thrift-сервиса для обработки заказов

// Структура для представления товара
struct Product {
  1: i32 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Структура для представления заказа
struct Order {
  1: i64 orderId,
  2: list<Product> items,
  3: string customerEmail,
  4: string shippingAddress,
  5: string status,
  6: double totalAmount,
  7: i64 createdAt
}

// Перечисление для статусов заказа
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Исключение для ошибок
exception OrderException {
  1: string message
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  i64 createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получить информацию о заказе по ID
  Order getOrderById(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновить статус заказа
  void updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
  
  // Отменить заказ
  void cancelOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Получить общую сумму заказов клиента
  double getTotalOrderAmountByCustomer(1: string customerEmail) throws (1: OrderException ex)
}