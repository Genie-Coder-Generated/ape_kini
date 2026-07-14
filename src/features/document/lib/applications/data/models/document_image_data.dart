import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:document/domain/entities/document_entity.dart';

class DocumentImageData extends Equatable {
  final String? documentId;
  final String riderId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const DocumentImageData({
    this.documentId,
    required this.riderId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [documentId, riderId, pickedFile, onProgress];
}
