import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:revenue/constants/revenue_router_path_const.dart';

// Revenue selection state class
part 'revenue_selection_state.dart';

// Start Revenue Selection Cubit from here
class RevenueSelectionCubit extends Cubit<RevenueSelectionState>
    implements Disposable {
  RevenueSelectionCubit() : super(RevenueSelectInitial());

  void selectRevenue({required RevenueEntity revenueEntity}) {
    debugPrint(
        'SelectRevenueCubit | selectRevenue | ${revenueEntity.toString()}');
    emit(RevenueSelected(revenueEntity));
  }

  void unSelectRevenue() => emit(RevenueUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
