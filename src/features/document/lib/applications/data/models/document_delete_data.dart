import 'package:equatable/equatable.dart';

class DocumentDeleteData extends Equatable {
  final String documentId;

  final String riderId;
  final String? imgUrl;

  const DocumentDeleteData(
      {required this.documentId, required this.riderId, this.imgUrl});

  @override
  List<Object?> get props => [documentId, riderId, imgUrl];
}
