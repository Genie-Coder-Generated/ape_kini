import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<DeliveryAddressEntity> fakeDeliveryAddresss = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return DeliveryAddressEntity(
    id: "DeliveryAddress_$i",
    label: "${faker.lorem.words(3).join(' ')} $i",
    location: LocationEntity(
      lat: faker.randomGenerator.decimal(scale: 90) * (i % 2 == 0 ? 1 : -1),
      lon: faker.randomGenerator.decimal(scale: 180) * (i % 2 == 0 ? 1 : -1),
    ),
    address: AddressEntity(),
  );
});
