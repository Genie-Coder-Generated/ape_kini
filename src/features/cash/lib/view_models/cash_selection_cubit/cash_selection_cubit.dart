import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:cash/constants/cash_router_path_const.dart';

// Cash selection state class
part 'cash_selection_state.dart';

// Start Cash Selection Cubit from here
class CashSelectionCubit extends Cubit<CashSelectionState>
    implements Disposable {
  CashSelectionCubit() : super(CashSelectInitial());

  void selectCash({required CashEntity cashEntity}) {
    debugPrint('SelectCashCubit | selectCash | ${cashEntity.toString()}');
    emit(CashSelected(cashEntity));
  }

  void unSelectCash() => emit(CashUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
