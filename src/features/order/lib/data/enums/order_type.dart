enum OrderType { delivery, pickup, dineIn }

extension OrderTypeX on OrderType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case OrderType.delivery:
        return 'delivery';
      case OrderType.pickup:
        return 'pickup';
      case OrderType.dineIn:
        return 'dineIn';
    }
  }

  /// Parse from string
  static OrderType fromRaw(String value) {
    switch (value) {
      case 'delivery':
        return OrderType.delivery;
      case 'pickup':
        return OrderType.pickup;
      case 'dineIn':
        return OrderType.dineIn;
      default:
        throw ArgumentError('Invalid OrderType value: $value');
    }
  }

  /// Nullable safe parsing
  static OrderType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
