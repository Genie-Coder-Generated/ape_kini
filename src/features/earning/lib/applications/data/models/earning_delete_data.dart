import 'package:equatable/equatable.dart';

class EarningDeleteData extends Equatable {
  final String earningId;

  final String riderId;
  final String? imgUrl;

  const EarningDeleteData(
      {required this.earningId, required this.riderId, this.imgUrl});

  @override
  List<Object?> get props => [earningId, riderId, imgUrl];
}
