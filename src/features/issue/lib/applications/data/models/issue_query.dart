import 'package:equatable/equatable.dart';

class IssueQuery extends Equatable {
  final String? issueId;

  const IssueQuery({
    this.issueId,
  });

  @override
  List<Object?> get props => [
        issueId,
      ];
}
