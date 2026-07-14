enum EarningStatus { pending, processed, paid }

extension EarningStatusX on EarningStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case EarningStatus.pending:
        return 'pending';
      case EarningStatus.processed:
        return 'processed';
      case EarningStatus.paid:
        return 'paid';
    }
  }

  /// Parse from string
  static EarningStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return EarningStatus.pending;
      case 'processed':
        return EarningStatus.processed;
      case 'paid':
        return EarningStatus.paid;
      default:
        throw ArgumentError('Invalid EarningStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static EarningStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
