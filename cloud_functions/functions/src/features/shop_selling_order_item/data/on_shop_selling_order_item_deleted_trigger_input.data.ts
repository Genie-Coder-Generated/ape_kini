import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopSellingOrderItemDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopSellingOrderItemDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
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
          , operation: 'decrement'
        },
        
        {
          from: 'totalDiscount',
          to: 'discountTotal',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'totalVat',
          to: 'vatTotal',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'grandTotal',
          to: 'grandTotal',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'totalWeight',
          to: 'totalWeight',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: '',
          to: 'totalItems',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};