import 'package:equatable/equatable.dart';

class DocumentListQuery extends Equatable {
  final String? riderId;

  const DocumentListQuery({
    this.riderId,
  });

  @override
  List<Object?> get props => [
        riderId,
      ];
}
