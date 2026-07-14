import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/view_models/customer_search_cubit/customer_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class CustomerSearchField extends StatelessWidget {
  const CustomerSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<CustomerSearchCubit>().filterCustomers(txt),
        onTapSuffixIcon: () =>
            context.read<CustomerSearchCubit>().filterCustomers(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
