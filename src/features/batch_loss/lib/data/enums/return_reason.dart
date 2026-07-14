enum ReturnReason { defective, wrongItem, notAsDescribed, changedMind, other }

extension ReturnReasonX on ReturnReason {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ReturnReason.defective:
        return 'defective';
      case ReturnReason.wrongItem:
        return 'wrongItem';
      case ReturnReason.notAsDescribed:
        return 'notAsDescribed';
      case ReturnReason.changedMind:
        return 'changedMind';
      case ReturnReason.other:
        return 'other';
    }
  }

  /// Parse from string
  static ReturnReason fromRaw(String value) {
    switch (value) {
      case 'defective':
        return ReturnReason.defective;
      case 'wrongItem':
        return ReturnReason.wrongItem;
      case 'notAsDescribed':
        return ReturnReason.notAsDescribed;
      case 'changedMind':
        return ReturnReason.changedMind;
      case 'other':
        return ReturnReason.other;
      default:
        throw ArgumentError('Invalid ReturnReason value: $value');
    }
  }

  /// Nullable safe parsing
  static ReturnReason? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
