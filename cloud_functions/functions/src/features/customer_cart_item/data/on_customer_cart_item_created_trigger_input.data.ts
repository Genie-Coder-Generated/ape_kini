import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onCustomerCartItemCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onCustomerCartItemCreated',
  eventType: TriggerEventType.onDocumentCreated,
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
          , operation: 'increment'
        },
        
        {
          from: 'totalDiscount',
          to: 'discountTotal',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'totalVat',
          to: 'vatTotal',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'grandTotal',
          to: 'grandTotal',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'totalWeight',
          to: 'totalWeight',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: '',
          to: 'totalItems',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'users/{userId}/carts/{shopId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'addedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};