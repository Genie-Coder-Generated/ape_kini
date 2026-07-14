enum VerificationStatus { notRequired, pending, verified, rejected }

extension VerificationStatusX on VerificationStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case VerificationStatus.notRequired:
        return 'notRequired';
      case VerificationStatus.pending:
        return 'pending';
      case VerificationStatus.verified:
        return 'verified';
      case VerificationStatus.rejected:
        return 'rejected';
    }
  }

  /// Parse from string
  static VerificationStatus fromRaw(String value) {
    switch (value) {
      case 'notRequired':
        return VerificationStatus.notRequired;
      case 'pending':
        return VerificationStatus.pending;
      case 'verified':
        return VerificationStatus.verified;
      case 'rejected':
        return VerificationStatus.rejected;
      default:
        throw ArgumentError('Invalid VerificationStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static VerificationStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
