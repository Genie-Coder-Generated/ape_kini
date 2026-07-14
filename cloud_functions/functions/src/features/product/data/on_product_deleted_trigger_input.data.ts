import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onProductDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onProductDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
  documentPath: 'shops/{shopId}/products/{productId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/analytics/years/{yearId}',
        
        'shops/{shopId}/analytics/years/{yearId}/dates/{dateId}',
        
        'global/analytics'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalProducts',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};