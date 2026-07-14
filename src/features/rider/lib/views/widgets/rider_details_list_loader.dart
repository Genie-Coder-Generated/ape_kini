import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/view_models/rider_list_cubit/rider_list_cubit.dart';
import 'package:rider/views/widgets/rider_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class RiderDetailsListLoader extends StatelessWidget {
  const RiderDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RiderListCubit, RiderListState>(
        bloc: context.read<RiderListCubit>()..loadAllRiders(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is RiderListLoaded) {
            final List<RiderEntity> riders = state.riderList;
            debugPrint('RiderList | riders length: ${riders.length}');

            return RiderDetailsListBuilder(riders: riders);
          } else if (state is RiderListLoading) {
            return const BuildLoading();
          } else if (state is RiderListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Rider Available.');
          }
        });
  }
}
