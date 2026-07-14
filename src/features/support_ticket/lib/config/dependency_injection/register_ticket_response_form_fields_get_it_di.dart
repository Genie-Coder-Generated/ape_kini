import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:support_ticket/constants/ticket_response_di_keys.dart';
import 'package:support_ticket/applications/managers/ticket_response_form_manager.dart';

void registerTicketResponseFormFieldsGetItDI() {
  // 🎯 TicketResponse Form Field Cubits

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: TicketResponseDIKeys.isInternalSwitchCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: TicketResponseDIKeys.messageFieldCubit,
  );

  // 🛠 Managers
  // 📋 TicketResponse Form Manager
  sl.registerLazySingleton<TicketResponseFormManager>(
    () => TicketResponseFormManager(
      isInternalSwitchCubit: sl<SwitchCubit>(
          instanceName: TicketResponseDIKeys.isInternalSwitchCubit),
      messageFieldCubit: sl<TextFieldCubit>(
          instanceName: TicketResponseDIKeys.messageFieldCubit),
    ),
  );
}
