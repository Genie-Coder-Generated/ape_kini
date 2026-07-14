import 'package:measurement/view_models/measurement_list_cubit/measurement_list_cubit.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';
import 'package:measurement/view_models/edit_measurement_cubit/edit_measurement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/measurement.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:measurement/view_models/save_measurement_list_cubit/save_measurement_list_cubit.dart';



abstract final class MeasurementBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Measurement Bloc Provider ------
    BlocProvider<MeasurementSelectionCubit>.value(
      value: sl<MeasurementSelectionCubit>(),
    ),
    BlocProvider<EditMeasurementCubit>(
      create: (BuildContext context) => sl<EditMeasurementCubit>(),
    ),
    BlocProvider<MeasurementListCubit>(
      create: (BuildContext context) => sl<MeasurementListCubit>(),
    ),
    BlocProvider<SaveMeasurementListCubit>(
      create: (BuildContext context) => sl<SaveMeasurementListCubit>(),
    ),
    
  ];
}