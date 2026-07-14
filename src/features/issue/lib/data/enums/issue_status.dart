enum IssueStatus { open, inProgress, resolved, closed }

extension IssueStatusX on IssueStatus {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case IssueStatus.open:
        return 'open';
      case IssueStatus.inProgress:
        return 'inProgress';
      case IssueStatus.resolved:
        return 'resolved';
      case IssueStatus.closed:
        return 'closed';
    }
  }

  /// Parse from string
  static IssueStatus fromRaw(String value) {
    switch (value) {
      case 'open':
        return IssueStatus.open;
      case 'inProgress':
        return IssueStatus.inProgress;
      case 'resolved':
        return IssueStatus.resolved;
      case 'closed':
        return IssueStatus.closed;
      default:
        throw ArgumentError('Invalid IssueStatus value: $value');
    }
  }

  /// Nullable safe parsing
  static IssueStatus? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
