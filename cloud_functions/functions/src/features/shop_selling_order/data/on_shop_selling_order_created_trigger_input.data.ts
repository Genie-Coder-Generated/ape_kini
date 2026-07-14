import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopSellingOrderCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopSellingOrderCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/orders/{orderId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'users/{customerId}',
        
        'shops/{shopId}',
        
        'shops/{shopId}/customers/{customerId}',
        
        'shops/{shopId}/analytics/orders/years/{yearId}',
        
        'shops/{shopId}/analytics/orders/years/{yearId}/dates/{dateId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalOrders',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'customerTotalOrders',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/analytics/orders/payment_methods/{paymentMethod}',
        
        'global/analytics/payment_methods/{paymentMethod}',
        
        'global/analytics/payment_methods/{paymentMethod}/years/{yearId}',
        
        'global/analytics/payment_methods/{paymentMethod}/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'paymentMethodTotalUses',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/analytics/orders/locations/{deliveryAddress.city}',
        
        'global/analytics/locations/{deliveryAddress.city}',
        
        'global/analytics/locations/{deliveryAddress.city}/years/{yearId}',
        
        'global/analytics/locations/{deliveryAddress.city}/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'cityTotalOrders',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'users/{customerId}',
        
        'shops/{shopId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'orderedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      
      targetPaths: [
        
        'users/{shopOwnerId}'
        
      ],
      

      

      

      

      

      

      
      notificationPayload: {
        title: 'New Order Received',
        
        body: 'You have received a new order.',
        
        
        
        routerPaths: [
          
          '/sellOrderScreen'
          
        ],
        
        
        tag: 'order_created',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};