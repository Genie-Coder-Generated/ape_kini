import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:earning/constants/earning_router_path_const.dart';

// Earning selection state class
part 'earning_selection_state.dart';

// Start Earning Selection Cubit from here
class EarningSelectionCubit extends Cubit<EarningSelectionState>
    implements Disposable {
  EarningSelectionCubit() : super(EarningSelectInitial());

  void selectEarning({required EarningEntity earningEntity}) {
    debugPrint(
        'SelectEarningCubit | selectEarning | ${earningEntity.toString()}');
    emit(EarningSelected(earningEntity));
  }

  void unSelectEarning() => emit(EarningUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
