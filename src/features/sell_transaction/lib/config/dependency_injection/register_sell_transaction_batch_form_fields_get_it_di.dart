import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:sell_transaction/constants/sell_transaction_batch_di_keys.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_batch_form_manager.dart';

void registerSellTransactionBatchFormFieldsGetItDI() {
  // 🎯 SellTransactionBatch Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionBatchDIKeys.quantitySoldInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionBatchDIKeys.batchBaseUnitCostFieldCubit,
  );

  // 🛠 Managers
  // 📋 SellTransactionBatch Form Manager
  sl.registerLazySingleton<SellTransactionBatchFormManager>(
    () => SellTransactionBatchFormManager(
      quantitySoldInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName:
              SellTransactionBatchDIKeys.quantitySoldInBaseUnitFieldCubit),
      batchBaseUnitCostFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionBatchDIKeys.batchBaseUnitCostFieldCubit),
    ),
  );
}
