import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/view_models/shift_list_cubit/shift_list_cubit.dart';
import 'package:shift/views/widgets/shift_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ShiftDetailsListLoader extends StatelessWidget {
  const ShiftDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShiftListCubit, ShiftListState>(
        bloc: context.read<ShiftListCubit>()..loadAllShifts(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ShiftListLoaded) {
            final List<ShiftEntity> shifts = state.shiftList;
            debugPrint('ShiftList | shifts length: ${shifts.length}');

            return ShiftDetailsListBuilder(shifts: shifts);
          } else if (state is ShiftListLoading) {
            return const BuildLoading();
          } else if (state is ShiftListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Shift Available.');
          }
        });
  }
}
