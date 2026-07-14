import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:staff/staff.dart';
import 'package:staff/applications/managers/staff_data_manager.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// Staff save list item state
part 'save_staff_list_state.dart';

// Start Staff Save List Item Cubit from here
class SaveStaffListCubit extends Cubit<SaveStaffListState> {
  SaveStaffListCubit({
    required this.staffDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveStaffListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final StaffDataManager staffDataManager;

  Future<void> saveStaffs({required List<StaffEntity> staffs}) async {
    emit(StaffListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(StaffSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var staffEntity in staffs) {
      emit(StaffSaving());

      final StaffFormData staffFormData = StaffFormData(
        staffEntity: staffEntity,
        shopId: shopId,
      );

      staffDataManager.saveStaffInfo(staffFormData: staffFormData);
    }

    emit(StaffListSaved());
  }
}
