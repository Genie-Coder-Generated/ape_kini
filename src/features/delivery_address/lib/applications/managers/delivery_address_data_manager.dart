import 'package:delivery_address/applications/data/models/delivery_address_delete_data.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';
import 'package:delivery_address/constants/delivery_address_txt_const.dart';
import 'package:delivery_address/domain/usecases/delete_delivery_address.dart';
import 'package:delivery_address/domain/usecases/save_delivery_address.dart';
import 'package:delivery_address/domain/usecases/update_delivery_address.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class DeliveryAddressDataManager {
  final SaveDeliveryAddress saveDeliveryAddress;
  final UpdateDeliveryAddress updateDeliveryAddress;
  final DeleteDeliveryAddress deleteDeliveryAddress;

  DeliveryAddressDataManager({
    required this.saveDeliveryAddress,
    required this.updateDeliveryAddress,
    required this.deleteDeliveryAddress,
  });

  Future<String?> saveDeliveryAddressInfo({
    required DeliveryAddressFormData deliveryAddressFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveDeliveryAddress(
      deliveryAddressFormData,
    );

    return eitherResponse.handleReport(
      successMsg: DeliveryAddressTxtConst.deliveryAddressSavedSuccessfully,
    );
  }

  Future<void> updateDeliveryAddressInfo({
    required DeliveryAddressFormData deliveryAddressFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateDeliveryAddress(
      deliveryAddressFormData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryAddressTxtConst.deliveryAddressUpdatedSuccessfully,
    );
  }

  Future<void> deleteDeliveryAddressInfo({
    required DeliveryAddressDeleteData deliveryAddressDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteDeliveryAddress(
      deliveryAddressDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryAddressTxtConst.deliveryAddressDeletedSuccessfully,
    );
  }
}
