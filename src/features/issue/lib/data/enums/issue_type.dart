enum IssueType { bug, featureRequest, complaint, inquiry, report }

extension IssueTypeX on IssueType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case IssueType.bug:
        return 'bug';
      case IssueType.featureRequest:
        return 'featureRequest';
      case IssueType.complaint:
        return 'complaint';
      case IssueType.inquiry:
        return 'inquiry';
      case IssueType.report:
        return 'report';
    }
  }

  /// Parse from string
  static IssueType fromRaw(String value) {
    switch (value) {
      case 'bug':
        return IssueType.bug;
      case 'featureRequest':
        return IssueType.featureRequest;
      case 'complaint':
        return IssueType.complaint;
      case 'inquiry':
        return IssueType.inquiry;
      case 'report':
        return IssueType.report;
      default:
        throw ArgumentError('Invalid IssueType value: $value');
    }
  }

  /// Nullable safe parsing
  static IssueType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
