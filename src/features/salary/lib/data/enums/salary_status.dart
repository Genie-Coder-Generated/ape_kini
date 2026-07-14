enum SalaryStatus { pending, processed, paid }

extension SalaryStatusX on SalaryStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case SalaryStatus.pending:
        return 'pending';
      case SalaryStatus.processed:
        return 'processed';
      case SalaryStatus.paid:
        return 'paid';
    }
  }

  /// Parse from string
  static SalaryStatus fromRaw(String value) {
    switch (value) {
      case 'pending':
        return SalaryStatus.pending;
      case 'processed':
        return SalaryStatus.processed;
      case 'paid':
        return SalaryStatus.paid;
      default:
        throw ArgumentError('Invalid SalaryStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static SalaryStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
