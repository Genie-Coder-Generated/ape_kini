class IssueFireStoragePathConst {
  static String issueCollection = 'issues';

  static String issueById({required String issueId}) =>
      '$issueCollection/$issueId';
}
