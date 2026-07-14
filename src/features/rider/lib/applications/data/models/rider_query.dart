import 'package:equatable/equatable.dart';

class RiderQuery extends Equatable {
  final String? riderId;

  const RiderQuery({
    this.riderId,
  });

  @override
  List<Object?> get props => [
        riderId,
      ];
}
