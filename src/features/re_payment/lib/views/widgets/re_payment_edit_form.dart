import 'package:flutter/material.dart';
import 'package:re_payment/constants/re_payment_txt_const.dart';
import 're_payment_text_field.dart';
import 're_payment_form_submit_button.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/view_models/edit_re_payment_cubit/edit_re_payment_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';




import 'package:re_payment/views/widgets/re_payment_image_picker.dart';



    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';
    
    
    
        import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
        import 'package:intl/intl.dart';
    
    
    
        import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
        import 'package:intl/intl.dart';
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    


class RePaymentEditForm extends StatelessWidget {
  const RePaymentEditForm({super.key, this.rePayment});

  final RePaymentEntity? rePayment;

  @override
  Widget build(BuildContext context) {
    final editRePaymentCubit = context.read<EditRePaymentCubit>();
    final formKey = editRePaymentCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey, 
        autovalidateMode: AutovalidateMode.onUserInteraction, 
        onPopInvokedWithResult: (_, _) =>
            context.read<EditRePaymentCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editRePaymentCubit.state.isUpdate || rePayment?.id != null
                  ? RePaymentTxtConst.updateRePayment
                  : RePaymentTxtConst.newRePayment,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          
            
              
            
              
            
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- RePayment Receipt Url Picker -------
                  RePaymentImagePicker(
                    imgUrl: rePayment?.receiptUrl,
                    onChanged: context.read<EditRePaymentCubit>().receiptUrlFieldCubit.selectImage,
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- RePayment Note input Field -------
                  RePaymentTextField(
                    labelText: RePaymentTxtConst.rePaymentNote,
                    hintText: RePaymentTxtConst.enterRePaymentNote,
                    fieldCubit: editRePaymentCubit.noteFieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- RePayment Amount input Field -------
                  RePaymentTextField(
                    labelText: RePaymentTxtConst.rePaymentAmount,
                    hintText: RePaymentTxtConst.enterRePaymentAmount,
                    fieldCubit: editRePaymentCubit.amountFieldCubit,
                    
                      keyboardType: TextInputType.number,
                    
                  ),
                
              
            
              
            
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- RePayment Received By ID input Field -------
                  RePaymentTextField(
                    labelText: RePaymentTxtConst.rePaymentReceivedById,
                    hintText: RePaymentTxtConst.enterRePaymentReceivedById,
                    fieldCubit: editRePaymentCubit.receivedByIdFieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- RePayment Received By Name input Field -------
                  RePaymentTextField(
                    labelText: RePaymentTxtConst.rePaymentReceivedByName,
                    hintText: RePaymentTxtConst.enterRePaymentReceivedByName,
                    fieldCubit: editRePaymentCubit.receivedByNameFieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- RePayment Received By Phone Number, input Field -------
                  RePaymentTextField(
                    labelText: RePaymentTxtConst.rePaymentReceivedByPhoneNumber,,
                    hintText: RePaymentTxtConst.enterRePaymentReceivedByPhoneNumber,,
                    fieldCubit: editRePaymentCubit.receivedByPhoneNumber,FieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- RePayment Received By Role input Field -------
                  RePaymentTextField(
                    labelText: RePaymentTxtConst.rePaymentReceivedByRole,
                    hintText: RePaymentTxtConst.enterRePaymentReceivedByRole,
                    fieldCubit: editRePaymentCubit.receivedByRoleFieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
              
            
            
            const SizedBox(height: 8),
            
            RePaymentFormSubmitButton(rePaymentId: rePayment?.id),
            
          ],
        ),
      ),
    );
  }
}