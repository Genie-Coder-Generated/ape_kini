enum PayerType { shopkeeper, supplier }

extension PayerTypeX on PayerType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case PayerType.shopkeeper:
        return 'shopkeeper';
      case PayerType.supplier:
        return 'supplier';
    }
  }

  /// Parse from string
  static PayerType fromRaw(String value) {
    switch (value) {
      case 'shopkeeper':
        return PayerType.shopkeeper;
      case 'supplier':
        return PayerType.supplier;
      default:
        throw ArgumentError('Invalid PayerType value: $value');
    }
  }

  /// Nullable safe parsing
  static PayerType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
