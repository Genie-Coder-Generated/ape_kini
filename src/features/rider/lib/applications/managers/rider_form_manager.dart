import 'package:rider/data/enums/vehicle_type.dart';

import 'package:rider/domain/entities/rider_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class RiderFormManager {
  RiderFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.vehicleNumberFieldCubit,
    required this.phoneFieldCubit,
    required this.currentOrdersFieldCubit,
    required this.completedDeliveriesFieldCubit,
    required this.ratingFieldCubit,
    required this.isAvailableSwitchCubit,
    required this.addressFormManager,
    required this.vehicleTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit vehicleNumberFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  final TextFieldCubit currentOrdersFieldCubit;

  final TextFieldCubit completedDeliveriesFieldCubit;

  final TextFieldCubit ratingFieldCubit;

  final SwitchCubit isAvailableSwitchCubit;

  final AddressFormManager addressFormManager;

  final EnumOptionCubit<VehicleType> vehicleTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get vehicleNumberCubit => vehicleNumberFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  TextFieldCubit get currentOrdersCubit => currentOrdersFieldCubit;

  TextFieldCubit get completedDeliveriesCubit => completedDeliveriesFieldCubit;

  TextFieldCubit get ratingCubit => ratingFieldCubit;

  SwitchCubit get isAvailableCubit => isAvailableSwitchCubit;

  AddressFormManager get addressManager => addressFormManager;

  EnumOptionCubit<VehicleType> get vehicleTypeCubit => vehicleTypeFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  String? get vehicleNumber => vehicleNumberFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  int? get currentOrders => currentOrdersFieldCubit.state.value?.toInt();

  int? get completedDeliveries =>
      completedDeliveriesFieldCubit.state.value?.toInt();

  double? get rating => ratingFieldCubit.state.value?.toDouble();

  bool? get isAvailable => isAvailableSwitchCubit.state.value;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  VehicleType? get vehicleType =>
      vehicleTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      nameFieldCubit.validate(force: isCreating),
      phoneFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    vehicleNumberFieldCubit.clear();

    phoneFieldCubit.clear();

    currentOrdersFieldCubit.clear();

    completedDeliveriesFieldCubit.clear();

    ratingFieldCubit.clear();

    isAvailableSwitchCubit.clear();

    addressFormManager.clear();

    vehicleTypeFieldCubit.unSelectOption();

    debugPrint('RiderFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n vehicleNumber: ${vehicleNumberFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}'
        '\n currentOrders: ${currentOrdersFieldCubit.state.value}'
        '\n completedDeliveries: ${completedDeliveriesFieldCubit.state.value}'
        '\n rating: ${ratingFieldCubit.state.value}'
        '\n isAvailable: ${isAvailableSwitchCubit.state.value}'
        '\n vehicleType: ${vehicleTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get RiderEntity from form -------
  RiderEntity? getRiderEntity({
    String? riderId,
  }) {
    // Validation is only required if creating a new rider
    final bool isCreating = riderId == null;

    if (!validate(isCreating: isCreating)) return null;

    return RiderEntity(
      id: riderId,
      imgUrl: imgUrl,
      name: name,
      vehicleNumber: vehicleNumber,
      phone: phone,
      currentOrders: currentOrders,
      completedDeliveries: completedDeliveries,
      rating: rating,
      isAvailable: isAvailable,
      cratedAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      address: address,
      vehicleType: vehicleType,
    );
  }
}
