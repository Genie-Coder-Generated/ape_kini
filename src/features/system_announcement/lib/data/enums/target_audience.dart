enum TargetAudience { allUsers, shopkeepers, customers, riders, admins }

extension TargetAudienceX on TargetAudience {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case TargetAudience.allUsers:
        return 'allUsers';
      case TargetAudience.shopkeepers:
        return 'shopkeepers';
      case TargetAudience.customers:
        return 'customers';
      case TargetAudience.riders:
        return 'riders';
      case TargetAudience.admins:
        return 'admins';
    }
  }

  /// Parse from string
  static TargetAudience fromRaw(String value) {
    switch (value) {
      case 'allUsers':
        return TargetAudience.allUsers;
      case 'shopkeepers':
        return TargetAudience.shopkeepers;
      case 'customers':
        return TargetAudience.customers;
      case 'riders':
        return TargetAudience.riders;
      case 'admins':
        return TargetAudience.admins;
      default:
        throw ArgumentError('Invalid TargetAudience value: $value');
    }
  }

  /// Nullable safe parsing
  static TargetAudience? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
