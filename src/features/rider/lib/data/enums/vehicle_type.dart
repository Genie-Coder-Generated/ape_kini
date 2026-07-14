enum VehicleType { bicycle, motorcycle, car, van, truck }

extension VehicleTypeX on VehicleType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case VehicleType.bicycle:
        return 'bicycle';
      case VehicleType.motorcycle:
        return 'motorcycle';
      case VehicleType.car:
        return 'car';
      case VehicleType.van:
        return 'van';
      case VehicleType.truck:
        return 'truck';
    }
  }

  /// Parse from string
  static VehicleType fromRaw(String value) {
    switch (value) {
      case 'bicycle':
        return VehicleType.bicycle;
      case 'motorcycle':
        return VehicleType.motorcycle;
      case 'car':
        return VehicleType.car;
      case 'van':
        return VehicleType.van;
      case 'truck':
        return VehicleType.truck;
      default:
        throw ArgumentError('Invalid VehicleType value: $value');
    }
  }

  /// Nullable safe parsing
  static VehicleType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
