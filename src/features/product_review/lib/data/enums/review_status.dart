enum ReviewStatus { pending, approved, rejected }

extension ReviewStatusX on ReviewStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ReviewStatus.pending:
        return 'pending';
      case ReviewStatus.approved:
        return 'approved';
      case ReviewStatus.rejected:
        return 'rejected';
    }
  }

  /// Parse from string
  static ReviewStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return ReviewStatus.pending;
      case 'approved':
        return ReviewStatus.approved;
      case 'rejected':
        return ReviewStatus.rejected;
      default:
        throw ArgumentError('Invalid ReviewStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static ReviewStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
