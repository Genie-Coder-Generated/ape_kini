import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:staff/domain/entities/staff_entity.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class RePaymentFormManager {
  RePaymentFormManager({
    required this.receiptUrlFieldCubit,
    required this.noteFieldCubit,
    required this.amountFieldCubit,
    required this.paymentMethodFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit receiptUrlFieldCubit;

  final TextFieldCubit noteFieldCubit;

  final TextFieldCubit amountFieldCubit;

  final EnumOptionCubit<PaymentMethod> paymentMethodFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get receiptUrlCubit => receiptUrlFieldCubit;

  TextFieldCubit get noteCubit => noteFieldCubit;

  TextFieldCubit get amountCubit => amountFieldCubit;

  EnumOptionCubit<PaymentMethod> get paymentMethodCubit =>
      paymentMethodFieldCubit;

  // ------- Value getters -------

  String? get receiptUrl => receiptUrlFieldCubit.state.imageUrl;
  XFile? get receiptUrlPickedFile => receiptUrlFieldCubit.state.pickedFile;

  String? get note => noteFieldCubit.state.value;

  double? get amount => amountFieldCubit.state.value?.toDouble();

  PaymentMethod? get paymentMethod =>
      paymentMethodFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      amountFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    receiptUrlFieldCubit.clear();

    noteFieldCubit.clear();

    amountFieldCubit.clear();

    paymentMethodFieldCubit.unSelectOption();

    debugPrint('RePaymentFormManager | clear |'
        '\n receiptUrlPickedFile: ${receiptUrlFieldCubit.state.pickedFile?.path}'
        '\n note: ${noteFieldCubit.state.value}'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n paymentMethod: ${paymentMethodFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get RePaymentEntity from form -------
  RePaymentEntity? getRePaymentEntity({
    String? rePaymentId,
    StaffEntity? receivedBy,
  }) {
    // Validation is only required if creating a new rePayment
    final bool isCreating = rePaymentId == null;

    if (!validate(isCreating: isCreating)) return null;

    return RePaymentEntity(
      id: rePaymentId,
      receiptUrl: receiptUrl,
      note: note,
      amount: amount,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      receivedBy: receivedBy,
      paymentMethod: paymentMethod,
    );
  }
}
