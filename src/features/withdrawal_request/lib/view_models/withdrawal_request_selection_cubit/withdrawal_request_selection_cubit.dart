import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:withdrawal_request/constants/withdrawal_request_router_path_const.dart';

// WithdrawalRequest selection state class
part 'withdrawal_request_selection_state.dart';

// Start WithdrawalRequest Selection Cubit from here
class WithdrawalRequestSelectionCubit
    extends Cubit<WithdrawalRequestSelectionState> implements Disposable {
  WithdrawalRequestSelectionCubit() : super(WithdrawalRequestSelectInitial());

  void selectWithdrawalRequest(
      {required WithdrawalRequestEntity withdrawalRequestEntity}) {
    debugPrint(
        'SelectWithdrawalRequestCubit | selectWithdrawalRequest | ${withdrawalRequestEntity.toString()}');
    emit(WithdrawalRequestSelected(withdrawalRequestEntity));
  }

  void unSelectWithdrawalRequest() => emit(WithdrawalRequestUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
