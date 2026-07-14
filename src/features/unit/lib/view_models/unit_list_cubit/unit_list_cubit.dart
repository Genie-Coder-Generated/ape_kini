import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/applications/data/models/unit_list_query.dart';
import 'package:unit/unit.dart';

// ----- Unit List Cubit state ------
part 'unit_list_state.dart';

// Unit List Cubit
class UnitListCubit extends Cubit<UnitListState> {
  UnitListCubit(
      {required this.measurementSelectionCubit, required this.getAllUnits})
      : super(UnitListInitial());

  final GetAllUnits getAllUnits;

  final MeasurementSelectionCubit measurementSelectionCubit;

  // One Time Load Unit List
  Future<void> loadAllUnits() async {
    String? measurementId = getMeasurementId();
    debugPrint('UnitCubit | loadAllUnits | ');
    getAllUnits.loadFutureData(
      params: UnitListQuery(
        measurementId: measurementId,
      ),
      onLoading: () => emit(UnitListLoading()),
      onEmpty: () => emit(UnitListEmpty()),
      onSuccess: (unitList) => emit(UnitListLoaded(unitList: unitList)),
      onFailed: (message) => emit(UnitListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getMeasurementId() {
    if (measurementSelectionCubit.state is MeasurementSelected) {
      return (measurementSelectionCubit.state as MeasurementSelected)
          .measurementEntity
          .id;
    }
    return null;
  }
}
