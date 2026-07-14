import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopCartItemUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopCartItemUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{shopId}/carts/{supplierId}/cart_items/{cartItemId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/carts/{supplierId}'
        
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
        
        'shops/{shopId}/carts/{supplierId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'updatedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};