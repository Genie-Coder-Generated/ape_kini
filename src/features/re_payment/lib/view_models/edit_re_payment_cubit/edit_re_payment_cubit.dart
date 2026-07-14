import 'package:payment_transaction/data/enums/payment_method.dart';

    
  





    
     
     

        

        

    
     
     

        
            
        

        

    
     
     

        
            
        

        

    
     
     

        

        

    
     
     

        

        

    








  
    
    
    
    
    
      
      

      
      

      
      

      
      

      
      

      
      

      
      
      
      
      
      
      
    
  















    
    
    
    

    
    
    

    
    

    
    

    
    


    
    

    
    
    
    
    
    



     
     
    
    
    

    
    

    
    

    
    


    
        


    

    
    


    
    
    
        

 
    
    


     

    




    

    

    

    

    

    


    
    
    
    

    
    
    

    
    

    
    

    
    


    
    

    
    
    
    
    
    



     
     
    
    
    

    
    

    
    

    
    


    

    
    


    
    
    
        

 
    
    


     

    




    

    

    

    

    

    
































import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:re_payment/applications/data/builders/i_builder/i_re_payment_data_builder.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';
import 'package:re_payment/applications/managers/re_payment_data_manager.dart';
import 'package:re_payment/applications/managers/re_payment_form_manager.dart';


import 'package:data_parser/data_parser.dart';



import 'package:re_payment/applications/managers/re_payment_image_state_manager.dart';


import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:re_payment/re_payment.dart';

import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:staff/extensions/staff_selection_extension.dart';



part 'edit_re_payment_state.dart';

class EditRePaymentCubit extends Cubit<EditRePaymentState> {
  EditRePaymentCubit({
    required this.rePaymentFormManager,
    required this.rePaymentDataManager,
    required this.rePaymentDataBuilder,

    
        required this.rePaymentImageStateManager,
    

    required this.shopSelectionCubit, required this.customerSelectionCubit, 
    required this.receivedBySelectionCubit, 
  }) : super(const EditRePaymentState());

  // ------- Field declarations -------
  final RePaymentFormManager rePaymentFormManager;
  final RePaymentDataManager rePaymentDataManager;
  final IRePaymentDataBuilder rePaymentDataBuilder;

 
    final RePaymentImageStateManager rePaymentImageStateManager;
 

  
    final ShopSelectionCubit shopSelectionCubit;
    
    final CustomerSelectionCubit customerSelectionCubit;
    
  final StaffSelectionCubit receivedBySelectionCubit;

  
    
  
    
  
    
  
    
      
      
      

      
      

      
        ImageFieldCubit get receiptUrlFieldCubit => rePaymentFormManager.receiptUrlCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get noteFieldCubit => rePaymentFormManager.noteCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get amountFieldCubit => rePaymentFormManager.amountCubit;
      
    
  
    
  
    
  
    
      
      
      

      
      

      
        TextFieldCubit get receivedByIdFieldCubit => rePaymentFormManager.receivedByManager.idCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get receivedByNameFieldCubit => rePaymentFormManager.receivedByManager.nameCubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get receivedByPhoneNumber,FieldCubit => rePaymentFormManager.receivedByManager.phoneNumber,Cubit;
      
    
  
    
      
      
      

      
      

      
        TextFieldCubit get receivedByRoleFieldCubit => rePaymentFormManager.receivedByManager.roleCubit;
      
    
  
    
      
      
      

      
      

      
        EnumOptionCubit<PaymentMethod> get paymentMethodNameFieldCubit => rePaymentFormManager.paymentMethodManager.nameCubit;
      
    
  

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    rePaymentFormManager.clear();
    emit(const EditRePaymentState());
  }

  void initialize(RePaymentEntity? rePayment) {
    final bool isUpdate = rePayment?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id; final String? customerId = customerSelectionCubit.selectedCustomer?.id; 

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        rePaymentId: rePayment?.id,
        shopId: shopId, customerId: customerId, 
      ),
    );

    if (!isUpdate || rePayment == null) return;

    
       
    
       
    
       
    
       
         
         
         
         

         
       
    
       
         
         
         
         

         
           
             noteFieldCubit.onChanged(rePayment.note);
           
         
       
    
       
         
         
         
         

         
           
             amountFieldCubit.onChanged(rePayment.amount?.toFormattedString());
           
         
       
    
       
    
       
    
       
         
         
         
         

         
           
             receivedByIdFieldCubit.onChanged(rePayment.receivedBy?.id);
           
         
       
    
       
         
         
         
         

         
           
             receivedByNameFieldCubit.onChanged(rePayment.receivedBy?.name);
           
         
       
    
       
         
         
         
         

         
           
             receivedByPhoneNumber,FieldCubit.onChanged(rePayment.receivedBy?.phoneNumber,);
           
         
       
    
       
         
         
         
         

         
           
             receivedByRoleFieldCubit.onChanged(rePayment.receivedBy?.role);
           
         
       
    
       
         
         
         
         

         
       
    

  }

  // -------- Submit RePayment Edit Form -------------
  void submitRePaymentForm({String? rePaymentId}) {
    final isValidForm =
        (formKey.currentState?.validate() ?? false) &&
        rePaymentFormManager.validate(isCreating: rePaymentId == null);

    if (!isValidForm) {
      emit(state.copyWith(formStatus: const SubmissionFailed('RePayment Form validation failed')));
      return;
    }

    submit(rePaymentId: rePaymentId);
  }

  // ----- Save / Update the RePayment Entity -------
  Future<void> submit({String? rePaymentId}) async {
    final RePaymentFormData? rePaymentFormData = _buildRePaymentFormData(rePaymentId: rePaymentId);

    if (rePaymentFormData == null) {
      emit(state.copyWith(formStatus: const SubmissionFailed('Invalid RePayment Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (rePaymentId == null) {
        rePaymentId = await rePaymentDataManager.saveRePaymentInfo(rePaymentFormData: rePaymentFormData);
      } else {
        await rePaymentDataManager.updateRePaymentInfo(rePaymentFormData: rePaymentFormData);
      }

      
        
          
        
          
        
          
        
          
            

            
            
            

            await rePaymentImageStateManager.uploadImage(
              rePaymentId: rePaymentId,
              shopId: state.shopId, customerId: state.customerId, 
              pickedFile: rePaymentFormManager.receiptUrlPickedFile,
              cubit: receiptUrlFieldCubit,
            );
          
        
          
        
          
        
          
        
          
        
          
        
          
        
          
        
          
        
          
        
      

      

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  RePaymentFormData? _buildRePaymentFormData({String? rePaymentId}) {
    final RePaymentEntity? rePaymentEntity = rePaymentFormManager.getRePaymentEntity(
      rePaymentId: rePaymentId ??  state.rePaymentId,
      receivedBy: receivedBySelectionCubit.selectedStaff, 
    );

    return rePaymentDataBuilder.buildFormData(
      rePaymentEntity: rePaymentEntity,
      shopId: state.shopId, customerId: state.customerId, 
    );
  }
}