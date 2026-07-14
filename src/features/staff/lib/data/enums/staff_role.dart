enum StaffRole { manager, cashier, sales, inventory, delivery }

extension StaffRoleX on StaffRole {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case StaffRole.manager:
        return 'manager';
      case StaffRole.cashier:
        return 'cashier';
      case StaffRole.sales:
        return 'sales';
      case StaffRole.inventory:
        return 'inventory';
      case StaffRole.delivery:
        return 'delivery';
    }
  }

  /// Parse from string
  static StaffRole fromRaw(String value) {
    switch (value) {
      case 'manager':
        return StaffRole.manager;
      case 'cashier':
        return StaffRole.cashier;
      case 'sales':
        return StaffRole.sales;
      case 'inventory':
        return StaffRole.inventory;
      case 'delivery':
        return StaffRole.delivery;
      default:
        throw ArgumentError('Invalid StaffRole value: $value');
    }
  }

  /// Nullable safe parsing
  static StaffRole? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
