import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:rider/constants/rider_router_path_const.dart';

// Rider selection state class
part 'rider_selection_state.dart';

// Start Rider Selection Cubit from here
class RiderSelectionCubit extends Cubit<RiderSelectionState>
    implements Disposable {
  RiderSelectionCubit() : super(RiderSelectInitial());

  void selectRider({required RiderEntity riderEntity}) {
    debugPrint('SelectRiderCubit | selectRider | ${riderEntity.toString()}');
    emit(RiderSelected(riderEntity));
  }

  void unSelectRider() => emit(RiderUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
