import 'package:flutter/material.dart';
import 'package:shop/constants/shop_txt_const.dart';
import 'shop_text_field.dart';
import 'shop_form_submit_button.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/view_models/edit_shop_cubit/edit_shop_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

class ShopEditForm extends StatelessWidget {
  const ShopEditForm({super.key, this.shop});

  final ShopEntity? shop;

  @override
  Widget build(BuildContext context) {
    final editShopCubit = context.read<EditShopCubit>();
    final formKey = editShopCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditShopCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editShopCubit.state.isUpdate || shop?.id != null
                  ? ShopTxtConst.updateShop
                  : ShopTxtConst.newShop,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Shop Contact Phone input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopContactPhone,
              hintText: ShopTxtConst.enterShopContactPhone,
              fieldCubit: editShopCubit.contactPhoneFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- Shop Contact Email input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopContactEmail,
              hintText: ShopTxtConst.enterShopContactEmail,
              fieldCubit: editShopCubit.contactEmailFieldCubit,
              keyboardType: TextInputType.emailAddress,
            ),

            // ----- Shop Contact Website Url input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopContactWebsiteUrl,
              hintText: ShopTxtConst.enterShopContactWebsiteUrl,
              fieldCubit: editShopCubit.contactWebsiteUrlFieldCubit,
            ),

            // ----- Shop Address Street input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopAddressStreet,
              hintText: ShopTxtConst.enterShopAddressStreet,
              fieldCubit: editShopCubit.addressStreetFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- Shop Address City input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopAddressCity,
              hintText: ShopTxtConst.enterShopAddressCity,
              fieldCubit: editShopCubit.addressCityFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- Shop Address State input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopAddressState,
              hintText: ShopTxtConst.enterShopAddressState,
              fieldCubit: editShopCubit.addressStateFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- Shop Address Area input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopAddressArea,
              hintText: ShopTxtConst.enterShopAddressArea,
              fieldCubit: editShopCubit.addressAreaFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- Shop Address Postal Code input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopAddressPostalCode,
              hintText: ShopTxtConst.enterShopAddressPostalCode,
              fieldCubit: editShopCubit.addressPostalCodeFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- Shop Address Country input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopAddressCountry,
              hintText: ShopTxtConst.enterShopAddressCountry,
              fieldCubit: editShopCubit.addressCountryFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // Pick current location
            const LocationPicker(),

            // ----- Shop Public Profile Logo Url Picker -------
            ShopImagePicker(
              imgUrl: shop?.publicProfile?.logoUrl,
              onChanged: context
                  .read<EditShopCubit>()
                  .publicProfileLogoUrlFieldCubit
                  .selectImage,
            ),

            // ----- Shop Public Profile Shop Name input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopPublicProfileShopName,
              hintText: ShopTxtConst.enterShopPublicProfileShopName,
              fieldCubit: editShopCubit.publicProfileShopNameFieldCubit,
            ),

            // ----- Shop Public Profile Description input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopPublicProfileDescription,
              hintText: ShopTxtConst.enterShopPublicProfileDescription,
              fieldCubit: editShopCubit.publicProfileDescriptionFieldCubit,
            ),

            // ----- Shop Public Profile Rating input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopPublicProfileRating,
              hintText: ShopTxtConst.enterShopPublicProfileRating,
              fieldCubit: editShopCubit.publicProfileRatingFieldCubit,
            ),

            // ----- Shop Public Profile Rating Count input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopPublicProfileRatingCount,
              hintText: ShopTxtConst.enterShopPublicProfileRatingCount,
              fieldCubit: editShopCubit.publicProfileRatingCountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Shop Public Profile Is Open Switch Button -------
            AppSwitchCard(
              title: ShopTxtConst.setShopPublicProfileIsOpen,
              activeTxt: ShopTxtConst.shopPublicProfileIsOpen,
              disableTxt: ShopTxtConst.shopNotPublicProfileIsOpen,
              onChanged: (bool value) => context
                  .read<EditShopCubit>()
                  .publicProfileIsOpenSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditShopCubit>()
                  .publicProfileIsOpenSwitchCubit
                  .state
                  .value,
            ),

            // ----- Shop Public Profile Is Online Shop Switch Button -------
            AppSwitchCard(
              title: ShopTxtConst.setShopPublicProfileIsOnlineShop,
              activeTxt: ShopTxtConst.shopPublicProfileIsOnlineShop,
              disableTxt: ShopTxtConst.shopNotPublicProfileIsOnlineShop,
              onChanged: (bool value) => context
                  .read<EditShopCubit>()
                  .publicProfileIsOnlineShopSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditShopCubit>()
                  .publicProfileIsOnlineShopSwitchCubit
                  .state
                  .value,
            ),

            // ----- Shop Public Profile Opening Time Date Time Picker -------
            AppDatePicker(
              cubit: context
                  .read<EditShopCubit>()
                  .publicProfileOpeningTimeFieldCubit,
              labelText: 'Select Public Profile Opening Time',
              placeholderText: 'Tap to pick Public Profile Opening Time',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Shop Public Profile Closing Time Date Time Picker -------
            AppDatePicker(
              cubit: context
                  .read<EditShopCubit>()
                  .publicProfileClosingTimeFieldCubit,
              labelText: 'Select Public Profile Closing Time',
              placeholderText: 'Tap to pick Public Profile Closing Time',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Shop Public Profile Is Active Switch Button -------
            AppSwitchCard(
              title: ShopTxtConst.setShopPublicProfileIsActive,
              activeTxt: ShopTxtConst.shopPublicProfileIsActive,
              disableTxt: ShopTxtConst.shopNotPublicProfileIsActive,
              onChanged: (bool value) => context
                  .read<EditShopCubit>()
                  .publicProfileIsActiveSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditShopCubit>()
                  .publicProfileIsActiveSwitchCubit
                  .state
                  .value,
            ),

            // ----- Shop Public Profile Delivery Charge input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopPublicProfileDeliveryCharge,
              hintText: ShopTxtConst.enterShopPublicProfileDeliveryCharge,
              fieldCubit: editShopCubit.publicProfileDeliveryChargeFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Shop Public Profile Minimum Order input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopPublicProfileMinimumOrder,
              hintText: ShopTxtConst.enterShopPublicProfileMinimumOrder,
              fieldCubit: editShopCubit.publicProfileMinimumOrderFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // Pick current location
            const LocationPicker(),

            // ----- Shop Public Profile Banner Url Picker -------
            ShopImagePicker(
              imgUrl: shop?.publicProfile?.bannerUrl,
              onChanged: context
                  .read<EditShopCubit>()
                  .publicProfileBannerUrlFieldCubit
                  .selectImage,
            ),

            // ----- Shop Public Profile Gallery List Picker -------
            ShopMultiImagePicker(
              imgUrls: shop?.publicProfile?.gallery,
              cubits:
                  context.read<EditShopCubit>().publicProfileGalleryFieldCubit,
            ),

            // ----- Shop Public Profile Is Verified Switch Button -------
            AppSwitchCard(
              title: ShopTxtConst.setShopPublicProfileIsVerified,
              activeTxt: ShopTxtConst.shopPublicProfileIsVerified,
              disableTxt: ShopTxtConst.shopNotPublicProfileIsVerified,
              onChanged: (bool value) => context
                  .read<EditShopCubit>()
                  .publicProfileIsVerifiedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditShopCubit>()
                  .publicProfileIsVerifiedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Shop Business Settings Delivery Charge input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopBusinessSettingsDeliveryCharge,
              hintText: ShopTxtConst.enterShopBusinessSettingsDeliveryCharge,
              fieldCubit:
                  editShopCubit.businessSettingsDeliveryChargeFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Shop Business Settings Minimum Order input Field -------
            ShopTextField(
              labelText: ShopTxtConst.shopBusinessSettingsMinimumOrder,
              hintText: ShopTxtConst.enterShopBusinessSettingsMinimumOrder,
              fieldCubit: editShopCubit.businessSettingsMinimumOrderFieldCubit,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 8),

            ShopFormSubmitButton(shopId: shop?.id),
          ],
        ),
      ),
    );
  }
}
