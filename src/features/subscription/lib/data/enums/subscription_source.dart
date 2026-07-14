enum SubscriptionSource { web, mobile, admin, referral }

extension SubscriptionSourceX on SubscriptionSource {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case SubscriptionSource.web:
        return 'web';
      case SubscriptionSource.mobile:
        return 'mobile';
      case SubscriptionSource.admin:
        return 'admin';
      case SubscriptionSource.referral:
        return 'referral';
    }
  }

  /// Parse from string
  static SubscriptionSource fromRaw(String value) {
    switch (value) {
      case 'web':
        return SubscriptionSource.web;
      case 'mobile':
        return SubscriptionSource.mobile;
      case 'admin':
        return SubscriptionSource.admin;
      case 'referral':
        return SubscriptionSource.referral;
      default:
        throw ArgumentError('Invalid SubscriptionSource value: $value');
    }
  }

  /// Nullable safe parsing
  static SubscriptionSource? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
