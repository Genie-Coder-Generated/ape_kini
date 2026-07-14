import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/view_models/edit_cash_cubit/edit_cash_cubit.dart';
import 'package:cash/view_models/cash_selection_cubit/cash_selection_cubit.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/views/widgets/cash_edit_form.dart';

class CashEditScreen extends StatelessWidget {
  const CashEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CashSelectionCubit, CashSelectionState>(
      builder: (context, state) {
        final CashEntity? cash = _getSelectedCash(state);

        return WidgetInitializer<CashEntity?>(
          args: cash,
          onInit: (entity) => context.read<EditCashCubit>().initialize(entity),
          // Cash Edit Form to Add or Update Cash Info
          child: CashEditForm(cash: cash),
        );
      },
    );
  }

  CashEntity? _getSelectedCash(CashSelectionState state) {
    return state is CashSelected ? state.cashEntity : null;
  }
}
