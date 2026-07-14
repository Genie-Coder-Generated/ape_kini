import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:customer/customer.dart';
import 'package:customer/utils/search_customers.dart';

part 'customer_search_state.dart';

class CustomerSearchCubit extends Cubit<CustomerSearchState> {
  CustomerSearchCubit({required this.customerListCubit})
      : super(CustomerSearchInitial());

  final CustomerListCubit customerListCubit;

  Future<void> filterCustomers(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('CustomerSearchCubit | filterCustomers | query: $query');

    // Check if the Customer list is available in the CustomerListLoaded state
    if (customerListCubit.state is CustomerListLoaded) {
      final List<CustomerEntity> allCustomers =
          (customerListCubit.state as CustomerListLoaded).customerList;

      // Perform the search
      final customerSearchList =
          searchCustomers(allCustomers: allCustomers, query: query);

      emit(CustomerSearchListLoaded(customerSearchList: customerSearchList));
    }
  }
}
