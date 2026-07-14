import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/view_models/admin_list_cubit/admin_list_cubit.dart';
import 'package:admin/views/widgets/admin_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class AdminDetailsListLoader extends StatelessWidget {
  const AdminDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminListCubit, AdminListState>(
        bloc: context.read<AdminListCubit>()..loadAllAdmins(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is AdminListLoaded) {
            final List<AdminEntity> admins = state.adminList;
            debugPrint('AdminList | admins length: ${admins.length}');

            return AdminDetailsListBuilder(admins: admins);
          } else if (state is AdminListLoading) {
            return const BuildLoading();
          } else if (state is AdminListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Admin Available.');
          }
        });
  }
}
