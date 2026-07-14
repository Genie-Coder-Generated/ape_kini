enum AdjustmentReason {
  damaged,
  expired,
  lost,
  found,
  returned,
  stockCorrection,
  systemError
}

extension AdjustmentReasonX on AdjustmentReason {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case AdjustmentReason.damaged:
        return 'damaged';
      case AdjustmentReason.expired:
        return 'expired';
      case AdjustmentReason.lost:
        return 'lost';
      case AdjustmentReason.found:
        return 'found';
      case AdjustmentReason.returned:
        return 'returned';
      case AdjustmentReason.stockCorrection:
        return 'stockCorrection';
      case AdjustmentReason.systemError:
        return 'systemError';
    }
  }

  /// Parse from string
  static AdjustmentReason fromRaw(String value) {
    switch (value) {
      case 'damaged':
        return AdjustmentReason.damaged;
      case 'expired':
        return AdjustmentReason.expired;
      case 'lost':
        return AdjustmentReason.lost;
      case 'found':
        return AdjustmentReason.found;
      case 'returned':
        return AdjustmentReason.returned;
      case 'stockCorrection':
        return AdjustmentReason.stockCorrection;
      case 'systemError':
        return AdjustmentReason.systemError;
      default:
        throw ArgumentError('Invalid AdjustmentReason value: $value');
    }
  }

  /// Nullable safe parsing
  static AdjustmentReason? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
