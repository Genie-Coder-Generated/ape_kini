import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:admin/constants/admin_router_path_const.dart';

// Admin selection state class
part 'admin_selection_state.dart';

// Start Admin Selection Cubit from here
class AdminSelectionCubit extends Cubit<AdminSelectionState>
    implements Disposable {
  AdminSelectionCubit() : super(AdminSelectInitial());

  void selectAdmin({required AdminEntity adminEntity}) {
    debugPrint('SelectAdminCubit | selectAdmin | ${adminEntity.toString()}');
    emit(AdminSelected(adminEntity));
  }

  void unSelectAdmin() => emit(AdminUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
