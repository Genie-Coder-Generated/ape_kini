import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_list_query.dart';
import 'package:withdrawal_request/withdrawal_request.dart';

// ----- WithdrawalRequest List Cubit state ------
part 'withdrawal_request_list_state.dart';

// WithdrawalRequest List Cubit
class WithdrawalRequestListCubit extends Cubit<WithdrawalRequestListState> {
  WithdrawalRequestListCubit({required this.getStreamAllWithdrawalRequests})
      : super(WithdrawalRequestListInitial());

  final GetStreamAllWithdrawalRequests getStreamAllWithdrawalRequests;

  // -------- Load Stream WithdrawalRequest List --------
  void loadAllWithdrawalRequests() {
    debugPrint('WithdrawalRequestCubit | loadAllWithdrawalRequests | ');
    getStreamAllWithdrawalRequests.loadStreamData(
      params: WithdrawalRequestListQuery(),
      onLoading: () => emit(WithdrawalRequestListLoading()),
      onEmpty: () => emit(WithdrawalRequestListEmpty()),
      onSuccess: (withdrawalRequestList) => emit(WithdrawalRequestListLoaded(
          withdrawalRequestList: withdrawalRequestList)),
      onFailed: (message) =>
          emit(WithdrawalRequestListLoadingFailed(message: message)),
    );
  }
}
