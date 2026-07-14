import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopPerchesOrderUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopPerchesOrderUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{shopId}/perches_orders/{orderId}',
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
        
        'users/{shopOwnerId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Order Cancelled',
        
        body: 'Your order has been cancelled.',
        
        
        
        
        tag: 'order_cancelled',
        
        
        type: 'fcm',
        
      },
      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'shops/{supplierId}',
        
        'shops/{shopId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Order PicUp',
        
        body: 'Your order has been PicUp.',
        
        
        
        
        tag: 'order_pickup',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};