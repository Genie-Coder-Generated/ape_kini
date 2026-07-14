enum ShopStatus { active, suspended, banned, closed }

extension ShopStatusX on ShopStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ShopStatus.active:
        return 'active';
      case ShopStatus.suspended:
        return 'suspended';
      case ShopStatus.banned:
        return 'banned';
      case ShopStatus.closed:
        return 'closed';
    }
  }

  /// Parse from string
  static ShopStatus fromRaw(String value) {
    switch (value) {
      case 'active':
        return ShopStatus.active;
      case 'suspended':
        return ShopStatus.suspended;
      case 'banned':
        return ShopStatus.banned;
      case 'closed':
        return ShopStatus.closed;
      default:
        throw ArgumentError('Invalid ShopStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static ShopStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
