enum PaymentGateway { sslcommerz, stripe, bkashDirect, nagadDirect, manual }

extension PaymentGatewayX on PaymentGateway {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case PaymentGateway.sslcommerz:
        return 'sslcommerz';
      case PaymentGateway.stripe:
        return 'stripe';
      case PaymentGateway.bkashDirect:
        return 'bkashDirect';
      case PaymentGateway.nagadDirect:
        return 'nagadDirect';
      case PaymentGateway.manual:
        return 'manual';
    }
  }

  /// Parse from string
  static PaymentGateway fromRaw(String value) {
    switch (value) {
      case 'sslcommerz':
        return PaymentGateway.sslcommerz;
      case 'stripe':
        return PaymentGateway.stripe;
      case 'bkashDirect':
        return PaymentGateway.bkashDirect;
      case 'nagadDirect':
        return PaymentGateway.nagadDirect;
      case 'manual':
        return PaymentGateway.manual;
      default:
        throw ArgumentError('Invalid PaymentGateway value: $value');
    }
  }

  /// Nullable safe parsing
  static PaymentGateway? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
