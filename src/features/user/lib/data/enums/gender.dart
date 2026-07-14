enum Gender { male, female, others }

extension GenderX on Gender {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case Gender.male:
        return 'male';
      case Gender.female:
        return 'female';
      case Gender.others:
        return 'others';
    }
  }

  /// Parse from string
  static Gender fromRaw(String value) {
    switch (value) {
      case 'male':
        return Gender.male;
      case 'female':
        return Gender.female;
      case 'others':
        return Gender.others;
      default:
        throw ArgumentError('Invalid Gender value: $value');
    }
  }

  /// Nullable safe parsing
  static Gender? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
