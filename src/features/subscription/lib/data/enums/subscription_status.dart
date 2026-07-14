enum SubscriptionStatus { active, expired, cancelled, suspended }

extension SubscriptionStatusX on SubscriptionStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case SubscriptionStatus.active:
        return 'active';
      case SubscriptionStatus.expired:
        return 'expired';
      case SubscriptionStatus.cancelled:
        return 'cancelled';
      case SubscriptionStatus.suspended:
        return 'suspended';
    }
  }

  /// Parse from string
  static SubscriptionStatus fromRaw(String value) {
    switch (value) {
      case 'active':
        return SubscriptionStatus.active;
      case 'expired':
        return SubscriptionStatus.expired;
      case 'cancelled':
        return SubscriptionStatus.cancelled;
      case 'suspended':
        return SubscriptionStatus.suspended;
      default:
        throw ArgumentError('Invalid SubscriptionStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static SubscriptionStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
