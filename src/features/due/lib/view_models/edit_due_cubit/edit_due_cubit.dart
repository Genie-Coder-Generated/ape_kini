import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:due/applications/data/builders/i_builder/i_due_data_builder.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/applications/managers/due_data_manager.dart';
import 'package:due/applications/managers/due_form_manager.dart';


import 'package:data_parser/data_parser.dart';



import 'package:due/applications/managers/due_image_state_manager.dart';


import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:due/due.dart';

import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:staff/extensions/staff_selection_extension.dart';



part 'edit_due_state.dart';

class EditDueCubit extends Cubit<EditDueState> {
  EditDueCubit({
    required this.dueFormManager,
    required this.dueDataManager,
    required this.dueDataBuilder,

    
        required this.dueImageStateManager,
    

    required this.shopSelectionCubit, required this.customerSelectionCubit, 
    required this.createdBySelectionCubit, 
  }) : super(const EditDueState());

  // ------- Field declarations -------
  final DueFormManager dueFormManager;
  final DueDataManager dueDataManager;
  final IDueDataBuilder dueDataBuilder;

 
    final DueImageStateManager dueImageStateManager;
 

  
    final ShopSelectionCubit shopSelectionCubit;
    
    final CustomerSelectionCubit customerSelectionCubit;
    
  final StaffSelectionCubit createdBySelectionCubit;

  
    
  
    
      
      
      

      
      

      
        ImageFieldCubit get imgUrlFieldCubit => dueFormManager.imgUrlCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get detailsFieldCubit => dueFormManager.detailsCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get amountFieldCubit => dueFormManager.amountCubit;
      
    
  
    
  
    
  
    
      
      
      

      
      

      
        TextFieldCubit get createdByIdFieldCubit => dueFormManager.createdByManager.idCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get createdByNameFieldCubit => dueFormManager.createdByManager.nameCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get createdByPhoneNumber,FieldCubit => dueFormManager.createdByManager.phoneNumber,Cubit;
      
    
  
    
      
      
      

      
      

      
    
  
    
      
      
      

      
      

      
    
  

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    dueFormManager.clear();
    emit(const EditDueState());
  }

  void initialize(DueEntity? due) {
    final bool isUpdate = due?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id; final String? customerId = customerSelectionCubit.selectedCustomer?.id; 

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        dueId: due?.id,
        shopId: shopId, customerId: customerId, 
      ),
    );

    if (!isUpdate || due == null) return;

    
       
    
       
         
         
         
         

         
       
    
       
         
         
         
         

         
           
             detailsFieldCubit.onChanged(due.details);
           
         
       
    
       
         
         
         
         

         
           
             amountFieldCubit.onChanged(due.amount?.toFormattedString());
           
         
       
    
       
    
       
    
       
         
         
         
         

         
           
             createdByIdFieldCubit.onChanged(due.createdBy?.id);
           
         
       
    
       
         
         
         
         

         
           
             createdByNameFieldCubit.onChanged(due.createdBy?.name);
           
         
       
    
       
         
         
         
         

         
           
             createdByPhoneNumber,FieldCubit.onChanged(due.createdBy?.phoneNumber,);
           
         
       
    
       
         
         
         
         

         
       
    
       
         
         
         
         

         
       
    

  }

  // -------- Submit Due Edit Form -------------
  void submitDueForm({String? dueId}) {
    final isValidForm =
        (formKey.currentState?.validate() ?? false) &&
        dueFormManager.validate(isCreating: dueId == null);

    if (!isValidForm) {
      emit(state.copyWith(formStatus: const SubmissionFailed('Due Form validation failed')));
      return;
    }

    submit(dueId: dueId);
  }

  // ----- Save / Update the Due Entity -------
  Future<void> submit({String? dueId}) async {
    final DueFormData? dueFormData = _buildDueFormData(dueId: dueId);

    if (dueFormData == null) {
      emit(state.copyWith(formStatus: const SubmissionFailed('Invalid Due Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (dueId == null) {
        dueId = await dueDataManager.saveDueInfo(dueFormData: dueFormData);
      } else {
        await dueDataManager.updateDueInfo(dueFormData: dueFormData);
      }

      
        
          
        
          
            

            
            
            

            await dueImageStateManager.uploadImage(
              dueId: dueId,
              shopId: state.shopId, customerId: state.customerId, 
              pickedFile: dueFormManager.imgUrlPickedFile,
              cubit: imgUrlFieldCubit,
            );
          
        
          
        
          
        
          
        
          
        
          
        
          
        
          
        
          
        
          
        
      

      

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  DueFormData? _buildDueFormData({String? dueId}) {
    final DueEntity? dueEntity = dueFormManager.getDueEntity(
      dueId: dueId ??  state.dueId,
      createdBy: createdBySelectionCubit.selectedStaff, 
    );

    return dueDataBuilder.buildFormData(
      dueEntity: dueEntity,
      shopId: state.shopId, customerId: state.customerId, 
    );
  }
}