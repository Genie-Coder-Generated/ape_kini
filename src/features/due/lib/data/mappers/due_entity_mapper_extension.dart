import 'package:due/data/models/due_model.dart';
import 'package:due/domain/entities/due_entity.dart';

extension DueModelToEntity on DueModel {
  DueEntity toEntity() {
    return DueEntity(
        id: id,
        imgUrl: imgUrl,
        details: details,
        amount: amount,
        createdAt: createdAt,
        updatedAt: updatedAt,
        createdBy: createdBy);
  }
}

extension DueEntityToModel on DueEntity {
  DueModel toModel() {
    return DueModel(
        id: id,
        imgUrl: imgUrl,
        details: details,
        amount: amount,
        createdAt: createdAt,
        updatedAt: updatedAt,
        createdBy: createdBy);
  }
}
