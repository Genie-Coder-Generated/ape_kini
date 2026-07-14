import 'package:order/data/enums/order_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery/constants/delivery_order_snapshot_di_keys.dart';
import 'package:delivery/applications/managers/delivery_order_snapshot_form_manager.dart';

import 'package:delivery_address/applications/managers/delivery_address_form_manager.dart';

void registerDeliveryOrderSnapshotFormFieldsGetItDI() {
  // 🎯 DeliveryOrderSnapshot Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryOrderSnapshotDIKeys.totalItemsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryOrderSnapshotDIKeys.payableAmountFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: DeliveryOrderSnapshotDIKeys.deliveredAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<OrderType>>(
    () => EnumOptionCubit<OrderType>(),
    instanceName: DeliveryOrderSnapshotDIKeys.orderTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryOrderSnapshotDIKeys.customerNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryOrderSnapshotDIKeys.customerPhoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryOrderSnapshotDIKeys.deliveryNoteFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryOrderSnapshotDIKeys.proofOfDeliveryFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryOrderSnapshotDIKeys.customerSignatureFieldCubit,
  );

  // 🛠 Managers
  // 📋 DeliveryOrderSnapshot Form Manager
  sl.registerLazySingleton<DeliveryOrderSnapshotFormManager>(
    () => DeliveryOrderSnapshotFormManager(
      totalItemsFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryOrderSnapshotDIKeys.totalItemsFieldCubit),
      payableAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryOrderSnapshotDIKeys.payableAmountFieldCubit),
      deliveredAtFieldCubit: sl<DateTimeCubit>(
          instanceName: DeliveryOrderSnapshotDIKeys.deliveredAtFieldCubit),
      deliveryAddressFormManager: sl<DeliveryAddressFormManager>(),
      orderTypeFieldCubit: sl<EnumOptionCubit<OrderType>>(
        instanceName: DeliveryOrderSnapshotDIKeys.orderTypeFieldCubit,
      ),
      customerNameFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryOrderSnapshotDIKeys.customerNameFieldCubit),
      customerPhoneFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryOrderSnapshotDIKeys.customerPhoneFieldCubit),
      deliveryNoteFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryOrderSnapshotDIKeys.deliveryNoteFieldCubit),
      proofOfDeliveryFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryOrderSnapshotDIKeys.proofOfDeliveryFieldCubit),
      customerSignatureFieldCubit: sl<TextFieldCubit>(
          instanceName:
              DeliveryOrderSnapshotDIKeys.customerSignatureFieldCubit),
    ),
  );
}
