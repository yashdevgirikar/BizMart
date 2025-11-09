class OrderStatus {
  static const String received = "Received";
  static const String confirmed = "Confirmed";
  static const String packed = "Packed";
  static const String shipped = "Shipped";
  static const String inTransit = "In Transit";
  static const String outForDelivery = "Out for Delivery";
  static const String delivered = "Delivered";
  static const String rtoInitiated = "RTO Initiated";
  static const String rtoDelivered = "RTO Delivered";
  static const String cancelled = "Cancelled";
  static const String placed = "Placed";

  // Optional: A list of all statuses (useful for dropdowns, filters, etc.)
  static const List<String> values = [
    placed,
    received,
    confirmed,
    packed,
    shipped,
    inTransit,
    outForDelivery,
    delivered,
    rtoInitiated,
    rtoDelivered,
    cancelled,
  ];

  static const Map<String, OrderStatusBackend> orderStatusMap = {
    OrderStatus.received: OrderStatusBackend.RECEIVED,
    OrderStatus.confirmed: OrderStatusBackend.CONFIRMED,
    OrderStatus.packed: OrderStatusBackend.PACKED,
    OrderStatus.shipped: OrderStatusBackend.SHIPPED,
    OrderStatus.inTransit: OrderStatusBackend.IN_TRANSIT,
    OrderStatus.outForDelivery: OrderStatusBackend.OUT_FOR_DELIVERY,
    OrderStatus.delivered: OrderStatusBackend.DELIVERED,
    OrderStatus.rtoInitiated: OrderStatusBackend.RTO_INITIATED,
    OrderStatus.rtoDelivered: OrderStatusBackend.RTO_DELIVERED,
    OrderStatus.cancelled: OrderStatusBackend.CANCELLED,
    OrderStatus.placed: OrderStatusBackend.RECEIVED, // Optional mapping if "Placed" is used before backend sends status
  };
}

enum OrderStatusBackend { RECEIVED, CONFIRMED, PACKED, SHIPPED, IN_TRANSIT, OUT_FOR_DELIVERY, DELIVERED, RTO_INITIATED, RTO_DELIVERED, CANCELLED }
