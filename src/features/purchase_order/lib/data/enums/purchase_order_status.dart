enum PurchaseOrderStatus {
  draft,
  sent,
  confirmed,
  partiallyReceived,
  fullyReceived,
  cancelled
}

extension PurchaseOrderStatusX on PurchaseOrderStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case PurchaseOrderStatus.draft:
        return 'draft';
      case PurchaseOrderStatus.sent:
        return 'sent';
      case PurchaseOrderStatus.confirmed:
        return 'confirmed';
      case PurchaseOrderStatus.partiallyReceived:
        return 'partiallyReceived';
      case PurchaseOrderStatus.fullyReceived:
        return 'fullyReceived';
      case PurchaseOrderStatus.cancelled:
        return 'cancelled';
    }
  }

  /// Parse from string
  static PurchaseOrderStatus fromRaw(String value) {
    switch (value) {
      case 'draft':
        return PurchaseOrderStatus.draft;
      case 'sent':
        return PurchaseOrderStatus.sent;
      case 'confirmed':
        return PurchaseOrderStatus.confirmed;
      case 'partiallyReceived':
        return PurchaseOrderStatus.partiallyReceived;
      case 'fullyReceived':
        return PurchaseOrderStatus.fullyReceived;
      case 'cancelled':
        return PurchaseOrderStatus.cancelled;
      default:
        throw ArgumentError('Invalid PurchaseOrderStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static PurchaseOrderStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
