enum DiscountType { percent, reduction }

extension DiscountTypeX on DiscountType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case DiscountType.percent:
        return 'percent';
      case DiscountType.reduction:
        return 'reduction';
    }
  }

  /// Parse from string
  static DiscountType fromRaw(String value) {
    switch (value) {
      case 'percent':
        return DiscountType.percent;
      case 'reduction':
        return DiscountType.reduction;
      default:
        throw ArgumentError('Invalid DiscountType value: $value');
    }
  }

  /// Nullable safe parsing
  static DiscountType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
