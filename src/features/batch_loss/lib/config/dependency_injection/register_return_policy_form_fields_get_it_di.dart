import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:batch_loss/constants/return_policy_di_keys.dart';
import 'package:batch_loss/applications/managers/return_policy_form_manager.dart';

void registerReturnPolicyFormFieldsGetItDI() {
  // 🎯 ReturnPolicy Form Field Cubits

  sl.registerFactory<MultiEnumOptionCubit<ReturnReason>>(
    () => MultiEnumOptionCubit<ReturnReason>(),
    instanceName: ReturnPolicyDIKeys.allowedReasonsFieldCubit,
  );

  sl.registerFactory<MultiEnumOptionCubit<ReturnReason>>(
    () => MultiEnumOptionCubit<ReturnReason>(),
    instanceName: ReturnPolicyDIKeys.disallowedReasonsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReturnPolicyDIKeys.maxDaysAfterPurchaseFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ReturnPolicyDIKeys.allowReturnSwitchCubit,
  );

  // 🛠 Managers
  // 📋 ReturnPolicy Form Manager
  sl.registerLazySingleton<ReturnPolicyFormManager>(
    () => ReturnPolicyFormManager(
      allowedReasonsFieldCubit: sl<MultiEnumOptionCubit<ReturnReason>>(
        instanceName: ReturnPolicyDIKeys.allowedReasonsFieldCubit,
      ),
      disallowedReasonsFieldCubit: sl<MultiEnumOptionCubit<ReturnReason>>(
        instanceName: ReturnPolicyDIKeys.disallowedReasonsFieldCubit,
      ),
      maxDaysAfterPurchaseFieldCubit: sl<TextFieldCubit>(
          instanceName: ReturnPolicyDIKeys.maxDaysAfterPurchaseFieldCubit),
      allowReturnSwitchCubit: sl<SwitchCubit>(
          instanceName: ReturnPolicyDIKeys.allowReturnSwitchCubit),
    ),
  );
}
