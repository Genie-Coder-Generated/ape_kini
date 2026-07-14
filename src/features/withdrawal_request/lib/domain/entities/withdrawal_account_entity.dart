import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:withdrawal_request/withdrawal_request.dart';

// Auto generate WithdrawalRequest entity from json and to json
part 'withdrawal_account_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WithdrawalAccountEntity extends Equatable {
  // todo! create your required fields

  final String? accountHolderName;

  final String? accountNumber;

  final String? bankName;

  final String? branchName;

  final String? routingNumber;

  const WithdrawalAccountEntity({
    this.accountHolderName,
    this.accountNumber,
    this.bankName,
    this.branchName,
    this.routingNumber,
  });

  WithdrawalAccountEntity copyWith({
    String? accountHolderName,
    String? accountNumber,
    String? bankName,
    String? branchName,
    String? routingNumber,
  }) {
    return WithdrawalAccountEntity(
      accountHolderName: accountHolderName ?? this.accountHolderName,
      accountNumber: accountNumber ?? this.accountNumber,
      bankName: bankName ?? this.bankName,
      branchName: branchName ?? this.branchName,
      routingNumber: routingNumber ?? this.routingNumber,
    );
  }

  factory WithdrawalAccountEntity.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalAccountEntityFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalAccountEntityToJson(this);

  @override
  List<Object?> get props => [
        accountHolderName,
        accountNumber,
        bankName,
        branchName,
        routingNumber,
      ];
}
