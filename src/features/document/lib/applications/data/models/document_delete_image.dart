import 'package:equatable/equatable.dart';

class DocumentDeleteImage extends Equatable {
  final String? documentId;

  final String riderId;

  final String? imgUrl;

  const DocumentDeleteImage(
      {this.documentId, required this.riderId, this.imgUrl});

  @override
  List<Object?> get props => [documentId, riderId, imgUrl];
}
