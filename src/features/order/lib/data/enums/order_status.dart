enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  delivered,
  cancelled,
  returned,
  refunded
}

extension OrderStatusX on OrderStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case OrderStatus.pending:
        return 'pending';
      case OrderStatus.confirmed:
        return 'confirmed';
      case OrderStatus.processing:
        return 'processing';
      case OrderStatus.shipped:
        return 'shipped';
      case OrderStatus.delivered:
        return 'delivered';
      case OrderStatus.cancelled:
        return 'cancelled';
      case OrderStatus.returned:
        return 'returned';
      case OrderStatus.refunded:
        return 'refunded';
    }
  }

  /// Parse from string
  static OrderStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return OrderStatus.pending;
      case 'confirmed':
        return OrderStatus.confirmed;
      case 'processing':
        return OrderStatus.processing;
      case 'shipped':
        return OrderStatus.shipped;
      case 'delivered':
        return OrderStatus.delivered;
      case 'cancelled':
        return OrderStatus.cancelled;
      case 'returned':
        return OrderStatus.returned;
      case 'refunded':
        return OrderStatus.refunded;
      default:
        throw ArgumentError('Invalid OrderStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static OrderStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
