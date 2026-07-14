enum AdjustmentType { increase, decrease }

extension AdjustmentTypeX on AdjustmentType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case AdjustmentType.increase:
        return 'increase';
      case AdjustmentType.decrease:
        return 'decrease';
    }
  }

  /// Parse from string
  static AdjustmentType fromRaw(String value) {
    switch (value) {
      case 'increase':
        return AdjustmentType.increase;
      case 'decrease':
        return AdjustmentType.decrease;
      default:
        throw ArgumentError('Invalid AdjustmentType value: $value');
    }
  }

  /// Nullable safe parsing
  static AdjustmentType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
