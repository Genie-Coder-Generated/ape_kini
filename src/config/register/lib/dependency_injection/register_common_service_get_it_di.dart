import 'package:loading_state/loading_state.dart';
import 'package:navigation_without_context/di/register_navigator_get_it_di.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:register/dependency_injection/register_validators_get_it_di.dart';

import 'package:reusable_tab_bar/reusable_tab_bar.dart';

import 'package:image_picker_adapter/image_picker_adapter.dart';

void registerCommonServiceGetItDI() {
  /// Services
  registerNavigatorGetItDi();
  registerValidatorsGetItDi();

  /// Use cases

  /// View Models
  sl.registerFactory(() => LoadingCubit());

  sl.registerFactory(() => TabBarCubit());

  registerImagePickerAdapterDependencies();
}
