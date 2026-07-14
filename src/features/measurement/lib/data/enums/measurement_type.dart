enum MeasurementType { weight, volume, length, area, quantity }

extension MeasurementTypeX on MeasurementType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case MeasurementType.weight:
        return 'weight';
      case MeasurementType.volume:
        return 'volume';
      case MeasurementType.length:
        return 'length';
      case MeasurementType.area:
        return 'area';
      case MeasurementType.quantity:
        return 'quantity';
    }
  }

  /// Parse from string
  static MeasurementType fromRaw(String value) {
    switch (value) {
      case 'weight':
        return MeasurementType.weight;
      case 'volume':
        return MeasurementType.volume;
      case 'length':
        return MeasurementType.length;
      case 'area':
        return MeasurementType.area;
      case 'quantity':
        return MeasurementType.quantity;
      default:
        throw ArgumentError('Invalid MeasurementType value: $value');
    }
  }

  /// Nullable safe parsing
  static MeasurementType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
