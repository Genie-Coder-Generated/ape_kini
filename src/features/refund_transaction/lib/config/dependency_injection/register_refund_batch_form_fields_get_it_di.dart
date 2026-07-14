import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:refund_transaction/constants/refund_batch_di_keys.dart';
import 'package:refund_transaction/applications/managers/refund_batch_form_manager.dart';

void registerRefundBatchFormFieldsGetItDI() {
  // 🎯 RefundBatch Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundBatchDIKeys.quantityInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundBatchDIKeys.batchBaseUnitCostFieldCubit,
  );

  // 🛠 Managers
  // 📋 RefundBatch Form Manager
  sl.registerLazySingleton<RefundBatchFormManager>(
    () => RefundBatchFormManager(
      quantityInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundBatchDIKeys.quantityInBaseUnitFieldCubit),
      batchBaseUnitCostFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundBatchDIKeys.batchBaseUnitCostFieldCubit),
    ),
  );
}
