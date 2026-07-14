import 'package:delivery_history/data/enums/delivery_outcome.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_history/constants/delivery_history_di_keys.dart';
import 'package:delivery_history/applications/managers/delivery_history_form_manager.dart';

void registerDeliveryHistoryFormFieldsGetItDI() {
  // 🎯 DeliveryHistory Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryHistoryDIKeys.deliveryFeeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryHistoryDIKeys.tipAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryHistoryDIKeys.distanceKmFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: DeliveryHistoryDIKeys.pickedUpAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: DeliveryHistoryDIKeys.deliveredAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<DeliveryOutcome>>(
    () => EnumOptionCubit<DeliveryOutcome>(),
    instanceName: DeliveryHistoryDIKeys.deliveryOutcomeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryHistoryDIKeys.notesFieldCubit,
  );

  // 🛠 Managers
  // 📋 DeliveryHistory Form Manager
  sl.registerLazySingleton<DeliveryHistoryFormManager>(
    () => DeliveryHistoryFormManager(
      deliveryFeeFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryHistoryDIKeys.deliveryFeeFieldCubit),
      tipAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryHistoryDIKeys.tipAmountFieldCubit),
      distanceKmFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryHistoryDIKeys.distanceKmFieldCubit),
      pickedUpAtFieldCubit: sl<DateTimeCubit>(
          instanceName: DeliveryHistoryDIKeys.pickedUpAtFieldCubit),
      deliveredAtFieldCubit: sl<DateTimeCubit>(
          instanceName: DeliveryHistoryDIKeys.deliveredAtFieldCubit),
      deliveryOutcomeFieldCubit: sl<EnumOptionCubit<DeliveryOutcome>>(
        instanceName: DeliveryHistoryDIKeys.deliveryOutcomeFieldCubit,
      ),
      notesFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryHistoryDIKeys.notesFieldCubit),
    ),
  );
}
