import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/view_models/due_list_cubit/due_list_cubit.dart';
import 'package:due/views/widgets/due_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class DueDetailsListLoader extends StatelessWidget {
  const DueDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DueListCubit, DueListState>(
        bloc: context.read<DueListCubit>()..loadAllDues(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is DueListLoaded) {
            final List<DueEntity> dues = state.dueList;
            debugPrint('DueList | dues length: ${dues.length}');

            return DueDetailsListBuilder(dues: dues);
          } else if (state is DueListLoading) {
            return const BuildLoading();
          } else if (state is DueListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Due Available.');
          }
        });
  }
}
