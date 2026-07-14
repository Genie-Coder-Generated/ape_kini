enum WithdrawalMethod { bankTransfer, bkash, nagad, rocket, cash }

extension WithdrawalMethodX on WithdrawalMethod {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case WithdrawalMethod.bankTransfer:
        return 'bankTransfer';
      case WithdrawalMethod.bkash:
        return 'bkash';
      case WithdrawalMethod.nagad:
        return 'nagad';
      case WithdrawalMethod.rocket:
        return 'rocket';
      case WithdrawalMethod.cash:
        return 'cash';
    }
  }

  /// Parse from string
  static WithdrawalMethod fromRaw(String value) {
    switch (value) {
      case 'bankTransfer':
        return WithdrawalMethod.bankTransfer;
      case 'bkash':
        return WithdrawalMethod.bkash;
      case 'nagad':
        return WithdrawalMethod.nagad;
      case 'rocket':
        return WithdrawalMethod.rocket;
      case 'cash':
        return WithdrawalMethod.cash;
      default:
        throw ArgumentError('Invalid WithdrawalMethod value: $value');
    }
  }

  /// Nullable safe parsing
  static WithdrawalMethod? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
