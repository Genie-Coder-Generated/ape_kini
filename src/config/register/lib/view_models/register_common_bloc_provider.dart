import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_state/loading_state.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

import 'package:reusable_tab_bar/reusable_tab_bar.dart';

import 'package:image_picker_adapter/image_picker_adapter.dart';

// ---- Common bloc provider ------

late LoadingCubit _loadingCubit;

late TabBarCubit _tabBarCubit;

void initCommonBlocProvider() {
  // ---- Common Cubit Init ------
  _loadingCubit = sl<LoadingCubit>();

  _tabBarCubit = sl<TabBarCubit>();

  initImagePickerAdapterBlocProvider();
}

void disposeCommonBlocProvider() {
  // ---- Common Cubit Dispose ------
  _loadingCubit.close();

  _tabBarCubit.close();

  disposeImagePickerAdapterBlocProvider();
}

List<SingleChildWidget> commonBlocProviders = [
  // ---- Common Cubit Bloc Provider ------
  BlocProvider<LoadingCubit>(create: (BuildContext context) => _loadingCubit),

  BlocProvider<TabBarCubit>(create: (BuildContext context) => _tabBarCubit),

  ...imagePickerAdapterBlocProviders,
];
