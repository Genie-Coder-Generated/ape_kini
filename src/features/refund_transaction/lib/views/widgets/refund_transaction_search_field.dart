import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/view_models/refund_transaction_search_cubit/refund_transaction_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class RefundTransactionSearchField extends StatelessWidget {
  const RefundTransactionSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) => context
            .read<RefundTransactionSearchCubit>()
            .filterRefundTransactions(txt),
        onTapSuffixIcon: () => context
            .read<RefundTransactionSearchCubit>()
            .filterRefundTransactions(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
