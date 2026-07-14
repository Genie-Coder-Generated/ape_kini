import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:measurement/constants/measurement_router_path_const.dart';

// Measurement selection state class
part 'measurement_selection_state.dart';

// Start Measurement Selection Cubit from here
class MeasurementSelectionCubit extends Cubit<MeasurementSelectionState>
    implements Disposable {
  MeasurementSelectionCubit() : super(MeasurementSelectInitial());

  void selectMeasurement({required MeasurementEntity measurementEntity}) {
    debugPrint(
        'SelectMeasurementCubit | selectMeasurement | ${measurementEntity.toString()}');
    emit(MeasurementSelected(measurementEntity));
  }

  void unSelectMeasurement() => emit(MeasurementUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
