enum ProductType { product, service, digital, rental }

extension ProductTypeX on ProductType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ProductType.product:
        return 'product';
      case ProductType.service:
        return 'service';
      case ProductType.digital:
        return 'digital';
      case ProductType.rental:
        return 'rental';
    }
  }

  /// Parse from string
  static ProductType fromRaw(String value) {
    switch (value) {
      case 'product':
        return ProductType.product;
      case 'service':
        return ProductType.service;
      case 'digital':
        return ProductType.digital;
      case 'rental':
        return ProductType.rental;
      default:
        throw ArgumentError('Invalid ProductType value: $value');
    }
  }

  /// Nullable safe parsing
  static ProductType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
