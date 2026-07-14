enum PaymentMethod { bkash, nagad, rocket, bank, cash, cashToAgent, card }

extension PaymentMethodX on PaymentMethod {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case PaymentMethod.bkash:
        return 'bkash';
      case PaymentMethod.nagad:
        return 'nagad';
      case PaymentMethod.rocket:
        return 'rocket';
      case PaymentMethod.bank:
        return 'bank';
      case PaymentMethod.cash:
        return 'cash';
      case PaymentMethod.cashToAgent:
        return 'cashToAgent';
      case PaymentMethod.card:
        return 'card';
    }
  }

  /// Parse from string
  static PaymentMethod fromRaw(String value) {
    switch (value) {
      case 'bkash':
        return PaymentMethod.bkash;
      case 'nagad':
        return PaymentMethod.nagad;
      case 'rocket':
        return PaymentMethod.rocket;
      case 'bank':
        return PaymentMethod.bank;
      case 'cash':
        return PaymentMethod.cash;
      case 'cashToAgent':
        return PaymentMethod.cashToAgent;
      case 'card':
        return PaymentMethod.card;
      default:
        throw ArgumentError('Invalid PaymentMethod value: $value');
    }
  }

  /// Nullable safe parsing
  static PaymentMethod? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
