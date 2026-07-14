import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopOrderToSupplierCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopOrderToSupplierCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{supplierId}/orders/{orderId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{supplierId}',
        
        'shops/{supplierId}/customers/{customerId}',
        
        'shops/{supplierId}/analytics/orders/years/{yearId}',
        
        'shops/{supplierId}/analytics/orders/years/{yearId}/dates/{dateId}',
        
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
        
        'shops/{shopId}',
        
        'shops/{shopId}/analytics/perches_orders/years/{yearId}',
        
        'shops/{shopId}/analytics/perches_orders/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalPerchesOrders',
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
          to: 'shopTotalOrders',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{supplierId}/analytics/orders/payment_methods/{paymentMethod}',
        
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
        
        'shops/{supplierId}/analytics/orders/locations/{deliveryAddress.city}',
        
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
        
        'shops/{shopId}',
        
        'shops/{supplierId}',
        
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