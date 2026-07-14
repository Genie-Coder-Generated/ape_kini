enum IssuePriority { low, medium, high, critical }

extension IssuePriorityX on IssuePriority {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case IssuePriority.low:
        return 'low';
      case IssuePriority.medium:
        return 'medium';
      case IssuePriority.high:
        return 'high';
      case IssuePriority.critical:
        return 'critical';
    }
  }

  /// Parse from string
  static IssuePriority fromRaw(String value) {
    switch (value) {
      case 'low':
        return IssuePriority.low;
      case 'medium':
        return IssuePriority.medium;
      case 'high':
        return IssuePriority.high;
      case 'critical':
        return IssuePriority.critical;
      default:
        throw ArgumentError('Invalid IssuePriority value: $value');
    }
  }

  /// Nullable safe parsing
  static IssuePriority? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
