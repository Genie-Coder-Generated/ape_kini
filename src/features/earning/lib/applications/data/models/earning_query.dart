import 'package:equatable/equatable.dart';

class EarningQuery extends Equatable {
  final String? earningId;

  final String? riderId;

  const EarningQuery({
    this.earningId,
    this.riderId,
  });

  @override
  List<Object?> get props => [
        earningId,
        riderId,
      ];
}
