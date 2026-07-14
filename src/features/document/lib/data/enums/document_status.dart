enum DocumentStatus { pending, verified, rejected, expired }

extension DocumentStatusX on DocumentStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case DocumentStatus.pending:
        return 'pending';
      case DocumentStatus.verified:
        return 'verified';
      case DocumentStatus.rejected:
        return 'rejected';
      case DocumentStatus.expired:
        return 'expired';
    }
  }

  /// Parse from string
  static DocumentStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return DocumentStatus.pending;
      case 'verified':
        return DocumentStatus.verified;
      case 'rejected':
        return DocumentStatus.rejected;
      case 'expired':
        return DocumentStatus.expired;
      default:
        throw ArgumentError('Invalid DocumentStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static DocumentStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
