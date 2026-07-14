enum PaymentStatus { unpaid, paid, due, partialDue, overdue, cancelled }

extension PaymentStatusX on PaymentStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case PaymentStatus.unpaid:
        return 'unpaid';
      case PaymentStatus.paid:
        return 'paid';
      case PaymentStatus.due:
        return 'due';
      case PaymentStatus.partialDue:
        return 'partialDue';
      case PaymentStatus.overdue:
        return 'overdue';
      case PaymentStatus.cancelled:
        return 'cancelled';
    }
  }

  /// Parse from string
  static PaymentStatus fromRaw(String value) {
    switch (value) {
      case 'unpaid':
        return PaymentStatus.unpaid;
      case 'paid':
        return PaymentStatus.paid;
      case 'due':
        return PaymentStatus.due;
      case 'partialDue':
        return PaymentStatus.partialDue;
      case 'overdue':
        return PaymentStatus.overdue;
      case 'cancelled':
        return PaymentStatus.cancelled;
      default:
        throw ArgumentError('Invalid PaymentStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static PaymentStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
