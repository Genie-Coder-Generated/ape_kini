import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/view_models/sell_transaction_search_cubit/sell_transaction_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class SellTransactionSearchField extends StatelessWidget {
  const SellTransactionSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) => context
            .read<SellTransactionSearchCubit>()
            .filterSellTransactions(txt),
        onTapSuffixIcon: () => context
            .read<SellTransactionSearchCubit>()
            .filterSellTransactions(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
