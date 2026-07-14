import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';
import 'package:delivery_address/applications/data/models/delivery_address_delete_data.dart';
import 'package:delivery_address/applications/data/models/delivery_address_list_query.dart';
import 'package:delivery_address/applications/data/models/delivery_address_query.dart';

import '../../entities/delivery_address_entity.dart';

abstract class IDeliveryAddressRepository {
  Future<Either<IFailure, String>> saveDeliveryAddress(
      DeliveryAddressFormData deliveryAddressFormData);
  Future<Either<IFailure, bool>> updateDeliveryAddress(
      DeliveryAddressFormData deliveryAddressFormData);
  Future<Either<IFailure, bool>> deleteDeliveryAddress(
      DeliveryAddressDeleteData deliveryAddressDeleteData);
  Future<Either<IFailure, DeliveryAddressEntity>> getDeliveryAddress(
      DeliveryAddressQuery deliveryAddressQuery);

  Option<Stream<List<DeliveryAddressEntity>>> getStreamAllDeliveryAddresss(
      DeliveryAddressListQuery deliveryAddressListQuery);
}
