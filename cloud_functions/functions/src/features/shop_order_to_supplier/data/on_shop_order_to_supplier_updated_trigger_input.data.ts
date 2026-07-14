import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopOrderToSupplierUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopOrderToSupplierUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{supplierId}/orders/{orderId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}/orders/{orderId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'orderStatus', to: 'orderStatus' },
        
        { from: 'updatedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'shops/{shopId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Order Status Updated',
        
        body: 'Your order status has been updated.',
        
        
        
        
        tag: 'order_status_updated',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};