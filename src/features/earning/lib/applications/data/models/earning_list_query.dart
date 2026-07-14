import 'package:equatable/equatable.dart';

class EarningListQuery extends Equatable {
  final String? riderId;

  const EarningListQuery({
    this.riderId,
  });

  @override
  List<Object?> get props => [
        riderId,
      ];
}
