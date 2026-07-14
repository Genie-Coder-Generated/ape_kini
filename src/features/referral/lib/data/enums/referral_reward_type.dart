enum ReferralRewardType { discount, credit, coupon }

extension ReferralRewardTypeX on ReferralRewardType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ReferralRewardType.discount:
        return 'discount';
      case ReferralRewardType.credit:
        return 'credit';
      case ReferralRewardType.coupon:
        return 'coupon';
    }
  }

  /// Parse from string
  static ReferralRewardType fromRaw(String value) {
    switch (value) {
      case 'discount':
        return ReferralRewardType.discount;
      case 'credit':
        return ReferralRewardType.credit;
      case 'coupon':
        return ReferralRewardType.coupon;
      default:
        throw ArgumentError('Invalid ReferralRewardType value: $value');
    }
  }

  /// Nullable safe parsing
  static ReferralRewardType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
