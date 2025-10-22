/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待付款 - 订单已创建但尚未付款
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 待发货 - 已付款等待发货
   */
  PENDING_SHIPMENT = 'PENDING_SHIPMENT',
  
  /**
   * 运输中 - 订单已发货正在运输途中
   */
  IN_TRANSIT = 'IN_TRANSIT',
  
  /**
   * 已完成 - 订单已完成交付
   */
  COMPLETED = 'COMPLETED',
  
  /**
   * 已取消 - 订单已被取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 已退款 - 订单款项已退还
   */
  REFUNDED = 'REFUNDED'
}

// 示例使用
/*
console.log(OrderStatus.PENDING_PAYMENT); // 输出: PENDING_PAYMENT
console.log(OrderStatus.COMPLETED); // 输出: COMPLETED
*/