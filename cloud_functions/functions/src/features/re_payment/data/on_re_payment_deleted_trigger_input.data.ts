import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onRePaymentDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onRePaymentDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
  documentPath: 'shops/{shopId}/customers/{customerId}/re_payments/{rePaymentId}',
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
          , operation: 'increment'
        },
        
        {
          from: 'amount',
          to: 'totalPaid',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: '',
          to: 'totalPaymentTransactions',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Payment Deleted',
        
        body: 'Your payment has been removed.',
        
        
        
        routerPaths: [
          
          '/rePaymentScreen'
          
        ],
        
        
        tag: 'RePaymentCreated',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};