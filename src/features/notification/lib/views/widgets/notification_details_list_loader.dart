import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/view_models/notification_list_cubit/notification_list_cubit.dart';
import 'package:notification/views/widgets/notification_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class NotificationDetailsListLoader extends StatelessWidget {
  const NotificationDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationListCubit, NotificationListState>(
        bloc: context.read<NotificationListCubit>()..loadAllNotifications(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is NotificationListLoaded) {
            final List<NotificationEntity> notifications =
                state.notificationList;
            debugPrint(
                'NotificationList | notifications length: ${notifications.length}');

            return NotificationDetailsListBuilder(notifications: notifications);
          } else if (state is NotificationListLoading) {
            return const BuildLoading();
          } else if (state is NotificationListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No Notification Available.');
          }
        });
  }
}
