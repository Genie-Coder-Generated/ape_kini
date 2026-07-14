enum WorkingStatus { available, busy, offDuty, onLeave }

extension WorkingStatusX on WorkingStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case WorkingStatus.available:
        return 'available';
      case WorkingStatus.busy:
        return 'busy';
      case WorkingStatus.offDuty:
        return 'offDuty';
      case WorkingStatus.onLeave:
        return 'onLeave';
    }
  }

  /// Parse from string
  static WorkingStatus fromRaw(String value) {
    switch (value) {
      case 'available':
        return WorkingStatus.available;
      case 'busy':
        return WorkingStatus.busy;
      case 'offDuty':
        return WorkingStatus.offDuty;
      case 'onLeave':
        return WorkingStatus.onLeave;
      default:
        throw ArgumentError('Invalid WorkingStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static WorkingStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
