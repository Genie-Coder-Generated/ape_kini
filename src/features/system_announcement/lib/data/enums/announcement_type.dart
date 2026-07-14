enum AnnouncementType { maintenance, feature, policy, promotion, urgent }

extension AnnouncementTypeX on AnnouncementType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case AnnouncementType.maintenance:
        return 'maintenance';
      case AnnouncementType.feature:
        return 'feature';
      case AnnouncementType.policy:
        return 'policy';
      case AnnouncementType.promotion:
        return 'promotion';
      case AnnouncementType.urgent:
        return 'urgent';
    }
  }

  /// Parse from string
  static AnnouncementType fromRaw(String value) {
    switch (value) {
      case 'maintenance':
        return AnnouncementType.maintenance;
      case 'feature':
        return AnnouncementType.feature;
      case 'policy':
        return AnnouncementType.policy;
      case 'promotion':
        return AnnouncementType.promotion;
      case 'urgent':
        return AnnouncementType.urgent;
      default:
        throw ArgumentError('Invalid AnnouncementType value: $value');
    }
  }

  /// Nullable safe parsing
  static AnnouncementType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
