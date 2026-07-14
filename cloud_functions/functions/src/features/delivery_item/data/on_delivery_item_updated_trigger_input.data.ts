import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDeliveryItemUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDeliveryItemUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}/delivery_items/{deliveryItemId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'deliveredQuantitySubTotal',
          to: 'subTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'deliveredQuantityTotalDiscount',
          to: 'discountTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'deliveredQuantityTotalVat',
          to: 'vatTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'deliveredQuantityGrandTotal',
          to: 'grandTotal',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'deliveredQuantityTotalWeight',
          to: 'totalWeight',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'deliveredQuantityDeliveredQty',
          to: 'totalQuantity',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'updatedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};