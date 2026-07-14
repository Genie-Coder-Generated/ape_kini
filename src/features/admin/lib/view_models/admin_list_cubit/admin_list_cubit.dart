import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/applications/data/models/admin_list_query.dart';
import 'package:admin/admin.dart';

// ----- Admin List Cubit state ------
part 'admin_list_state.dart';

// Admin List Cubit
class AdminListCubit extends Cubit<AdminListState> {
  AdminListCubit({required this.getStreamAllAdmins})
      : super(AdminListInitial());

  final GetStreamAllAdmins getStreamAllAdmins;

  // -------- Load Stream Admin List --------
  void loadAllAdmins() {
    debugPrint('AdminCubit | loadAllAdmins | ');
    getStreamAllAdmins.loadStreamData(
      params: AdminListQuery(),
      onLoading: () => emit(AdminListLoading()),
      onEmpty: () => emit(AdminListEmpty()),
      onSuccess: (adminList) => emit(AdminListLoaded(adminList: adminList)),
      onFailed: (message) => emit(AdminListLoadingFailed(message: message)),
    );
  }
}
