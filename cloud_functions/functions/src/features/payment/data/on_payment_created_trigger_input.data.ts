import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onPaymentCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onPaymentCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/customers/{customerId}/payments/{paymentId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/customers/{customerId}',
        
        'shops/{shopId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'amount',
          to: 'totalDue',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};