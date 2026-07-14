enum ChatRole { member, admin, moderator, owner, supportAgent }

extension ChatRoleX on ChatRole {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case ChatRole.member:
        return 'member';
      case ChatRole.admin:
        return 'admin';
      case ChatRole.moderator:
        return 'moderator';
      case ChatRole.owner:
        return 'owner';
      case ChatRole.supportAgent:
        return 'supportAgent';
    }
  }

  /// Parse from string
  static ChatRole fromRaw(String value) {
    switch (value) {
      case 'member':
        return ChatRole.member;
      case 'admin':
        return ChatRole.admin;
      case 'moderator':
        return ChatRole.moderator;
      case 'owner':
        return ChatRole.owner;
      case 'supportAgent':
        return ChatRole.supportAgent;
      default:
        throw ArgumentError('Invalid ChatRole value: $value');
    }
  }

  /// Nullable safe parsing
  static ChatRole? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
