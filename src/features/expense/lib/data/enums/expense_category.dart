enum ExpenseCategory { rent, utilities, salary, supplies, marketing, other }

extension ExpenseCategoryX on ExpenseCategory {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ExpenseCategory.rent:
        return 'rent';
      case ExpenseCategory.utilities:
        return 'utilities';
      case ExpenseCategory.salary:
        return 'salary';
      case ExpenseCategory.supplies:
        return 'supplies';
      case ExpenseCategory.marketing:
        return 'marketing';
      case ExpenseCategory.other:
        return 'other';
    }
  }

  /// Parse from string
  static ExpenseCategory fromRaw(String value) {
    switch (value) {
      case 'rent':
        return ExpenseCategory.rent;
      case 'utilities':
        return ExpenseCategory.utilities;
      case 'salary':
        return ExpenseCategory.salary;
      case 'supplies':
        return ExpenseCategory.supplies;
      case 'marketing':
        return ExpenseCategory.marketing;
      case 'other':
        return ExpenseCategory.other;
      default:
        throw ArgumentError('Invalid ExpenseCategory value: $value');
    }
  }

  /// Nullable safe parsing
  static ExpenseCategory? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
