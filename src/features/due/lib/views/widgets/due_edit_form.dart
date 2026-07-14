import 'package:flutter/material.dart';
import 'package:due/constants/due_txt_const.dart';
import 'due_text_field.dart';
import 'due_form_submit_button.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/view_models/edit_due_cubit/edit_due_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';




import 'package:due/views/widgets/due_image_picker.dart';



    
    
    
    
    
    
    
    
    
    
    
    
        import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';
    
    
    
        import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
        import 'package:intl/intl.dart';
    
    
    
        import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
        import 'package:intl/intl.dart';
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
        import 'package:intl/intl.dart';


class DueEditForm extends StatelessWidget {
  const DueEditForm({super.key, this.due});

  final DueEntity? due;

  @override
  Widget build(BuildContext context) {
    final editDueCubit = context.read<EditDueCubit>();
    final formKey = editDueCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey, 
        autovalidateMode: AutovalidateMode.onUserInteraction, 
        onPopInvokedWithResult: (_, _) =>
            context.read<EditDueCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editDueCubit.state.isUpdate || due?.id != null
                  ? DueTxtConst.updateDue
                  : DueTxtConst.newDue,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          
            
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- Due Img Url Picker -------
                  DueImagePicker(
                    imgUrl: due?.imgUrl,
                    onChanged: context.read<EditDueCubit>().imgUrlFieldCubit.selectImage,
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- Due Details input Field -------
                  DueTextField(
                    labelText: DueTxtConst.dueDetails,
                    hintText: DueTxtConst.enterDueDetails,
                    fieldCubit: editDueCubit.detailsFieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- Due Amount input Field -------
                  DueTextField(
                    labelText: DueTxtConst.dueAmount,
                    hintText: DueTxtConst.enterDueAmount,
                    fieldCubit: editDueCubit.amountFieldCubit,
                    
                      keyboardType: TextInputType.number,
                    
                  ),
                
              
            
              
            
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- Due Created By ID input Field -------
                  DueTextField(
                    labelText: DueTxtConst.dueCreatedById,
                    hintText: DueTxtConst.enterDueCreatedById,
                    fieldCubit: editDueCubit.createdByIdFieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- Due Created By Name input Field -------
                  DueTextField(
                    labelText: DueTxtConst.dueCreatedByName,
                    hintText: DueTxtConst.enterDueCreatedByName,
                    fieldCubit: editDueCubit.createdByNameFieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
                  // ----- Due Created By Phone Number, input Field -------
                  DueTextField(
                    labelText: DueTxtConst.dueCreatedByPhoneNumber,,
                    hintText: DueTxtConst.enterDueCreatedByPhoneNumber,,
                    fieldCubit: editDueCubit.createdByPhoneNumber,FieldCubit,
                    
                  ),
                
              
            
              
                
                
                
                
                
                
                
                
                

                
              
            
              
                
                
                
                
                
                
                
                
                

                
              
            
            
            const SizedBox(height: 8),
            
            DueFormSubmitButton(dueId: due?.id),
            
          ],
        ),
      ),
    );
  }
}