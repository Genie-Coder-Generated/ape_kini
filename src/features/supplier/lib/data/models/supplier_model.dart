import 'package:json_annotation/json_annotation.dart';
import 'package:supplier/domain/entities/supplier_entity.dart';
// import 'package:supplier/supplier.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Supplier entity from json and to json
part 'supplier_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierModel extends SupplierEntity {
  const SupplierModel({
    super.name,
    super.companyName,
    super.companyAddress,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SupplierModelToJson(this);
}
