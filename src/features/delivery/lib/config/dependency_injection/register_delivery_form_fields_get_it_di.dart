import 'package:delivery/data/enums/delivered_by_type.dart';

import 'package:delivery/data/enums/delivery_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery/constants/delivery_di_keys.dart';
import 'package:delivery/applications/managers/delivery_form_manager.dart';

void registerDeliveryFormFieldsGetItDI() {
  // 🎯 Delivery Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: DeliveryDIKeys.proofOfDeliveryImgUrlFieldCubit,
  );

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: DeliveryDIKeys.customerSignatureImgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryDIKeys.deliveryFeeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryDIKeys.riderCommissionFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryDIKeys.totalPriceFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<DeliveredByType>>(
    () => EnumOptionCubit<DeliveredByType>(),
    instanceName: DeliveryDIKeys.deliveredByTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<DeliveryStatus>>(
    () => EnumOptionCubit<DeliveryStatus>(),
    instanceName: DeliveryDIKeys.deliveryStatusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryDIKeys.deliveryNotesFieldCubit,
  );

  // 🛠 Managers
  // 📋 Delivery Form Manager
  sl.registerLazySingleton<DeliveryFormManager>(
    () => DeliveryFormManager(
      proofOfDeliveryImgUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: DeliveryDIKeys.proofOfDeliveryImgUrlFieldCubit),
      customerSignatureImgUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: DeliveryDIKeys.customerSignatureImgUrlFieldCubit),
      deliveryFeeFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryDIKeys.deliveryFeeFieldCubit),
      riderCommissionFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryDIKeys.riderCommissionFieldCubit),
      totalPriceFieldCubit:
          sl<TextFieldCubit>(instanceName: DeliveryDIKeys.totalPriceFieldCubit),
      deliveredByTypeFieldCubit: sl<EnumOptionCubit<DeliveredByType>>(
        instanceName: DeliveryDIKeys.deliveredByTypeFieldCubit,
      ),
      deliveryStatusFieldCubit: sl<EnumOptionCubit<DeliveryStatus>>(
        instanceName: DeliveryDIKeys.deliveryStatusFieldCubit,
      ),
      deliveryNotesFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryDIKeys.deliveryNotesFieldCubit),
    ),
  );
}
