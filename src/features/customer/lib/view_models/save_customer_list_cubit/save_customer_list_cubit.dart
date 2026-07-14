import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:customer/customer.dart';
import 'package:customer/applications/managers/customer_data_manager.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/applications/data/models/customer_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// Customer save list item state
part 'save_customer_list_state.dart';

// Start Customer Save List Item Cubit from here
class SaveCustomerListCubit extends Cubit<SaveCustomerListState> {
  SaveCustomerListCubit({
    required this.customerDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveCustomerListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final CustomerDataManager customerDataManager;

  Future<void> saveCustomers({required List<CustomerEntity> customers}) async {
    emit(CustomerListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(CustomerSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var customerEntity in customers) {
      emit(CustomerSaving());

      final CustomerFormData customerFormData = CustomerFormData(
        customerEntity: customerEntity,
        shopId: shopId,
      );

      customerDataManager.saveCustomerInfo(customerFormData: customerFormData);
    }

    emit(CustomerListSaved());
  }
}
