import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onCustomerDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onCustomerDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
  documentPath: 'shops/{shopId}/customers/{customerId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}',
        
        'shops/{shopId}/analytics/years/{yearId}',
        
        'shops/{shopId}/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalCustomers',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Customer Removed',
        
        body: 'A customer has been removed from your shop.',
        
        
        
        routerPaths: [
          
          '/customers'
          
        ],
        
        
        tag: 'customer_deleted',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};