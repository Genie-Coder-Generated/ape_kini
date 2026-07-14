import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:re_payment/constants/re_payment_router_path_const.dart';

// RePayment selection state class
part 're_payment_selection_state.dart';

// Start RePayment Selection Cubit from here
class RePaymentSelectionCubit extends Cubit<RePaymentSelectionState>
    implements Disposable {
  RePaymentSelectionCubit() : super(RePaymentSelectInitial());

  void selectRePayment({required RePaymentEntity rePaymentEntity}) {
    debugPrint(
        'SelectRePaymentCubit | selectRePayment | ${rePaymentEntity.toString()}');
    emit(RePaymentSelected(rePaymentEntity));
  }

  void unSelectRePayment() => emit(RePaymentUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
