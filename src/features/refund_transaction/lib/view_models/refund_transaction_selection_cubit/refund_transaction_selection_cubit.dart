import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:refund_transaction/constants/refund_transaction_router_path_const.dart';

// RefundTransaction selection state class
part 'refund_transaction_selection_state.dart';

// Start RefundTransaction Selection Cubit from here
class RefundTransactionSelectionCubit
    extends Cubit<RefundTransactionSelectionState> implements Disposable {
  RefundTransactionSelectionCubit() : super(RefundTransactionSelectInitial());

  void selectRefundTransaction(
      {required RefundTransactionEntity refundTransactionEntity}) {
    debugPrint(
        'SelectRefundTransactionCubit | selectRefundTransaction | ${refundTransactionEntity.toString()}');
    emit(RefundTransactionSelected(refundTransactionEntity));
  }

  void unSelectRefundTransaction() => emit(RefundTransactionUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
