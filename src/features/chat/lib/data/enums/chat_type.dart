enum ChatType { direct, group, support, marketplace, system }

extension ChatTypeX on ChatType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ChatType.direct:
        return 'direct';
      case ChatType.group:
        return 'group';
      case ChatType.support:
        return 'support';
      case ChatType.marketplace:
        return 'marketplace';
      case ChatType.system:
        return 'system';
    }
  }

  /// Parse from string
  static ChatType fromRaw(String value) {
    switch (value) {
      case 'direct':
        return ChatType.direct;
      case 'group':
        return ChatType.group;
      case 'support':
        return ChatType.support;
      case 'marketplace':
        return ChatType.marketplace;
      case 'system':
        return ChatType.system;
      default:
        throw ArgumentError('Invalid ChatType value: $value');
    }
  }

  /// Nullable safe parsing
  static ChatType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
