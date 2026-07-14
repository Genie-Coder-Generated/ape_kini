import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/view_models/staff_list_cubit/staff_list_cubit.dart';
import 'package:staff/views/widgets/staff_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class StaffDetailsListLoader extends StatelessWidget {
  const StaffDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaffListCubit, StaffListState>(
        bloc: context.read<StaffListCubit>()..loadAllStaffs(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is StaffListLoaded) {
            final List<StaffEntity> staffs = state.staffList;
            debugPrint('StaffList | staffs length: ${staffs.length}');

            return StaffDetailsListBuilder(staffs: staffs);
          } else if (state is StaffListLoading) {
            return const BuildLoading();
          } else if (state is StaffListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Staff Available.');
          }
        });
  }
}
