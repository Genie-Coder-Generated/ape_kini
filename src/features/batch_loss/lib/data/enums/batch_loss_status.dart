enum BatchLossStatus { reported, approved, rejected }

extension BatchLossStatusX on BatchLossStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case BatchLossStatus.reported:
        return 'reported';
      case BatchLossStatus.approved:
        return 'approved';
      case BatchLossStatus.rejected:
        return 'rejected';
    }
  }

  /// Parse from string
  static BatchLossStatus fromRaw(String value) {
    switch (value) {
      case 'reported':
        return BatchLossStatus.reported;
      case 'approved':
        return BatchLossStatus.approved;
      case 'rejected':
        return BatchLossStatus.rejected;
      default:
        throw ArgumentError('Invalid BatchLossStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static BatchLossStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
