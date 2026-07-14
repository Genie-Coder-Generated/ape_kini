import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:due/due.dart';
import 'package:due/applications/managers/due_data_manager.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/applications/data/models/due_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';

// Due save list item state
part 'save_due_list_state.dart';

// Start Due Save List Item Cubit from here
class SaveDueListCubit extends Cubit<SaveDueListState> {
  SaveDueListCubit({
    required this.dueDataManager,
    required this.shopSelectionCubit,
    required this.customerSelectionCubit,
  }) : super(SaveDueListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final CustomerSelectionCubit customerSelectionCubit;

  final DueDataManager dueDataManager;

  Future<void> saveDues({required List<DueEntity> dues}) async {
    emit(DueListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? customerId = customerSelectionCubit.selectedCustomer?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        customerId == null ||
        customerId.isEmpty) {
      emit(DueSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var dueEntity in dues) {
      emit(DueSaving());

      final DueFormData dueFormData = DueFormData(
        dueEntity: dueEntity,
        shopId: shopId,
        customerId: customerId,
      );

      dueDataManager.saveDueInfo(dueFormData: dueFormData);
    }

    emit(DueListSaved());
  }
}
