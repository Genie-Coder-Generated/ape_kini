import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:staff/constants/staff_router_path_const.dart';

// Staff selection state class
part 'staff_selection_state.dart';

// Start Staff Selection Cubit from here
class StaffSelectionCubit extends Cubit<StaffSelectionState>
    implements Disposable {
  StaffSelectionCubit() : super(StaffSelectInitial());

  void selectStaff({required StaffEntity staffEntity}) {
    debugPrint('SelectStaffCubit | selectStaff | ${staffEntity.toString()}');
    emit(StaffSelected(staffEntity));
  }

  void unSelectStaff() => emit(StaffUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
