import 'package:customer/data/models/customer_model.dart';
import 'package:customer/domain/entities/customer_entity.dart';

abstract class ICustomerServiceFireStoreDataSource {
  Future<String?> saveCustomer({
    required CustomerModel customer,
    required String shopId,
  });

  Future<bool> updateCustomer({
    required CustomerModel customer,
    required String shopId,
  });

  Future<bool> deleteCustomer({
    required String customerId,
    required String shopId,
  });

  Future<CustomerEntity?> getCustomer({
    required String customerId,
    required String shopId,
  });

  Stream<List<CustomerEntity>>? getStreamAllCustomers({
    required String shopId,
  });
}
