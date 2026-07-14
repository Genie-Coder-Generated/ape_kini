import 'package:equatable/equatable.dart';

class IssueDeleteImage extends Equatable {
  final String? issueId;

  final String? imgUrl;

  const IssueDeleteImage({this.issueId, this.imgUrl});

  @override
  List<Object?> get props => [issueId, imgUrl];
}
