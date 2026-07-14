import 'package:flutter/material.dart';
import 'package:delivery_address/constants/delivery_address_txt_const.dart';
import 'delivery_address_text_field.dart';
import 'delivery_address_form_submit_button.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/view_models/edit_delivery_address_cubit/edit_delivery_address_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:location_reader/views/widgets/location_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

class DeliveryAddressEditForm extends StatelessWidget {
  const DeliveryAddressEditForm({super.key, this.deliveryAddress});

  final DeliveryAddressEntity? deliveryAddress;

  @override
  Widget build(BuildContext context) {
    final editDeliveryAddressCubit = context.read<EditDeliveryAddressCubit>();
    final formKey = editDeliveryAddressCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditDeliveryAddressCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editDeliveryAddressCubit.state.isUpdate ||
                      deliveryAddress?.id != null
                  ? DeliveryAddressTxtConst.updateDeliveryAddress
                  : DeliveryAddressTxtConst.newDeliveryAddress,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- DeliveryAddress Label input Field -------
            DeliveryAddressTextField(
              labelText: DeliveryAddressTxtConst.deliveryAddressLabel,
              hintText: DeliveryAddressTxtConst.enterDeliveryAddressLabel,
              fieldCubit: editDeliveryAddressCubit.labelFieldCubit,
            ),

            // Pick current location
            const LocationPicker(),

            // ----- DeliveryAddress Address Street input Field -------
            DeliveryAddressTextField(
              labelText: DeliveryAddressTxtConst.deliveryAddressAddressStreet,
              hintText:
                  DeliveryAddressTxtConst.enterDeliveryAddressAddressStreet,
              fieldCubit: editDeliveryAddressCubit.addressStreetFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- DeliveryAddress Address Area input Field -------
            DeliveryAddressTextField(
              labelText: DeliveryAddressTxtConst.deliveryAddressAddressArea,
              hintText: DeliveryAddressTxtConst.enterDeliveryAddressAddressArea,
              fieldCubit: editDeliveryAddressCubit.addressAreaFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- DeliveryAddress Address City input Field -------
            DeliveryAddressTextField(
              labelText: DeliveryAddressTxtConst.deliveryAddressAddressCity,
              hintText: DeliveryAddressTxtConst.enterDeliveryAddressAddressCity,
              fieldCubit: editDeliveryAddressCubit.addressCityFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- DeliveryAddress Address State input Field -------
            DeliveryAddressTextField(
              labelText: DeliveryAddressTxtConst.deliveryAddressAddressState,
              hintText:
                  DeliveryAddressTxtConst.enterDeliveryAddressAddressState,
              fieldCubit: editDeliveryAddressCubit.addressStateFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- DeliveryAddress Address Postal Code input Field -------
            DeliveryAddressTextField(
              labelText:
                  DeliveryAddressTxtConst.deliveryAddressAddressPostalCode,
              hintText:
                  DeliveryAddressTxtConst.enterDeliveryAddressAddressPostalCode,
              fieldCubit: editDeliveryAddressCubit.addressPostalCodeFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- DeliveryAddress Address Country input Field -------
            DeliveryAddressTextField(
              labelText: DeliveryAddressTxtConst.deliveryAddressAddressCountry,
              hintText:
                  DeliveryAddressTxtConst.enterDeliveryAddressAddressCountry,
              fieldCubit: editDeliveryAddressCubit.addressCountryFieldCubit,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 8),

            DeliveryAddressFormSubmitButton(
                deliveryAddressId: deliveryAddress?.id),
          ],
        ),
      ),
    );
  }
}
