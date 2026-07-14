import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDueUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDueUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
  documentPath: 'shops/{shopId}/customers/{customerId}/dues/{dueId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/customers/{customerId}',
        
        'shops/{shopId}',
        
        'users/{customerId}/favourite_shops/{shopId}',
        
        'users/{customerId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}',
        
        'shops/{shopId}/analytics/years/{yearId}',
        
        'shops/{shopId}/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'amount',
          to: 'totalDue',
          , amount: 1
          , operation: 'delta'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}/customers/{customerId}',
        
        'shops/{shopId}',
        
        'users/{customerId}/favourite_shops/{shopId}',
        
        'users/{customerId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'updatedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Due Updated',
        
        body: 'Your Due has been successfully updated.',
        
        
        
        routerPaths: [
          
          '/dueScreen'
          
        ],
        
        
        tag: 'due_updated',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};