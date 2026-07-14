import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onCustomerCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onCustomerCreated',
  eventType: TriggerEventType.onDocumentCreated,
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
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}',
        
        'shops/{shopId}/analytics/years/{yearId}',
        
        'shops/{shopId}/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'createdAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'New Customer Added',
        
        body: 'A new customer has been successfully added.',
        
        
        
        routerPaths: [
          
          '/customerDetails'
          
        ],
        
        
        tag: 'customer_created',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};