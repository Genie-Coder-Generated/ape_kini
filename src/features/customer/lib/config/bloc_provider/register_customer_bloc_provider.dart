import 'package:customer/view_models/customer_list_cubit/customer_list_cubit.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';
import 'package:customer/view_models/edit_customer_cubit/edit_customer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/customer.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:customer/view_models/save_customer_list_cubit/save_customer_list_cubit.dart';


import 'package:customer/view_models/customer_search_cubit/customer_search_cubit.dart';


abstract final class CustomerBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Customer Bloc Provider ------
    BlocProvider<CustomerSelectionCubit>.value(
      value: sl<CustomerSelectionCubit>(),
    ),
    BlocProvider<EditCustomerCubit>(
      create: (BuildContext context) => sl<EditCustomerCubit>(),
    ),
    BlocProvider<CustomerListCubit>(
      create: (BuildContext context) => sl<CustomerListCubit>(),
    ),
    BlocProvider<SaveCustomerListCubit>(
      create: (BuildContext context) => sl<SaveCustomerListCubit>(),
    ),
    
    BlocProvider<CustomerSearchCubit>(
      create: (BuildContext context) => sl<CustomerSearchCubit>(),
    ),
    
  ];
}