enum CommissionAppliesTo {
  allShops,
  retailOnly,
  wholesaleOnly,
  serviceOnly,
  rentalOnly
}

extension CommissionAppliesToX on CommissionAppliesTo {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case CommissionAppliesTo.allShops:
        return 'allShops';
      case CommissionAppliesTo.retailOnly:
        return 'retailOnly';
      case CommissionAppliesTo.wholesaleOnly:
        return 'wholesaleOnly';
      case CommissionAppliesTo.serviceOnly:
        return 'serviceOnly';
      case CommissionAppliesTo.rentalOnly:
        return 'rentalOnly';
    }
  }

  /// Parse from string
  static CommissionAppliesTo fromRaw(String value) {
    switch (value) {
      case 'allShops':
        return CommissionAppliesTo.allShops;
      case 'retailOnly':
        return CommissionAppliesTo.retailOnly;
      case 'wholesaleOnly':
        return CommissionAppliesTo.wholesaleOnly;
      case 'serviceOnly':
        return CommissionAppliesTo.serviceOnly;
      case 'rentalOnly':
        return CommissionAppliesTo.rentalOnly;
      default:
        throw ArgumentError('Invalid CommissionAppliesTo value: $value');
    }
  }

  /// Nullable safe parsing
  static CommissionAppliesTo? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
