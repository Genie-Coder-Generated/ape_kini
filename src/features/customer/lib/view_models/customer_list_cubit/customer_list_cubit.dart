import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/applications/data/models/customer_list_query.dart';
import 'package:customer/customer.dart';

// ----- Customer List Cubit state ------
part 'customer_list_state.dart';

// Customer List Cubit
class CustomerListCubit extends Cubit<CustomerListState> {
  CustomerListCubit(
      {required this.shopSelectionCubit, required this.getStreamAllCustomers})
      : super(CustomerListInitial());

  final GetStreamAllCustomers getStreamAllCustomers;

  final ShopSelectionCubit shopSelectionCubit;

  // -------- Load Stream Customer List --------
  void loadAllCustomers() {
    String? shopId = getShopId();
    debugPrint('CustomerCubit | loadAllCustomers | ');
    getStreamAllCustomers.loadStreamData(
      params: CustomerListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(CustomerListLoading()),
      onEmpty: () => emit(CustomerListEmpty()),
      onSuccess: (customerList) =>
          emit(CustomerListLoaded(customerList: customerList)),
      onFailed: (message) => emit(CustomerListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }
}
