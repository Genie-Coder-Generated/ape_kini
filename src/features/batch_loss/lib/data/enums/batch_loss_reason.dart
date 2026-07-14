enum BatchLossReason { expired, damaged, stolen, lost, other }

extension BatchLossReasonX on BatchLossReason {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case BatchLossReason.expired:
        return 'expired';
      case BatchLossReason.damaged:
        return 'damaged';
      case BatchLossReason.stolen:
        return 'stolen';
      case BatchLossReason.lost:
        return 'lost';
      case BatchLossReason.other:
        return 'other';
    }
  }

  /// Parse from string
  static BatchLossReason fromRaw(String value) {
    switch (value) {
      case 'expired':
        return BatchLossReason.expired;
      case 'damaged':
        return BatchLossReason.damaged;
      case 'stolen':
        return BatchLossReason.stolen;
      case 'lost':
        return BatchLossReason.lost;
      case 'other':
        return BatchLossReason.other;
      default:
        throw ArgumentError('Invalid BatchLossReason value: $value');
    }
  }

  /// Nullable safe parsing
  static BatchLossReason? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
