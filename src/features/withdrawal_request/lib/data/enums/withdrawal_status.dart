enum WithdrawalStatus { pending, processing, completed, rejected }

extension WithdrawalStatusX on WithdrawalStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case WithdrawalStatus.pending:
        return 'pending';
      case WithdrawalStatus.processing:
        return 'processing';
      case WithdrawalStatus.completed:
        return 'completed';
      case WithdrawalStatus.rejected:
        return 'rejected';
    }
  }

  /// Parse from string
  static WithdrawalStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return WithdrawalStatus.pending;
      case 'processing':
        return WithdrawalStatus.processing;
      case 'completed':
        return WithdrawalStatus.completed;
      case 'rejected':
        return WithdrawalStatus.rejected;
      default:
        throw ArgumentError('Invalid WithdrawalStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static WithdrawalStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
