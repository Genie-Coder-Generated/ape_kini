enum PaymentPurpose { subscription, ads, commission, topUp }

extension PaymentPurposeX on PaymentPurpose {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case PaymentPurpose.subscription:
        return 'subscription';
      case PaymentPurpose.ads:
        return 'ads';
      case PaymentPurpose.commission:
        return 'commission';
      case PaymentPurpose.topUp:
        return 'topUp';
    }
  }

  /// Parse from string
  static PaymentPurpose fromRaw(String value) {
    switch (value) {
      case 'subscription':
        return PaymentPurpose.subscription;
      case 'ads':
        return PaymentPurpose.ads;
      case 'commission':
        return PaymentPurpose.commission;
      case 'topUp':
        return PaymentPurpose.topUp;
      default:
        throw ArgumentError('Invalid PaymentPurpose value: $value');
    }
  }

  /// Nullable safe parsing
  static PaymentPurpose? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
