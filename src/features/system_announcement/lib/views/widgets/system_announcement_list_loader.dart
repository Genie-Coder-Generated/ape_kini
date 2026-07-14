import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/view_models/system_announcement_list_cubit/system_announcement_list_cubit.dart';
import 'package:system_announcement/views/widgets/system_announcement_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SystemAnnouncementListLoader extends StatelessWidget {
  const SystemAnnouncementListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SystemAnnouncementListCubit,
            SystemAnnouncementListState>(
        bloc: context.read<SystemAnnouncementListCubit>()
          ..loadAllSystemAnnouncements(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is SystemAnnouncementListLoaded) {
            final List<SystemAnnouncementEntity> systemAnnouncements =
                state.systemAnnouncementList;
            debugPrint(
                'SystemAnnouncementList | systemAnnouncements length: ${systemAnnouncements.length}');

            return SystemAnnouncementListBuilder(
                systemAnnouncements: systemAnnouncements);
          } else if (state is SystemAnnouncementListLoading) {
            return const BuildLoading();
          } else if (state is SystemAnnouncementListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No SystemAnnouncement Available.');
          }
        });
  }
}
