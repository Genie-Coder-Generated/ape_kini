import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopDeliveryUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopDeliveryUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{shopId}/deliveries/{deliveryId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'users/{customerId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Delivery Picked',
        
        body: 'Your delivery is on the way.',
        
        
        
        
        tag: 'delivery_rider_picked',
        
        
        type: 'fcm',
        
      },
      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'riders/{riderId}/orders/{orderId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'order.proofOfDeliveryImgUrl', to: 'order.proofOfDeliveryImgUrl' },
        
        { from: 'order.customerSignatureImgUrl', to: 'order.customerSignatureImgUrl' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'riders/{rider.id}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'completedDeliveries',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: '',
          to: 'completedDeliveries',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    }
    
  ],
};