import 'package:equatable/equatable.dart';
import 'package:document/domain/entities/document_entity.dart';

import 'package:cross_file/cross_file.dart';

class DocumentFormData extends Equatable {
  final DocumentEntity documentEntity;

  final String riderId;

  final XFile? pickedFile;

  const DocumentFormData({
    required this.documentEntity,
    required this.riderId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [documentEntity, riderId, pickedFile];
}
