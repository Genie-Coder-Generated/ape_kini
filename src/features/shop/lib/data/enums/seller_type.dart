enum SellerType { retailer, wholesaler, manufacturer, service, rental }

extension SellerTypeX on SellerType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case SellerType.retailer:
        return 'retailer';
      case SellerType.wholesaler:
        return 'wholesaler';
      case SellerType.manufacturer:
        return 'manufacturer';
      case SellerType.service:
        return 'service';
      case SellerType.rental:
        return 'rental';
    }
  }

  /// Parse from string
  static SellerType fromRaw(String value) {
    switch (value) {
      case 'retailer':
        return SellerType.retailer;
      case 'wholesaler':
        return SellerType.wholesaler;
      case 'manufacturer':
        return SellerType.manufacturer;
      case 'service':
        return SellerType.service;
      case 'rental':
        return SellerType.rental;
      default:
        throw ArgumentError('Invalid SellerType value: $value');
    }
  }

  /// Nullable safe parsing
  static SellerType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
