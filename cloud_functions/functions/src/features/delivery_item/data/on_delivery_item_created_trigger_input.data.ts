import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDeliveryItemCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDeliveryItemCreated',
  eventType: TriggerEventType.onDocumentCreated,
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
          , operation: 'increment'
        },
        
        {
          from: 'deliveredQuantityTotalDiscount',
          to: 'discountTotal',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'deliveredQuantityTotalVat',
          to: 'vatTotal',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'deliveredQuantityGrandTotal',
          to: 'grandTotal',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'deliveredQuantityTotalWeight',
          to: 'totalWeight',
          , amount: 1
          , operation: 'increment'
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
        
        { from: 'addedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};