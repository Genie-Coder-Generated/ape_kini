enum UserType { shopkeeper, supplier, customer, admin, rider }

extension UserTypeX on UserType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case UserType.shopkeeper:
        return 'shopkeeper';
      case UserType.supplier:
        return 'supplier';
      case UserType.customer:
        return 'customer';
      case UserType.admin:
        return 'admin';
      case UserType.rider:
        return 'rider';
    }
  }

  /// Parse from string
  static UserType fromRaw(String value) {
    switch (value) {
      case 'shopkeeper':
        return UserType.shopkeeper;
      case 'supplier':
        return UserType.supplier;
      case 'customer':
        return UserType.customer;
      case 'admin':
        return UserType.admin;
      case 'rider':
        return UserType.rider;
      default:
        throw ArgumentError('Invalid UserType value: $value');
    }
  }

  /// Nullable safe parsing
  static UserType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
