enum MessageDeliveryStatus { sending, sent, delivered, seen, failed }

extension MessageDeliveryStatusX on MessageDeliveryStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case MessageDeliveryStatus.sending:
        return 'sending';
      case MessageDeliveryStatus.sent:
        return 'sent';
      case MessageDeliveryStatus.delivered:
        return 'delivered';
      case MessageDeliveryStatus.seen:
        return 'seen';
      case MessageDeliveryStatus.failed:
        return 'failed';
    }
  }

  /// Parse from string
  static MessageDeliveryStatus fromRaw(String value) {
    switch (value) {
      case 'sending':
        return MessageDeliveryStatus.sending;
      case 'sent':
        return MessageDeliveryStatus.sent;
      case 'delivered':
        return MessageDeliveryStatus.delivered;
      case 'seen':
        return MessageDeliveryStatus.seen;
      case 'failed':
        return MessageDeliveryStatus.failed;
      default:
        throw ArgumentError('Invalid MessageDeliveryStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static MessageDeliveryStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
