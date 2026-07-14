import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopDeliveryCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopDeliveryCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/deliveries/{deliveryId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}/orders/{orderId}',
        
        'users/{customerId}/orders/{orderId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'deliveryId', to: 'deliveryIds' },
        
        { from: 'shipped', to: 'deliveryStatus' },
        
        { from: '{riderSnapshot}', to: 'rider' },
        
        { from: 'assignedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'riders/{riderId}/deliveries/{deliveryId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'deliveryId', to: 'deliveryId' },
        
        { from: 'shop', to: 'shop' },
        
        { from: 'assigned', to: 'deliveryStatus' },
        
        { from: 'assignedAt', to: 'assignedAt' },
        
        { from: 'orderIds', to: 'orderIds' },
        
        { from: 'orders', to: 'orders' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/analytics/years/{yearId}/dates/{dateId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}',
        
        'riders/{riderId}',
        
        'riders/{riderId}/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalDeliveries',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'riders/{riderId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'New Delivery Assigned',
        
        body: 'You have a new delivery request.',
        
        
        
        routerPaths: [
          
          '/deliveryDetails'
          
        ],
        
        
        tag: 'delivery_assigned',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};