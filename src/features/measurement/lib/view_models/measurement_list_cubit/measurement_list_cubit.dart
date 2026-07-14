import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/applications/data/models/measurement_list_query.dart';
import 'package:measurement/measurement.dart';

// ----- Measurement List Cubit state ------
part 'measurement_list_state.dart';

// Measurement List Cubit
class MeasurementListCubit extends Cubit<MeasurementListState> {
  MeasurementListCubit({required this.getAllMeasurements})
      : super(MeasurementListInitial());

  final GetAllMeasurements getAllMeasurements;

  // One Time Load Measurement List
  Future<void> loadAllMeasurements() async {
    debugPrint('MeasurementCubit | loadAllMeasurements | ');
    getAllMeasurements.loadFutureData(
      params: MeasurementListQuery(),
      onLoading: () => emit(MeasurementListLoading()),
      onEmpty: () => emit(MeasurementListEmpty()),
      onSuccess: (measurementList) =>
          emit(MeasurementListLoaded(measurementList: measurementList)),
      onFailed: (message) =>
          emit(MeasurementListLoadingFailed(message: message)),
    );
  }
}
