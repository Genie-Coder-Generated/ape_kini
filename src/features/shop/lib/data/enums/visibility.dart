enum Visibility { public, hidden, adminOnly }

extension VisibilityX on Visibility {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case Visibility.public:
        return 'public';
      case Visibility.hidden:
        return 'hidden';
      case Visibility.adminOnly:
        return 'adminOnly';
    }
  }

  /// Parse from string
  static Visibility fromRaw(String value) {
    switch (value) {
      case 'public':
        return Visibility.public;
      case 'hidden':
        return Visibility.hidden;
      case 'adminOnly':
        return Visibility.adminOnly;
      default:
        throw ArgumentError('Invalid Visibility value: $value');
    }
  }

  /// Nullable safe parsing
  static Visibility? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
