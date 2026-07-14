import 'package:equatable/equatable.dart';
import 'package:issue/domain/entities/issue_entity.dart';

import 'package:cross_file/cross_file.dart';

class IssueFormData extends Equatable {
  final IssueEntity issueEntity;

  final XFile? pickedFile;

  const IssueFormData({
    required this.issueEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [issueEntity, pickedFile];
}
