import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/view_models/unit_list_cubit/unit_list_cubit.dart';
import 'package:unit/views/widgets/unit_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class UnitDetailsListLoader extends StatelessWidget {
  const UnitDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<UnitListCubit>().loadAllUnits(),
      child: BlocBuilder<UnitListCubit, UnitListState>(
          bloc: context.read<UnitListCubit>()..loadAllUnits(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is UnitListLoaded) {
              final List<UnitEntity> units = state.unitList;
              debugPrint('UnitList | units length: ${units.length}');

              return UnitDetailsListBuilder(units: units);
            } else if (state is UnitListLoading) {
              return const BuildLoading();
            } else if (state is UnitListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(title: 'No Unit Available.');
            }
          }),
    );
  }
}
