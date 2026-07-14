import 'package:cross_file/cross_file.dart';
import 'package:issue/applications/data/models/issue_delete_image.dart';
import 'package:issue/applications/data/models/issue_image_data.dart';

import 'package:issue/applications/data/models/issue_delete_data.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';
import 'package:issue/domain/entities/issue_entity.dart';

abstract class IIssueDataBuilder {
  /// Builds form data for saving or updating
  IssueFormData? buildFormData({
    required IssueEntity? issueEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  IssueDeleteData? buildDeleteData({
    required String? issueId,
    String? imgUrl,
  });

  /// Builds image upload request data
  IssueImageData? buildImageData({
    required String? issueId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  IssueDeleteImage? buildDeleteImage({
    required String? issueId,
    String? imgUrl,
  });
}
