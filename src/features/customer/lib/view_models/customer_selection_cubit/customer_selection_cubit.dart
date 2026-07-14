import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:customer/domain/entities/customer_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:customer/constants/customer_router_path_const.dart';

// Customer selection state class
part 'customer_selection_state.dart';

// Start Customer Selection Cubit from here
class CustomerSelectionCubit extends Cubit<CustomerSelectionState>
    implements Disposable {
  CustomerSelectionCubit() : super(CustomerSelectInitial());

  void selectCustomer({required CustomerEntity customerEntity}) {
    debugPrint(
        'SelectCustomerCubit | selectCustomer | ${customerEntity.toString()}');
    emit(CustomerSelected(customerEntity));
  }

  void unSelectCustomer() => emit(CustomerUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
