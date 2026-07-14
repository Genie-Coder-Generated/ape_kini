import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDueDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDueDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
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
          , operation: 'decrement'
        },
        
        {
          from: '',
          to: 'totalDueTransactions',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Due Received',
        
        body: 'Your Due has been successfully recorded.',
        
        
        
        routerPaths: [
          
          '/dueScreen'
          
        ],
        
        
        tag: 'due_deleted',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};