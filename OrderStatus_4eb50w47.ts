/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待支付 - 用户下单后但尚未支付
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 待发货 - 已支付但尚未发货
   */
  PENDING_SHIPMENT = 'PENDING_SHIPMENT',
  
  /**
   * 已发货 - 商家已发货但尚未确认收货
   */
  SHIPPED = 'SHIPPED',
  
  /**
   * 已完成 - 用户已确认收货
   */
  COMPLETED = 'COMPLETED',
  
  /**
   * 已取消 - 订单被取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 退款中 - 正在处理退款
   */
  REFUND_IN_PROGRESS = 'REFUND_IN_PROGRESS',
  
  /**
   * 已退款 - 退款已完成
   */
  REFUNDED = 'REFUNDED'
}

// 示例用法
console.log('订单状态枚举定义完成');
console.log('示例值:', OrderStatus.PENDING_PAYMENT);