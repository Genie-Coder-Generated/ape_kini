import 'package:document/data/enums/document_type.dart';

import 'package:document/data/enums/document_status.dart';

import 'package:document/domain/entities/document_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:date_time_converter/utils/date_time_utils.dart';

import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

List<DocumentEntity> fakeDocuments = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return DocumentEntity(
    id: "Document_$i",
    documentImage: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    documentNumber: "${faker.lorem.words(3).join(' ')} $i",
    expiryDate: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    verifiedAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    verifiedBy: ProfileEntity(),
    documentType: DocumentType
        .values[faker.randomGenerator.integer(DocumentType.values.length)],
    status: DocumentStatus
        .values[faker.randomGenerator.integer(DocumentStatus.values.length)],
    notes: "${faker.lorem.words(3).join(' ')} $i",
  );
});
