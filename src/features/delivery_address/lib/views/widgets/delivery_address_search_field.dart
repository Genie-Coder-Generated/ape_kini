import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/view_models/delivery_address_search_cubit/delivery_address_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class DeliveryAddressSearchField extends StatelessWidget {
  const DeliveryAddressSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) => context
            .read<DeliveryAddressSearchCubit>()
            .filterDeliveryAddresss(txt),
        onTapSuffixIcon: () => context
            .read<DeliveryAddressSearchCubit>()
            .filterDeliveryAddresss(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
