import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

// Due selection state class
part 'due_selection_state.dart';

// Start Due Selection Cubit from here
class DueSelectionCubit extends Cubit<DueSelectionState> implements Disposable {
  DueSelectionCubit() : super(DueSelectInitial());

  void selectDue({required DueEntity dueEntity}) {
    debugPrint('SelectDueCubit | selectDue | ${dueEntity.toString()}');
    emit(DueSelected(dueEntity));
  }

  void unSelectDue() => emit(DueUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
