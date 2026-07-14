// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_support_ticket_get_it_di.dart';
import 'register_support_ticket_form_fields_get_it_di.dart';

import 'register_support_ticket_get_it_di_fire_store_data_source.dart';

import 'package:support_ticket/support_ticket.dart';
import 'package:support_ticket/constants/support_ticket_di_keys.dart';

import 'package:support_ticket/applications/data/builders/i_builder/i_support_ticket_data_builder.dart';
import 'package:support_ticket/applications/data/builders/support_ticket_data_builder.dart';

import 'package:support_ticket/applications/managers/support_ticket_data_manager.dart';
import 'package:support_ticket/applications/managers/support_ticket_form_manager.dart';

import 'package:support_ticket/domain/usecases/save_support_ticket.dart';
import 'package:support_ticket/domain/usecases/update_support_ticket.dart';
import 'package:support_ticket/domain/usecases/delete_support_ticket.dart';

import 'package:support_ticket/domain/usecases/get_stream_all_support_tickets.dart';

import 'package:support_ticket/view_models/support_ticket_list_cubit/support_ticket_list_cubit.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';
import 'package:support_ticket/view_models/edit_support_ticket_cubit/edit_support_ticket_cubit.dart';
import 'package:support_ticket/view_models/support_ticket_delete_cubit/support_ticket_delete_cubit.dart';

import 'package:support_ticket/domain/usecases/upload_support_ticket_image.dart';
import 'package:support_ticket/domain/usecases/delete_support_ticket_image.dart';
import 'package:support_ticket/applications/managers/support_ticket_image_manager.dart';
import 'package:support_ticket/applications/managers/support_ticket_image_state_manager.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_image_repository.dart';

import 'package:support_ticket/data/data_sources/fire_storage_data_sources/i_data_sources/i_support_ticket_image_service.dart';
import 'package:support_ticket/data/data_sources/fire_storage_data_sources/support_ticket_image_service_fire_storage_data_source_impl.dart';
import 'package:support_ticket/domain/repositories/support_ticket_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:support_ticket/config/dependency_injection/register_ticket_response_form_fields_get_it_di.dart';
import 'package:support_ticket/config/dependency_injection/register_ticket_attachment_form_fields_get_it_di.dart';
import 'package:support_ticket/config/dependency_injection/register_support_ticket_form_fields_get_it_di.dart';

void registerSupportTicketGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- SupportTicket Dependency Injection ----------------

  // 🗄 Data Sources

  registerSupportTicketGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveSupportTicket>(() => SaveSupportTicket(sl()));
  sl.registerLazySingleton<UpdateSupportTicket>(
      () => UpdateSupportTicket(sl()));
  sl.registerLazySingleton<DeleteSupportTicket>(
      () => DeleteSupportTicket(sl()));

  sl.registerLazySingleton<GetStreamAllSupportTickets>(
      () => GetStreamAllSupportTickets(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadSupportTicketImage>(
      () => UploadSupportTicketImage(sl()));
  sl.registerLazySingleton<DeleteSupportTicketImage>(
      () => DeleteSupportTicketImage(sl()));

  // 🎯 Form Fields & Manager register
  registerTicketResponseFormFieldsGetItDI();
  registerTicketAttachmentFormFieldsGetItDI();
  registerSupportTicketFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<SupportTicketDataManager>(
    () => SupportTicketDataManager(
      saveSupportTicket: sl<SaveSupportTicket>(),
      updateSupportTicket: sl<UpdateSupportTicket>(),
      deleteSupportTicket: sl<DeleteSupportTicket>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<SupportTicketImageManager>(
    () => SupportTicketImageManager(
      uploadSupportTicketImage: sl<UploadSupportTicketImage>(),
      deleteSupportTicketImage: sl<DeleteSupportTicketImage>(),
    ),
  );

  sl.registerFactory<SupportTicketImageStateManager>(
    () => SupportTicketImageStateManager(
      supportTicketDataBuilder: sl<ISupportTicketDataBuilder>(),
      supportTicketImageManager: sl<SupportTicketImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ISupportTicketDataBuilder>(
      () => SupportTicketDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeSupportTicketGetItDI();

  // 📡 View Models

  sl.registerFactory<SupportTicketListCubit>(() => SupportTicketListCubit(
      getStreamAllSupportTickets: sl<GetStreamAllSupportTickets>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<SupportTicketSelectionCubit>(
      () => SupportTicketSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<SupportTicketDeleteCubit>(
    () => SupportTicketDeleteCubit(
      supportTicketFormManager: sl<SupportTicketFormManager>(),
      supportTicketDataBuilder: sl<ISupportTicketDataBuilder>(),
      supportTicketDataManager: sl<SupportTicketDataManager>(),
      supportTicketImageStateManager: sl<SupportTicketImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditSupportTicketCubit>(
    () => EditSupportTicketCubit(
      supportTicketDataBuilder: sl<ISupportTicketDataBuilder>(),
      supportTicketFormManager: sl<SupportTicketFormManager>(),
      supportTicketDataManager: sl<SupportTicketDataManager>(),
      supportTicketImageStateManager: sl<SupportTicketImageStateManager>(),
    ),
  );
}
