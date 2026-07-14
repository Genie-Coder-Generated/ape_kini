enum ReactionType { like, love, laugh, wow, sad, angry }

extension ReactionTypeX on ReactionType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ReactionType.like:
        return 'like';
      case ReactionType.love:
        return 'love';
      case ReactionType.laugh:
        return 'laugh';
      case ReactionType.wow:
        return 'wow';
      case ReactionType.sad:
        return 'sad';
      case ReactionType.angry:
        return 'angry';
    }
  }

  /// Parse from string
  static ReactionType fromRaw(String value) {
    switch (value) {
      case 'like':
        return ReactionType.like;
      case 'love':
        return ReactionType.love;
      case 'laugh':
        return ReactionType.laugh;
      case 'wow':
        return ReactionType.wow;
      case 'sad':
        return ReactionType.sad;
      case 'angry':
        return ReactionType.angry;
      default:
        throw ArgumentError('Invalid ReactionType value: $value');
    }
  }

  /// Nullable safe parsing
  static ReactionType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
