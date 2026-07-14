enum NotificationType { order, payment, system, promotion, alert }

extension NotificationTypeX on NotificationType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case NotificationType.order:
        return 'order';
      case NotificationType.payment:
        return 'payment';
      case NotificationType.system:
        return 'system';
      case NotificationType.promotion:
        return 'promotion';
      case NotificationType.alert:
        return 'alert';
    }
  }

  /// Parse from string
  static NotificationType fromRaw(String value) {
    switch (value) {
      case 'order':
        return NotificationType.order;
      case 'payment':
        return NotificationType.payment;
      case 'system':
        return NotificationType.system;
      case 'promotion':
        return NotificationType.promotion;
      case 'alert':
        return NotificationType.alert;
      default:
        throw ArgumentError('Invalid NotificationType value: $value');
    }
  }

  /// Nullable safe parsing
  static NotificationType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
