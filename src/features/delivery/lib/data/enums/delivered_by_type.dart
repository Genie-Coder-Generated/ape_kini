enum DeliveredByType { rider, shop, self }

extension DeliveredByTypeX on DeliveredByType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case DeliveredByType.rider:
        return 'rider';
      case DeliveredByType.shop:
        return 'shop';
      case DeliveredByType.self:
        return 'self';
    }
  }

  /// Parse from string
  static DeliveredByType fromRaw(String value) {
    switch (value) {
      case 'rider':
        return DeliveredByType.rider;
      case 'shop':
        return DeliveredByType.shop;
      case 'self':
        return DeliveredByType.self;
      default:
        throw ArgumentError('Invalid DeliveredByType value: $value');
    }
  }

  /// Nullable safe parsing
  static DeliveredByType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
