enum EarningType { deliveryFee, bonus, tip, incentive, penalty }

extension EarningTypeX on EarningType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case EarningType.deliveryFee:
        return 'deliveryFee';
      case EarningType.bonus:
        return 'bonus';
      case EarningType.tip:
        return 'tip';
      case EarningType.incentive:
        return 'incentive';
      case EarningType.penalty:
        return 'penalty';
    }
  }

  /// Parse from string
  static EarningType fromRaw(String value) {
    switch (value) {
      case 'deliveryFee':
        return EarningType.deliveryFee;
      case 'bonus':
        return EarningType.bonus;
      case 'tip':
        return EarningType.tip;
      case 'incentive':
        return EarningType.incentive;
      case 'penalty':
        return EarningType.penalty;
      default:
        throw ArgumentError('Invalid EarningType value: $value');
    }
  }

  /// Nullable safe parsing
  static EarningType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
