import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/view_models/edit_withdrawal_request_cubit/edit_withdrawal_request_cubit.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/views/widgets/withdrawal_request_edit_form.dart';

class WithdrawalRequestEditScreen extends StatelessWidget {
  const WithdrawalRequestEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WithdrawalRequestSelectionCubit,
        WithdrawalRequestSelectionState>(
      builder: (context, state) {
        final WithdrawalRequestEntity? withdrawalRequest =
            _getSelectedWithdrawalRequest(state);

        return WidgetInitializer<WithdrawalRequestEntity?>(
          args: withdrawalRequest,
          onInit: (entity) =>
              context.read<EditWithdrawalRequestCubit>().initialize(entity),
          // WithdrawalRequest Edit Form to Add or Update WithdrawalRequest Info
          child:
              WithdrawalRequestEditForm(withdrawalRequest: withdrawalRequest),
        );
      },
    );
  }

  WithdrawalRequestEntity? _getSelectedWithdrawalRequest(
      WithdrawalRequestSelectionState state) {
    return state is WithdrawalRequestSelected
        ? state.withdrawalRequestEntity
        : null;
  }
}
