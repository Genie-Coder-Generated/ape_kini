enum ReferralStatus { pending, registered, firstOrderCompleted, rewardGranted }

extension ReferralStatusX on ReferralStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ReferralStatus.pending:
        return 'pending';
      case ReferralStatus.registered:
        return 'registered';
      case ReferralStatus.firstOrderCompleted:
        return 'firstOrderCompleted';
      case ReferralStatus.rewardGranted:
        return 'rewardGranted';
    }
  }

  /// Parse from string
  static ReferralStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return ReferralStatus.pending;
      case 'registered':
        return ReferralStatus.registered;
      case 'firstOrderCompleted':
        return ReferralStatus.firstOrderCompleted;
      case 'rewardGranted':
        return ReferralStatus.rewardGranted;
      default:
        throw ArgumentError('Invalid ReferralStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static ReferralStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
