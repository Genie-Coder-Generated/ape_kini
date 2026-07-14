enum TicketStatus { open, inProgress, waitingForCustomer, resolved, closed }

extension TicketStatusX on TicketStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case TicketStatus.open:
        return 'open';
      case TicketStatus.inProgress:
        return 'inProgress';
      case TicketStatus.waitingForCustomer:
        return 'waitingForCustomer';
      case TicketStatus.resolved:
        return 'resolved';
      case TicketStatus.closed:
        return 'closed';
    }
  }

  /// Parse from string
  static TicketStatus fromRaw(String value) {
    switch (value) {
      case 'open':
        return TicketStatus.open;
      case 'inProgress':
        return TicketStatus.inProgress;
      case 'waitingForCustomer':
        return TicketStatus.waitingForCustomer;
      case 'resolved':
        return TicketStatus.resolved;
      case 'closed':
        return TicketStatus.closed;
      default:
        throw ArgumentError('Invalid TicketStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static TicketStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
