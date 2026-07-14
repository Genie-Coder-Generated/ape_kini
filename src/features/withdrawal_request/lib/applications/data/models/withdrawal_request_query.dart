import 'package:equatable/equatable.dart';

class WithdrawalRequestQuery extends Equatable {
  final String? withdrawalRequestId;

  const WithdrawalRequestQuery({
    this.withdrawalRequestId,
  });

  @override
  List<Object?> get props => [
        withdrawalRequestId,
      ];
}
