import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDeliveryOrderDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDeliveryOrderDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
  documentPath: 'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'riders/{riderId}',
        
        'shops/{shopId}',
        
        'global/analytics'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'activeDeliveryOrders',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};