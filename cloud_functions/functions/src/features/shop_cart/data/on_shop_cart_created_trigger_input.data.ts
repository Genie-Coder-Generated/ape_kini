import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onShopCartCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onShopCartCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/carts/{supplierId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalCarts',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: '',
          to: 'totalShopCarts',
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
        
        'global/analytics/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'createdAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};