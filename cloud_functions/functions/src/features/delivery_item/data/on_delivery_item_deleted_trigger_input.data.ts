import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDeliveryItemDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDeliveryItemDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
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
          , operation: 'decrement'
        },
        
        {
          from: 'deliveredQuantityTotalDiscount',
          to: 'discountTotal',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'deliveredQuantityTotalVat',
          to: 'vatTotal',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'deliveredQuantityGrandTotal',
          to: 'grandTotal',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'deliveredQuantityTotalWeight',
          to: 'totalWeight',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'deliveredQuantityDeliveredQty',
          to: 'totalQuantity',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: '',
          to: 'deliveredQuantityTotalItems',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};