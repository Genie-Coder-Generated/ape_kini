import 'package:batch_loss/data/enums/batch_loss_reason.dart';

import 'package:batch_loss/data/enums/batch_loss_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:batch_loss/constants/batch_loss_di_keys.dart';
import 'package:batch_loss/applications/managers/batch_loss_form_manager.dart';

void registerBatchLossFormFieldsGetItDI() {
  // 🎯 BatchLoss Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: BatchLossDIKeys.supplierImgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchLossDIKeys.supplierPhoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: BatchLossDIKeys.quantityInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchLossDIKeys.purchaseCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchLossDIKeys.refundAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchLossDIKeys.lossAmountFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BatchLossDIKeys.isReturnableSwitchCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: BatchLossDIKeys.expiredAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<BatchLossReason>>(
    () => EnumOptionCubit<BatchLossReason>(),
    instanceName: BatchLossDIKeys.batchLossReasonFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<BatchLossStatus>>(
    () => EnumOptionCubit<BatchLossStatus>(),
    instanceName: BatchLossDIKeys.batchLossStatusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchLossDIKeys.noteFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchLossDIKeys.supplierNameFieldCubit,
  );

  // 🛠 Managers
  // 📋 BatchLoss Form Manager
  sl.registerLazySingleton<BatchLossFormManager>(
    () => BatchLossFormManager(
      supplierImgUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: BatchLossDIKeys.supplierImgUrlFieldCubit),
      supplierPhoneFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchLossDIKeys.supplierPhoneFieldCubit),
      quantityInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchLossDIKeys.quantityInBaseUnitFieldCubit),
      purchaseCostFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchLossDIKeys.purchaseCostFieldCubit),
      refundAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchLossDIKeys.refundAmountFieldCubit),
      lossAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchLossDIKeys.lossAmountFieldCubit),
      isReturnableSwitchCubit: sl<SwitchCubit>(
          instanceName: BatchLossDIKeys.isReturnableSwitchCubit),
      expiredAtFieldCubit:
          sl<DateTimeCubit>(instanceName: BatchLossDIKeys.expiredAtFieldCubit),
      batchLossReasonFieldCubit: sl<EnumOptionCubit<BatchLossReason>>(
        instanceName: BatchLossDIKeys.batchLossReasonFieldCubit,
      ),
      batchLossStatusFieldCubit: sl<EnumOptionCubit<BatchLossStatus>>(
        instanceName: BatchLossDIKeys.batchLossStatusFieldCubit,
      ),
      noteFieldCubit:
          sl<TextFieldCubit>(instanceName: BatchLossDIKeys.noteFieldCubit),
      supplierNameFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchLossDIKeys.supplierNameFieldCubit),
    ),
  );
}
