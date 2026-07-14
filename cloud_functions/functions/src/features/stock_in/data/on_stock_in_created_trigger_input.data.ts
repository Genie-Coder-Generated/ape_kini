import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onStockInCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onStockInCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/stock_ins/{stockInId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/products/{productId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'quantityInBaseUnit',
          to: 'availableQty',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    }
    
  ],
};