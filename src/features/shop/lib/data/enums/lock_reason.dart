enum LockReason { overduePayment, policyViolation, fraudSuspected }

extension LockReasonX on LockReason {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case LockReason.overduePayment:
        return 'overduePayment';
      case LockReason.policyViolation:
        return 'policyViolation';
      case LockReason.fraudSuspected:
        return 'fraudSuspected';
    }
  }

  /// Parse from string
  static LockReason fromRaw(String value) {
    switch (value) {
      case 'overduePayment':
        return LockReason.overduePayment;
      case 'policyViolation':
        return LockReason.policyViolation;
      case 'fraudSuspected':
        return LockReason.fraudSuspected;
      default:
        throw ArgumentError('Invalid LockReason value: $value');
    }
  }

  /// Nullable safe parsing
  static LockReason? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
