import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:unit/constants/unit_router_path_const.dart';

// Unit selection state class
part 'unit_selection_state.dart';

// Start Unit Selection Cubit from here
class UnitSelectionCubit extends Cubit<UnitSelectionState>
    implements Disposable {
  UnitSelectionCubit() : super(UnitSelectInitial());

  void selectUnit({required UnitEntity unitEntity}) {
    debugPrint('SelectUnitCubit | selectUnit | ${unitEntity.toString()}');
    emit(UnitSelected(unitEntity));
  }

  void unSelectUnit() => emit(UnitUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
