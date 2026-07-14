import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:issue/domain/entities/issue_entity.dart';

class IssueImageData extends Equatable {
  final String? issueId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const IssueImageData({
    this.issueId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [issueId, pickedFile, onProgress];
}
