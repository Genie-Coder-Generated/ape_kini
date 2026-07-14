enum CustomerType { weekly, monthly, custom }

extension CustomerTypeX on CustomerType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case CustomerType.weekly:
        return 'weekly';
      case CustomerType.monthly:
        return 'monthly';
      case CustomerType.custom:
        return 'custom';
    }
  }

  /// Parse from string
  static CustomerType fromRaw(String value) {
    switch (value) {
      case 'weekly':
        return CustomerType.weekly;
      case 'monthly':
        return CustomerType.monthly;
      case 'custom':
        return CustomerType.custom;
      default:
        throw ArgumentError('Invalid CustomerType value: $value');
    }
  }

  /// Nullable safe parsing
  static CustomerType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
