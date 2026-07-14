import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopSellingOrderUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopSellingOrderUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{shopId}/orders/{orderId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'users/{customerId}/orders/{orderId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'orderStatus', to: 'orderStatus' },
        
        { from: 'updatedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'users/{customerId}'
        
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