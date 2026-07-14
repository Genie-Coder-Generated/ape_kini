enum TicketCategory {
  orderIssue,
  paymentIssue,
  deliveryIssue,
  productIssue,
  accountIssue,
  generalInquiry
}

extension TicketCategoryX on TicketCategory {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case TicketCategory.orderIssue:
        return 'orderIssue';
      case TicketCategory.paymentIssue:
        return 'paymentIssue';
      case TicketCategory.deliveryIssue:
        return 'deliveryIssue';
      case TicketCategory.productIssue:
        return 'productIssue';
      case TicketCategory.accountIssue:
        return 'accountIssue';
      case TicketCategory.generalInquiry:
        return 'generalInquiry';
    }
  }

  /// Parse from string
  static TicketCategory fromRaw(String value) {
    switch (value) {
      case 'orderIssue':
        return TicketCategory.orderIssue;
      case 'paymentIssue':
        return TicketCategory.paymentIssue;
      case 'deliveryIssue':
        return TicketCategory.deliveryIssue;
      case 'productIssue':
        return TicketCategory.productIssue;
      case 'accountIssue':
        return TicketCategory.accountIssue;
      case 'generalInquiry':
        return TicketCategory.generalInquiry;
      default:
        throw ArgumentError('Invalid TicketCategory value: $value');
    }
  }

  /// Nullable safe parsing
  static TicketCategory? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
