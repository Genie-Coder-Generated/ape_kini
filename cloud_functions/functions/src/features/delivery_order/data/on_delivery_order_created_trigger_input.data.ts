import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onDeliveryOrderCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onDeliveryOrderCreated',
  eventType: TriggerEventType.onDocumentCreated,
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
          from: 'totalPrice',
          to: 'totalPrice',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'deliveryCharge',
          to: 'deliveryCharge',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'riderCommission',
          to: 'riderCommission',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: '',
          to: 'activeDeliveryOrders',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/analytics/years/{yearId}/dates/{dateId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}',
        
        'riders/{riderId}',
        
        'riders/{riderId}/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalDeliveryOrders',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    }
    
  ],
};