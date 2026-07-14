import 'package:shop/data/enums/shop_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/system_status_di_keys.dart';
import 'package:shop/applications/managers/system_status_form_manager.dart';

void registerSystemStatusFormFieldsGetItDI() {
  // 🎯 SystemStatus Form Field Cubits

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SystemStatusDIKeys.lockedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ShopStatus>>(
    () => EnumOptionCubit<ShopStatus>(),
    instanceName: SystemStatusDIKeys.shopStatusFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<LockReason>>(
    () => EnumOptionCubit<LockReason>(),
    instanceName: SystemStatusDIKeys.lockReasonFieldCubit,
  );

  // 🛠 Managers
  // 📋 SystemStatus Form Manager
  sl.registerLazySingleton<SystemStatusFormManager>(
    () => SystemStatusFormManager(
      lockedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: SystemStatusDIKeys.lockedAtFieldCubit),
      shopStatusFieldCubit: sl<EnumOptionCubit<ShopStatus>>(
        instanceName: SystemStatusDIKeys.shopStatusFieldCubit,
      ),
      lockReasonFieldCubit: sl<EnumOptionCubit<LockReason>>(
        instanceName: SystemStatusDIKeys.lockReasonFieldCubit,
      ),
    ),
  );
}
