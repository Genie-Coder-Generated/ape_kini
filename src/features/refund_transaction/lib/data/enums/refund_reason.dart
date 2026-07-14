enum RefundReason { returnProduct, cancellation, damaged, other }

extension RefundReasonX on RefundReason {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case RefundReason.returnProduct:
        return 'returnProduct';
      case RefundReason.cancellation:
        return 'cancellation';
      case RefundReason.damaged:
        return 'damaged';
      case RefundReason.other:
        return 'other';
    }
  }

  /// Parse from string
  static RefundReason fromRaw(String value) {
    switch (value) {
      case 'returnProduct':
        return RefundReason.returnProduct;
      case 'cancellation':
        return RefundReason.cancellation;
      case 'damaged':
        return RefundReason.damaged;
      case 'other':
        return RefundReason.other;
      default:
        throw ArgumentError('Invalid RefundReason value: $value');
    }
  }

  /// Nullable safe parsing
  static RefundReason? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
