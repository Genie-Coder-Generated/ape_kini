import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:staff/staff.dart';
import 'package:staff/utils/search_staffs.dart';

part 'staff_search_state.dart';

class StaffSearchCubit extends Cubit<StaffSearchState> {
  StaffSearchCubit({required this.staffListCubit})
      : super(StaffSearchInitial());

  final StaffListCubit staffListCubit;

  Future<void> filterStaffs(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('StaffSearchCubit | filterStaffs | query: $query');

    // Check if the Staff list is available in the StaffListLoaded state
    if (staffListCubit.state is StaffListLoaded) {
      final List<StaffEntity> allStaffs =
          (staffListCubit.state as StaffListLoaded).staffList;

      // Perform the search
      final staffSearchList = searchStaffs(allStaffs: allStaffs, query: query);

      emit(StaffSearchListLoaded(staffSearchList: staffSearchList));
    }
  }
}
