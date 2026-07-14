import 'package:delivery_address/view_models/delivery_address_list_cubit/delivery_address_list_cubit.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';
import 'package:delivery_address/view_models/edit_delivery_address_cubit/edit_delivery_address_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/delivery_address.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:delivery_address/view_models/save_delivery_address_list_cubit/save_delivery_address_list_cubit.dart';


import 'package:delivery_address/view_models/delivery_address_search_cubit/delivery_address_search_cubit.dart';


abstract final class DeliveryAddressBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- DeliveryAddress Bloc Provider ------
    BlocProvider<DeliveryAddressSelectionCubit>.value(
      value: sl<DeliveryAddressSelectionCubit>(),
    ),
    BlocProvider<EditDeliveryAddressCubit>(
      create: (BuildContext context) => sl<EditDeliveryAddressCubit>(),
    ),
    BlocProvider<DeliveryAddressListCubit>(
      create: (BuildContext context) => sl<DeliveryAddressListCubit>(),
    ),
    BlocProvider<SaveDeliveryAddressListCubit>(
      create: (BuildContext context) => sl<SaveDeliveryAddressListCubit>(),
    ),
    
    BlocProvider<DeliveryAddressSearchCubit>(
      create: (BuildContext context) => sl<DeliveryAddressSearchCubit>(),
    ),
    
  ];
}