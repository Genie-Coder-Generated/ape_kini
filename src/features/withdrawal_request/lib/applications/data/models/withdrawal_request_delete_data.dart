import 'package:equatable/equatable.dart';

class WithdrawalRequestDeleteData extends Equatable {
  final String withdrawalRequestId;

  final String? imgUrl;

  const WithdrawalRequestDeleteData(
      {required this.withdrawalRequestId, this.imgUrl});

  @override
  List<Object?> get props => [withdrawalRequestId, imgUrl];
}
