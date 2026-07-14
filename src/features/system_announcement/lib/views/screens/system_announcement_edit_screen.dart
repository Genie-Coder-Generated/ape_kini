import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/view_models/edit_system_announcement_cubit/edit_system_announcement_cubit.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/views/widgets/system_announcement_edit_form.dart';

class SystemAnnouncementEditScreen extends StatelessWidget {
  const SystemAnnouncementEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SystemAnnouncementSelectionCubit,
        SystemAnnouncementSelectionState>(
      builder: (context, state) {
        final SystemAnnouncementEntity? systemAnnouncement =
            _getSelectedSystemAnnouncement(state);

        return WidgetInitializer<SystemAnnouncementEntity?>(
          args: systemAnnouncement,
          onInit: (entity) =>
              context.read<EditSystemAnnouncementCubit>().initialize(entity),
          // SystemAnnouncement Edit Form to Add or Update SystemAnnouncement Info
          child: SystemAnnouncementEditForm(
              systemAnnouncement: systemAnnouncement),
        );
      },
    );
  }

  SystemAnnouncementEntity? _getSelectedSystemAnnouncement(
      SystemAnnouncementSelectionState state) {
    return state is SystemAnnouncementSelected
        ? state.systemAnnouncementEntity
        : null;
  }
}
