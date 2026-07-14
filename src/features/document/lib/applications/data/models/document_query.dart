import 'package:equatable/equatable.dart';

class DocumentQuery extends Equatable {
  final String? documentId;

  final String? riderId;

  const DocumentQuery({
    this.documentId,
    this.riderId,
  });

  @override
  List<Object?> get props => [
        documentId,
        riderId,
      ];
}
