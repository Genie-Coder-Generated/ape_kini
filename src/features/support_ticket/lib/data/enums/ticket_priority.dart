enum TicketPriority { low, medium, high, urgent }

extension TicketPriorityX on TicketPriority {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case TicketPriority.low:
        return 'low';
      case TicketPriority.medium:
        return 'medium';
      case TicketPriority.high:
        return 'high';
      case TicketPriority.urgent:
        return 'urgent';
    }
  }

  /// Parse from string
  static TicketPriority fromRaw(String value) {
    switch (value) {
      case 'low':
        return TicketPriority.low;
      case 'medium':
        return TicketPriority.medium;
      case 'high':
        return TicketPriority.high;
      case 'urgent':
        return TicketPriority.urgent;
      default:
        throw ArgumentError('Invalid TicketPriority value: $value');
    }
  }

  /// Nullable safe parsing
  static TicketPriority? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
