enum BillingCycle { monthly, quarterly, yearly }

extension BillingCycleX on BillingCycle {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case BillingCycle.monthly:
        return 'monthly';
      case BillingCycle.quarterly:
        return 'quarterly';
      case BillingCycle.yearly:
        return 'yearly';
    }
  }

  /// Parse from string
  static BillingCycle fromRaw(String value) {
    switch (value) {
      case 'monthly':
        return BillingCycle.monthly;
      case 'quarterly':
        return BillingCycle.quarterly;
      case 'yearly':
        return BillingCycle.yearly;
      default:
        throw ArgumentError('Invalid BillingCycle value: $value');
    }
  }

  /// Nullable safe parsing
  static BillingCycle? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
