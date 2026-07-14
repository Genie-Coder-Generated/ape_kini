import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:document/document.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Document entity from json and to json
part 'document_verification_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DocumentVerificationEntity extends Equatable {
  // todo! create your required fields

  final DateTime? verifiedAt;

  final ProfileEntity? verifiedBy;

  final String? notes;

  const DocumentVerificationEntity({
    this.verifiedAt,
    this.verifiedBy,
    this.notes,
  });

  DocumentVerificationEntity copyWith({
    DateTime? verifiedAt,
    ProfileEntity? verifiedBy,
    String? notes,
  }) {
    return DocumentVerificationEntity(
      verifiedAt: verifiedAt ?? this.verifiedAt,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      notes: notes ?? this.notes,
    );
  }

  factory DocumentVerificationEntity.fromJson(Map<String, dynamic> json) =>
      _$DocumentVerificationEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentVerificationEntityToJson(this);

  @override
  List<Object?> get props => [
        verifiedAt,
        verifiedBy,
        notes,
      ];
}
