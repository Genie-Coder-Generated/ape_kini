import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/view_models/edit_admin_cubit/edit_admin_cubit.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/views/widgets/admin_edit_form.dart';

class AdminEditScreen extends StatelessWidget {
  const AdminEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminSelectionCubit, AdminSelectionState>(
      builder: (context, state) {
        final AdminEntity? admin = _getSelectedAdmin(state);

        return WidgetInitializer<AdminEntity?>(
          args: admin,
          onInit: (entity) => context.read<EditAdminCubit>().initialize(entity),
          // Admin Edit Form to Add or Update Admin Info
          child: AdminEditForm(admin: admin),
        );
      },
    );
  }

  AdminEntity? _getSelectedAdmin(AdminSelectionState state) {
    return state is AdminSelected ? state.adminEntity : null;
  }
}
