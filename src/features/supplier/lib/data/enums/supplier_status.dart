enum SupplierStatus { active, inactive, blacklisted }

extension SupplierStatusX on SupplierStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case SupplierStatus.active:
        return 'active';
      case SupplierStatus.inactive:
        return 'inactive';
      case SupplierStatus.blacklisted:
        return 'blacklisted';
    }
  }

  /// Parse from string
  static SupplierStatus fromRaw(String value) {
    switch (value) {
      case 'active':
        return SupplierStatus.active;
      case 'inactive':
        return SupplierStatus.inactive;
      case 'blacklisted':
        return SupplierStatus.blacklisted;
      default:
        throw ArgumentError('Invalid SupplierStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static SupplierStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
