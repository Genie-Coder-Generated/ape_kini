import 'package:equatable/equatable.dart';

class IssueDeleteData extends Equatable {
  final String issueId;

  final String? imgUrl;

  const IssueDeleteData({required this.issueId, this.imgUrl});

  @override
  List<Object?> get props => [issueId, imgUrl];
}
