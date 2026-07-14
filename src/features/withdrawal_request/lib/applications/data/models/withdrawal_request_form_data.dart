import 'package:equatable/equatable.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';

class WithdrawalRequestFormData extends Equatable {
  final WithdrawalRequestEntity withdrawalRequestEntity;

  const WithdrawalRequestFormData({
    required this.withdrawalRequestEntity,
  });

  @override
  List<Object?> get props => [
        withdrawalRequestEntity,
      ];
}
