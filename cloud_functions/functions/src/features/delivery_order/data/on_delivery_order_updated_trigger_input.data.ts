import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDeliveryOrderUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDeliveryOrderUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}/orders/{orderId}',
        
        'users/{customerId}/orders/{orderId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'order.proofOfDeliveryImgUrl', to: 'order.proofOfDeliveryImgUrl' },
        
        { from: 'order.customerSignatureImgUrl', to: 'order.customerSignatureImgUrl' },
        
        { from: 'delivered', to: 'deliveryStatus' },
        
        { from: 'deliveredAt', to: 'deliveredAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'users/{customerId}',
        
        'shops/{shopId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Delivery Order Completed',
        
        body: 'Your order  successfully completed.',
        
        
        
        routerPaths: [
          
          '/orderDetails'
          
        ],
        
        
        tag: 'delivery_order_completed',
        
        
        type: 'fcm',
        
      },
      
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
          to: 'completedDeliveryOrders',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'riders/{riderId}',
        
        'shops/{shopId}',
        
        'global/analytics'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'activeDeliveryOrders',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};