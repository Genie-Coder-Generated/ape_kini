import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopDeliveryDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopDeliveryDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
  documentPath: 'shops/{shopId}/deliveries/{deliveryId}',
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