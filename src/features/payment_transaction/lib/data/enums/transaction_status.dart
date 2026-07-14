enum TransactionStatus { pending, success, failed, refunded, disputed }

extension TransactionStatusX on TransactionStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case TransactionStatus.pending:
        return 'pending';
      case TransactionStatus.success:
        return 'success';
      case TransactionStatus.failed:
        return 'failed';
      case TransactionStatus.refunded:
        return 'refunded';
      case TransactionStatus.disputed:
        return 'disputed';
    }
  }

  /// Parse from string
  static TransactionStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return TransactionStatus.pending;
      case 'success':
        return TransactionStatus.success;
      case 'failed':
        return TransactionStatus.failed;
      case 'refunded':
        return TransactionStatus.refunded;
      case 'disputed':
        return TransactionStatus.disputed;
      default:
        throw ArgumentError('Invalid TransactionStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static TransactionStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
