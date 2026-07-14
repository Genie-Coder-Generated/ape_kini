import 'package:user/data/enums/gender.dart';

import 'package:customer/data/enums/customer_type.dart';

import 'package:customer/domain/entities/customer_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class CustomerFormManager {
  CustomerFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.totalDueFieldCubit,
    required this.emailFieldCubit,
    required this.phoneNumberFieldCubit,
    required this.totalPaidFieldCubit,
    required this.totalPurchasesFieldCubit,
    required this.permittedDueAmountFieldCubit,
    required this.loyaltyPointsFieldCubit,
    required this.dateOfBirthFieldCubit,
    required this.lastPurchaseDateFieldCubit,
    required this.addressFormManager,
    required this.genderFieldCubit,
    required this.customerTypeFieldCubit,
    required this.notesFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit totalDueFieldCubit;

  final TextFieldCubit emailFieldCubit;

  final TextFieldCubit phoneNumberFieldCubit;

  final TextFieldCubit totalPaidFieldCubit;

  final TextFieldCubit totalPurchasesFieldCubit;

  final TextFieldCubit permittedDueAmountFieldCubit;

  final TextFieldCubit loyaltyPointsFieldCubit;

  final DateTimeCubit dateOfBirthFieldCubit;

  final DateTimeCubit lastPurchaseDateFieldCubit;

  final AddressFormManager addressFormManager;

  final EnumOptionCubit<Gender> genderFieldCubit;

  final EnumOptionCubit<CustomerType> customerTypeFieldCubit;

  final TextFieldCubit notesFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get totalDueCubit => totalDueFieldCubit;

  TextFieldCubit get emailCubit => emailFieldCubit;

  TextFieldCubit get phoneNumberCubit => phoneNumberFieldCubit;

  TextFieldCubit get totalPaidCubit => totalPaidFieldCubit;

  TextFieldCubit get totalPurchasesCubit => totalPurchasesFieldCubit;

  TextFieldCubit get permittedDueAmountCubit => permittedDueAmountFieldCubit;

  TextFieldCubit get loyaltyPointsCubit => loyaltyPointsFieldCubit;

  DateTimeCubit get dateOfBirthCubit => dateOfBirthFieldCubit;

  DateTimeCubit get lastPurchaseDateCubit => lastPurchaseDateFieldCubit;

  AddressFormManager get addressManager => addressFormManager;

  EnumOptionCubit<Gender> get genderCubit => genderFieldCubit;

  EnumOptionCubit<CustomerType> get customerTypeCubit => customerTypeFieldCubit;

  TextFieldCubit get notesCubit => notesFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  double? get totalDue => totalDueFieldCubit.state.value?.toDouble();

  String? get email => emailFieldCubit.state.value;

  String? get phoneNumber => phoneNumberFieldCubit.state.value;

  double? get totalPaid => totalPaidFieldCubit.state.value?.toDouble();

  double? get totalPurchases =>
      totalPurchasesFieldCubit.state.value?.toDouble();

  double? get permittedDueAmount =>
      permittedDueAmountFieldCubit.state.value?.toDouble();

  int? get loyaltyPoints => loyaltyPointsFieldCubit.state.value?.toInt();

  DateTime? get dateOfBirth => dateOfBirthFieldCubit.state.value;

  DateTime? get lastPurchaseDate => lastPurchaseDateFieldCubit.state.value;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  Gender? get gender => genderFieldCubit.state.selectedOption?.type;

  CustomerType? get customerType =>
      customerTypeFieldCubit.state.selectedOption?.type;

  String? get notes => notesFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      nameFieldCubit.validate(force: isCreating),
      emailFieldCubit.validate(force: isCreating),
      phoneNumberFieldCubit.validate(force: isCreating),
      permittedDueAmountFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    totalDueFieldCubit.clear();

    emailFieldCubit.clear();

    phoneNumberFieldCubit.clear();

    totalPaidFieldCubit.clear();

    totalPurchasesFieldCubit.clear();

    permittedDueAmountFieldCubit.clear();

    loyaltyPointsFieldCubit.clear();

    dateOfBirthFieldCubit.clear();

    lastPurchaseDateFieldCubit.clear();

    addressFormManager.clear();

    genderFieldCubit.unSelectOption();

    customerTypeFieldCubit.unSelectOption();

    notesFieldCubit.clear();

    debugPrint('CustomerFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n totalDue: ${totalDueFieldCubit.state.value}'
        '\n email: ${emailFieldCubit.state.value}'
        '\n phoneNumber: ${phoneNumberFieldCubit.state.value}'
        '\n totalPaid: ${totalPaidFieldCubit.state.value}'
        '\n totalPurchases: ${totalPurchasesFieldCubit.state.value}'
        '\n permittedDueAmount: ${permittedDueAmountFieldCubit.state.value}'
        '\n loyaltyPoints: ${loyaltyPointsFieldCubit.state.value}'
        '\n dateOfBirth: ${dateOfBirthFieldCubit.state.value}'
        '\n lastPurchaseDate: ${lastPurchaseDateFieldCubit.state.value}'
        '\n gender: ${genderFieldCubit.state.selectedOption?.type?.name}'
        '\n customerType: ${customerTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n notes: ${notesFieldCubit.state.value}');
  }

  /// ------- Get CustomerEntity from form -------
  CustomerEntity? getCustomerEntity({
    String? customerId,
  }) {
    // Validation is only required if creating a new customer
    final bool isCreating = customerId == null;

    if (!validate(isCreating: isCreating)) return null;

    return CustomerEntity(
      id: customerId,
      imgUrl: imgUrl,
      name: name,
      totalDue: totalDue,
      email: email,
      phoneNumber: phoneNumber,
      totalPaid: totalPaid,
      totalPurchases: totalPurchases,
      permittedDueAmount: permittedDueAmount,
      loyaltyPoints: loyaltyPoints,
      dateOfBirth: dateOfBirth,
      lastPurchaseDate: lastPurchaseDate,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      address: address,
      gender: gender,
      customerType: customerType,
      notes: notes,
    );
  }
}
