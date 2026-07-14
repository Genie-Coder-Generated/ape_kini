import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onCustomerCartItemUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onCustomerCartItemUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'users/{userId}/carts/{shopId}/cart_items/{cartItemId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'users/{userId}/carts/{shopId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'subTotal',
          to: 'subTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'totalDiscount',
          to: 'discountTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'totalVat',
          to: 'vatTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'grandTotal',
          to: 'grandTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'totalWeight',
          to: 'totalWeight',
          , amount: 1
          , operation: 'delta'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'users/{userId}/carts/{shopId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'updatedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};