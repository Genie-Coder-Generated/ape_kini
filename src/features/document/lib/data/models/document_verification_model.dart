import 'package:json_annotation/json_annotation.dart';
import 'package:document/domain/entities/document_verification_entity.dart';
// import 'package:document/document.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Document entity from json and to json
part 'document_verification_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DocumentVerificationModel extends DocumentVerificationEntity {
  const DocumentVerificationModel({
    super.verifiedAt,
    super.verifiedBy,
    super.notes,
  });

  factory DocumentVerificationModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentVerificationModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DocumentVerificationModelToJson(this);
}
