enum WishlistType { product, shop }

extension WishlistTypeX on WishlistType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case WishlistType.product:
        return 'product';
      case WishlistType.shop:
        return 'shop';
    }
  }

  /// Parse from string
  static WishlistType fromRaw(String value) {
    switch (value) {
      case 'product':
        return WishlistType.product;
      case 'shop':
        return WishlistType.shop;
      default:
        throw ArgumentError('Invalid WishlistType value: $value');
    }
  }

  /// Nullable safe parsing
  static WishlistType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
