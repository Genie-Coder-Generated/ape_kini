import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/view_models/measurement_list_cubit/measurement_list_cubit.dart';
import 'package:measurement/views/widgets/measurement_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class MeasurementDetailsListLoader extends StatelessWidget {
  const MeasurementDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () =>
          context.read<MeasurementListCubit>().loadAllMeasurements(),
      child: BlocBuilder<MeasurementListCubit, MeasurementListState>(
          bloc: context.read<MeasurementListCubit>()..loadAllMeasurements(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is MeasurementListLoaded) {
              final List<MeasurementEntity> measurements =
                  state.measurementList;
              debugPrint(
                  'MeasurementList | measurements length: ${measurements.length}');

              return MeasurementDetailsListBuilder(measurements: measurements);
            } else if (state is MeasurementListLoading) {
              return const BuildLoading();
            } else if (state is MeasurementListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(
                  title: 'No Measurement Available.');
            }
          }),
    );
  }
}
