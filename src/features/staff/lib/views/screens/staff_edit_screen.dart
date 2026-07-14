import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/view_models/edit_staff_cubit/edit_staff_cubit.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/views/widgets/staff_edit_form.dart';

class StaffEditScreen extends StatelessWidget {
  const StaffEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaffSelectionCubit, StaffSelectionState>(
      builder: (context, state) {
        final StaffEntity? staff = _getSelectedStaff(state);

        return WidgetInitializer<StaffEntity?>(
          args: staff,
          onInit: (entity) => context.read<EditStaffCubit>().initialize(entity),
          // Staff Edit Form to Add or Update Staff Info
          child: StaffEditForm(staff: staff),
        );
      },
    );
  }

  StaffEntity? _getSelectedStaff(StaffSelectionState state) {
    return state is StaffSelected ? state.staffEntity : null;
  }
}
