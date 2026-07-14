import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onRiderDeliveryUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onRiderDeliveryUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'riders/{riderId}/deliveries/{deliveryId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}/deliveries/{deliveryId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'RiderAccepted', to: 'deliveryStatus' },
        
        { from: 'acceptAt', to: 'acceptAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'shops/{shopId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Delivery Accepted',
        
        body: 'Your delivery is Accepted by the rider.',
        
        
        
        
        tag: 'delivery_rider_accepted',
        
        
        type: 'fcm',
        
      },
      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}/deliveries/{deliveryId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'riderPickedUp', to: 'deliveryStatus' },
        
        { from: 'pickedAt', to: 'pickedAt' }
        
      ],
      

      

      

      
    },
    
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