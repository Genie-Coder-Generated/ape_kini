enum BusinessType { product, service, rental }

extension BusinessTypeX on BusinessType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case BusinessType.product:
        return 'product';
      case BusinessType.service:
        return 'service';
      case BusinessType.rental:
        return 'rental';
    }
  }

  /// Parse from string
  static BusinessType fromRaw(String value) {
    switch (value) {
      case 'product':
        return BusinessType.product;
      case 'service':
        return BusinessType.service;
      case 'rental':
        return BusinessType.rental;
      default:
        throw ArgumentError('Invalid BusinessType value: $value');
    }
  }

  /// Nullable safe parsing
  static BusinessType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
