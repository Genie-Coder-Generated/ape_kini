enum DeliveryOutcome { success, failed, rescheduled, returned }

extension DeliveryOutcomeX on DeliveryOutcome {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case DeliveryOutcome.success:
        return 'success';
      case DeliveryOutcome.failed:
        return 'failed';
      case DeliveryOutcome.rescheduled:
        return 'rescheduled';
      case DeliveryOutcome.returned:
        return 'returned';
    }
  }

  /// Parse from string
  static DeliveryOutcome fromRaw(String value) {
    switch (value) {
      case 'success':
        return DeliveryOutcome.success;
      case 'failed':
        return DeliveryOutcome.failed;
      case 'rescheduled':
        return DeliveryOutcome.rescheduled;
      case 'returned':
        return DeliveryOutcome.returned;
      default:
        throw ArgumentError('Invalid DeliveryOutcome value: $value');
    }
  }

  /// Nullable safe parsing
  static DeliveryOutcome? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
