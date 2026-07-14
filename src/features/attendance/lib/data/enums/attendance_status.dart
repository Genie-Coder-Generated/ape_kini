enum AttendanceStatus { present, absent, late, halfDay, onLeave }

extension AttendanceStatusX on AttendanceStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case AttendanceStatus.present:
        return 'present';
      case AttendanceStatus.absent:
        return 'absent';
      case AttendanceStatus.late:
        return 'late';
      case AttendanceStatus.halfDay:
        return 'halfDay';
      case AttendanceStatus.onLeave:
        return 'onLeave';
    }
  }

  /// Parse from string
  static AttendanceStatus fromRaw(String value) {
    switch (value) {
      case 'present':
        return AttendanceStatus.present;
      case 'absent':
        return AttendanceStatus.absent;
      case 'late':
        return AttendanceStatus.late;
      case 'halfDay':
        return AttendanceStatus.halfDay;
      case 'onLeave':
        return AttendanceStatus.onLeave;
      default:
        throw ArgumentError('Invalid AttendanceStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static AttendanceStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
