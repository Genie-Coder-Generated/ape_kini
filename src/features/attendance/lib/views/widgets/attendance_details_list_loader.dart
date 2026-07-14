import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/view_models/attendance_list_cubit/attendance_list_cubit.dart';
import 'package:attendance/views/widgets/attendance_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class AttendanceDetailsListLoader extends StatelessWidget {
  const AttendanceDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<AttendanceListCubit>().loadAllAttendances(),
      child: BlocBuilder<AttendanceListCubit, AttendanceListState>(
          bloc: context.read<AttendanceListCubit>()..loadAllAttendances(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is AttendanceListLoaded) {
              final List<AttendanceEntity> attendances = state.attendanceList;
              debugPrint(
                  'AttendanceList | attendances length: ${attendances.length}');

              return AttendanceDetailsListBuilder(attendances: attendances);
            } else if (state is AttendanceListLoading) {
              return const BuildLoading();
            } else if (state is AttendanceListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(
                  title: 'No Attendance Available.');
            }
          }),
    );
  }
}
