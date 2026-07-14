import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onRiderDeliveryDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onRiderDeliveryDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
  documentPath: 'riders/{riderId}/deliveries/{deliveryId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/metrics',
        
        'riders/{riderId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'activeDeliveries',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};