enum InvoiceStatus { draft, sent, paid, overdue, cancelled }

extension InvoiceStatusX on InvoiceStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case InvoiceStatus.draft:
        return 'draft';
      case InvoiceStatus.sent:
        return 'sent';
      case InvoiceStatus.paid:
        return 'paid';
      case InvoiceStatus.overdue:
        return 'overdue';
      case InvoiceStatus.cancelled:
        return 'cancelled';
    }
  }

  /// Parse from string
  static InvoiceStatus fromRaw(String value) {
    switch (value) {
      case 'draft':
        return InvoiceStatus.draft;
      case 'sent':
        return InvoiceStatus.sent;
      case 'paid':
        return InvoiceStatus.paid;
      case 'overdue':
        return InvoiceStatus.overdue;
      case 'cancelled':
        return InvoiceStatus.cancelled;
      default:
        throw ArgumentError('Invalid InvoiceStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static InvoiceStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
