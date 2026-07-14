import 'package:message/data/models/media_payload_model.dart';
import 'package:message/domain/entities/media_payload_entity.dart';

extension MediaPayloadModelToEntity on MediaPayloadModel {
  MediaPayloadEntity toEntity() {
    return MediaPayloadEntity(
        url: url, fileSize: fileSize, fileName: fileName, mimeType: mimeType);
  }
}

extension MediaPayloadEntityToModel on MediaPayloadEntity {
  MediaPayloadModel toModel() {
    return MediaPayloadModel(
        url: url, fileSize: fileSize, fileName: fileName, mimeType: mimeType);
  }
}
