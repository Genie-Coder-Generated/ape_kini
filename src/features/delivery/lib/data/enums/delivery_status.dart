enum DeliveryStatus {
  pending,
  assigned,
  pickedUp,
  inTransit,
  delivered,
  failed,
  cancelled
}

extension DeliveryStatusX on DeliveryStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case DeliveryStatus.pending:
        return 'pending';
      case DeliveryStatus.assigned:
        return 'assigned';
      case DeliveryStatus.pickedUp:
        return 'pickedUp';
      case DeliveryStatus.inTransit:
        return 'inTransit';
      case DeliveryStatus.delivered:
        return 'delivered';
      case DeliveryStatus.failed:
        return 'failed';
      case DeliveryStatus.cancelled:
        return 'cancelled';
    }
  }

  /// Parse from string
  static DeliveryStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return DeliveryStatus.pending;
      case 'assigned':
        return DeliveryStatus.assigned;
      case 'pickedUp':
        return DeliveryStatus.pickedUp;
      case 'inTransit':
        return DeliveryStatus.inTransit;
      case 'delivered':
        return DeliveryStatus.delivered;
      case 'failed':
        return DeliveryStatus.failed;
      case 'cancelled':
        return DeliveryStatus.cancelled;
      default:
        throw ArgumentError('Invalid DeliveryStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static DeliveryStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
