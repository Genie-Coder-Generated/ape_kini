import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/view_models/edit_sell_transaction_cubit/edit_sell_transaction_cubit.dart';
import 'package:sell_transaction/view_models/sell_transaction_selection_cubit/sell_transaction_selection_cubit.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/views/widgets/sell_transaction_edit_form.dart';

class SellTransactionEditScreen extends StatelessWidget {
  const SellTransactionEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SellTransactionSelectionCubit,
        SellTransactionSelectionState>(
      builder: (context, state) {
        final SellTransactionEntity? sellTransaction =
            _getSelectedSellTransaction(state);

        return WidgetInitializer<SellTransactionEntity?>(
          args: sellTransaction,
          onInit: (entity) =>
              context.read<EditSellTransactionCubit>().initialize(entity),
          // SellTransaction Edit Form to Add or Update SellTransaction Info
          child: SellTransactionEditForm(sellTransaction: sellTransaction),
        );
      },
    );
  }

  SellTransactionEntity? _getSelectedSellTransaction(
      SellTransactionSelectionState state) {
    return state is SellTransactionSelected
        ? state.sellTransactionEntity
        : null;
  }
}
