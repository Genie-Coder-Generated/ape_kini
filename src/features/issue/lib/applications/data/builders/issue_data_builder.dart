import 'package:cross_file/cross_file.dart';
import 'package:issue/applications/data/models/issue_delete_image.dart';
import 'package:issue/applications/data/models/issue_image_data.dart';

import 'package:issue/applications/data/models/issue_delete_data.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';
import 'package:issue/domain/entities/issue_entity.dart';

import 'i_builder/i_issue_data_builder.dart';

class IssueDataBuilder implements IIssueDataBuilder {
  const IssueDataBuilder();

  @override
  IssueFormData? buildFormData({
    required IssueEntity? issueEntity,
    XFile? pickedFile,
  }) {
    if (issueEntity == null) {
      return null;
    }

    return IssueFormData(
      issueEntity: issueEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  IssueDeleteData? buildDeleteData({
    required String? issueId,
    String? imgUrl,
  }) {
    if (issueId == null) {
      return null;
    }

    return IssueDeleteData(
      issueId: issueId,
      imgUrl: imgUrl,
    );
  }

  @override
  IssueImageData? buildImageData({
    required String? issueId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (issueId == null || pickedFile == null) {
      return null;
    }

    return IssueImageData(
      issueId: issueId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  IssueDeleteImage? buildDeleteImage({
    required String? issueId,
    String? imgUrl,
  }) {
    if (issueId == null) {
      return null;
    }

    return IssueDeleteImage(
      issueId: issueId,
      imgUrl: imgUrl,
    );
  }
}
