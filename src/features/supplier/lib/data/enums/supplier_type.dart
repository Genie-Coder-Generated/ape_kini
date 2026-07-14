enum SupplierType { manufacturer, distributor, wholesaler, importer }

extension SupplierTypeX on SupplierType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case SupplierType.manufacturer:
        return 'manufacturer';
      case SupplierType.distributor:
        return 'distributor';
      case SupplierType.wholesaler:
        return 'wholesaler';
      case SupplierType.importer:
        return 'importer';
    }
  }

  /// Parse from string
  static SupplierType fromRaw(String value) {
    switch (value) {
      case 'manufacturer':
        return SupplierType.manufacturer;
      case 'distributor':
        return SupplierType.distributor;
      case 'wholesaler':
        return SupplierType.wholesaler;
      case 'importer':
        return SupplierType.importer;
      default:
        throw ArgumentError('Invalid SupplierType value: $value');
    }
  }

  /// Nullable safe parsing
  static SupplierType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
