import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:sell_transaction/constants/sell_transaction_router_path_const.dart';

// SellTransaction selection state class
part 'sell_transaction_selection_state.dart';

// Start SellTransaction Selection Cubit from here
class SellTransactionSelectionCubit extends Cubit<SellTransactionSelectionState>
    implements Disposable {
  SellTransactionSelectionCubit() : super(SellTransactionSelectInitial());

  void selectSellTransaction(
      {required SellTransactionEntity sellTransactionEntity}) {
    debugPrint(
        'SelectSellTransactionCubit | selectSellTransaction | ${sellTransactionEntity.toString()}');
    emit(SellTransactionSelected(sellTransactionEntity));
  }

  void unSelectSellTransaction() => emit(SellTransactionUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
