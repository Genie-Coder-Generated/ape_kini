import 'package:support_ticket/data/enums/ticket_category.dart';

import 'package:support_ticket/data/enums/ticket_priority.dart';

import 'package:support_ticket/data/enums/ticket_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:support_ticket/constants/support_ticket_di_keys.dart';
import 'package:support_ticket/applications/managers/support_ticket_form_manager.dart';

void registerSupportTicketFormFieldsGetItDI() {
  // 🎯 SupportTicket Form Field Cubits

  sl.registerFactory<List<ImageFieldCubit>>(
    () => <ImageFieldCubit>[],
    instanceName: SupportTicketDIKeys.attachmentsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupportTicketDIKeys.ticketNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupportTicketDIKeys.subjectFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SupportTicketDIKeys.resolvedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<TicketCategory>>(
    () => EnumOptionCubit<TicketCategory>(),
    instanceName: SupportTicketDIKeys.categoryFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<TicketPriority>>(
    () => EnumOptionCubit<TicketPriority>(),
    instanceName: SupportTicketDIKeys.priorityFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<TicketStatus>>(
    () => EnumOptionCubit<TicketStatus>(),
    instanceName: SupportTicketDIKeys.statusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupportTicketDIKeys.descriptionFieldCubit,
  );

  // 🛠 Managers
  // 📋 SupportTicket Form Manager
  sl.registerLazySingleton<SupportTicketFormManager>(
    () => SupportTicketFormManager(
      attachmentsFieldCubit: sl<List<ImageFieldCubit>>(
          instanceName: SupportTicketDIKeys.attachmentsFieldCubit),
      ticketNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: SupportTicketDIKeys.ticketNumberFieldCubit),
      subjectFieldCubit: sl<TextFieldCubit>(
          instanceName: SupportTicketDIKeys.subjectFieldCubit),
      resolvedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: SupportTicketDIKeys.resolvedAtFieldCubit),
      categoryFieldCubit: sl<EnumOptionCubit<TicketCategory>>(
        instanceName: SupportTicketDIKeys.categoryFieldCubit,
      ),
      priorityFieldCubit: sl<EnumOptionCubit<TicketPriority>>(
        instanceName: SupportTicketDIKeys.priorityFieldCubit,
      ),
      statusFieldCubit: sl<EnumOptionCubit<TicketStatus>>(
        instanceName: SupportTicketDIKeys.statusFieldCubit,
      ),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: SupportTicketDIKeys.descriptionFieldCubit),
    ),
  );
}
