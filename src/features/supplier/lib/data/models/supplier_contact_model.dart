import 'package:json_annotation/json_annotation.dart';
import 'package:supplier/domain/entities/supplier_contact_entity.dart';
// import 'package:supplier/supplier.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Supplier entity from json and to json
part 'supplier_contact_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierContactModel extends SupplierContactEntity {
  const SupplierContactModel({
    super.contactPerson,
    super.designation,
    super.email,
    super.phone,
  });

  factory SupplierContactModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierContactModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SupplierContactModelToJson(this);
}
