enum ShiftStatus { scheduled, inProgress, completed, cancelled, missed }

extension ShiftStatusX on ShiftStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ShiftStatus.scheduled:
        return 'scheduled';
      case ShiftStatus.inProgress:
        return 'inProgress';
      case ShiftStatus.completed:
        return 'completed';
      case ShiftStatus.cancelled:
        return 'cancelled';
      case ShiftStatus.missed:
        return 'missed';
    }
  }

  /// Parse from string
  static ShiftStatus fromRaw(String value) {
    switch (value) {
      case 'scheduled':
        return ShiftStatus.scheduled;
      case 'inProgress':
        return ShiftStatus.inProgress;
      case 'completed':
        return ShiftStatus.completed;
      case 'cancelled':
        return ShiftStatus.cancelled;
      case 'missed':
        return ShiftStatus.missed;
      default:
        throw ArgumentError('Invalid ShiftStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static ShiftStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
