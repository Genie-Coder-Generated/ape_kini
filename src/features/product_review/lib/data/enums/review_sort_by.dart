enum ReviewSortBy { newest, highestRated, lowestRated, mostHelpful }

extension ReviewSortByX on ReviewSortBy {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ReviewSortBy.newest:
        return 'newest';
      case ReviewSortBy.highestRated:
        return 'highestRated';
      case ReviewSortBy.lowestRated:
        return 'lowestRated';
      case ReviewSortBy.mostHelpful:
        return 'mostHelpful';
    }
  }

  /// Parse from string
  static ReviewSortBy fromRaw(String value) {
    switch (value) {
      case 'newest':
        return ReviewSortBy.newest;
      case 'highestRated':
        return ReviewSortBy.highestRated;
      case 'lowestRated':
        return ReviewSortBy.lowestRated;
      case 'mostHelpful':
        return ReviewSortBy.mostHelpful;
      default:
        throw ArgumentError('Invalid ReviewSortBy value: $value');
    }
  }

  /// Nullable safe parsing
  static ReviewSortBy? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
