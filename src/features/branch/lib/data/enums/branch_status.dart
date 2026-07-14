enum BranchStatus { active, inactive, underMaintenance, closed }

extension BranchStatusX on BranchStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case BranchStatus.active:
        return 'active';
      case BranchStatus.inactive:
        return 'inactive';
      case BranchStatus.underMaintenance:
        return 'underMaintenance';
      case BranchStatus.closed:
        return 'closed';
    }
  }

  /// Parse from string
  static BranchStatus fromRaw(String value) {
    switch (value) {
      case 'active':
        return BranchStatus.active;
      case 'inactive':
        return BranchStatus.inactive;
      case 'underMaintenance':
        return BranchStatus.underMaintenance;
      case 'closed':
        return BranchStatus.closed;
      default:
        throw ArgumentError('Invalid BranchStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static BranchStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
