import 'package:rider/view_models/rider_list_cubit/rider_list_cubit.dart';
import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';
import 'package:rider/view_models/edit_rider_cubit/edit_rider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rider/rider.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:rider/view_models/save_rider_list_cubit/save_rider_list_cubit.dart';



abstract final class RiderBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Rider Bloc Provider ------
    BlocProvider<RiderSelectionCubit>.value(
      value: sl<RiderSelectionCubit>(),
    ),
    BlocProvider<EditRiderCubit>(
      create: (BuildContext context) => sl<EditRiderCubit>(),
    ),
    BlocProvider<RiderListCubit>(
      create: (BuildContext context) => sl<RiderListCubit>(),
    ),
    BlocProvider<SaveRiderListCubit>(
      create: (BuildContext context) => sl<SaveRiderListCubit>(),
    ),
    
  ];
}