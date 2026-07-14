import 'package:shop/domain/entities/shop_entity.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:shop/domain/entities/public_shop_entity.dart';

import 'package:shop/domain/entities/business_settings_entity.dart';

import 'package:shop/domain/entities/system_status_entity.dart';

import 'package:subscription/domain/entities/current_subscription_entity.dart';

import 'package:subscription/domain/entities/access_control_entity.dart';

import 'package:shop/domain/entities/shop_metrics_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<ShopEntity> fakeShops = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return ShopEntity(
    ownerId: "ownerId_$i",
    id: "Shop_$i",
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    contact: ContactEntity(),
    address: AddressEntity(),
    publicProfile: PublicShopEntity(),
    businessSettings: BusinessSettingsEntity(),
    systemStatus: SystemStatusEntity(),
    currentSubscription: CurrentSubscriptionEntity(),
    accessControl: AccessControlEntity(),
    shopMetrics: ShopMetricsEntity(),
  );
});
