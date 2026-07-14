enum EmploymentStatus { active, onLeave, suspended, terminated }

extension EmploymentStatusX on EmploymentStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case EmploymentStatus.active:
        return 'active';
      case EmploymentStatus.onLeave:
        return 'onLeave';
      case EmploymentStatus.suspended:
        return 'suspended';
      case EmploymentStatus.terminated:
        return 'terminated';
    }
  }

  /// Parse from string
  static EmploymentStatus fromRaw(String value) {
    switch (value) {
      case 'active':
        return EmploymentStatus.active;
      case 'onLeave':
        return EmploymentStatus.onLeave;
      case 'suspended':
        return EmploymentStatus.suspended;
      case 'terminated':
        return EmploymentStatus.terminated;
      default:
        throw ArgumentError('Invalid EmploymentStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static EmploymentStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
