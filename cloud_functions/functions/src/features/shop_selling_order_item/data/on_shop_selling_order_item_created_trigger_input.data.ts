import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopSellingOrderItemCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopSellingOrderItemCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/orders/{orderId}/order_items/{orderItemId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/orders/{orderId}'
        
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
          to: 'totalDiscount',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'totalVat',
          to: 'totalVat',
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
        
        'shops/{shopId}/orders/{orderId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'addedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};