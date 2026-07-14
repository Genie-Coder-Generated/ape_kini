import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onRefundTransactionCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onRefundTransactionCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/refund_transactions/{refundId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/selling_unit_revenues/{sellingUnitId}',
        
        'global/revenues/',
        
        'global/revenues/years/{yearId}',
        
        'global/revenues/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'refundDiscount',
          to: 'refundDiscount',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'refundDiscount',
          to: 'finalDiscount',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'refundVat',
          to: 'refundVat',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'refundVat',
          to: 'finalVat',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'refundAmount',
          to: 'refundAmount',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'refundAmount',
          to: 'finalRevenue',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'profitReversed',
          to: 'refundProfitLoss',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'profitReversed',
          to: 'finalProfit',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: '',
          to: 'totalRefundTransactions',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/products/{productId}/batches/{batchId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'refundBatches.quantityInBaseUnit',
          to: 'remainingQuantityInBaseUnit',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/selling_unit_revenues/{sellingUnitId}',
        
        'global/revenues/',
        
        'global/revenues/years/{yearId}',
        
        'global/revenues/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'refundedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Refund Processed',
        
        body: 'Your refund has been successfully processed.',
        
        
        
        routerPaths: [
          
          '/refundDetails'
          
        ],
        
        
        tag: 'refund_created',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};
import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onRefundTransactionCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onRefundTransactionCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/refund_transactions/{refundId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/selling_unit_revenues/{sellingUnitId}',
        
        'global/revenues/',
        
        'global/revenues/years/{yearId}',
        
        'global/revenues/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'refundDiscount',
          to: 'refundDiscount',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'refundDiscount',
          to: 'finalDiscount',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'refundVat',
          to: 'refundVat',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'refundVat',
          to: 'finalVat',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'refundAmount',
          to: 'refundAmount',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'refundAmount',
          to: 'finalRevenue',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'profitReversed',
          to: 'refundProfitLoss',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'profitReversed',
          to: 'finalProfit',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: '',
          to: 'totalRefundTransactions',
          , amount: 1
          , operation: 'delta'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/products/{productId}/batches/{batchId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'refundBatches.quantityInBaseUnit',
          to: 'remainingQuantityInBaseUnit',
          , amount: 1
          , operation: 'delta'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/selling_unit_revenues/{sellingUnitId}',
        
        'global/revenues/',
        
        'global/revenues/years/{yearId}',
        
        'global/revenues/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'refundedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Refund Processed',
        
        body: 'Your refund has been successfully processed.',
        
        
        
        routerPaths: [
          
          '/refundDetails'
          
        ],
        
        
        tag: 'refund_created',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};
import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onRefundTransactionCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onRefundTransactionCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/refund_transactions/{refundId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/selling_unit_revenues/{sellingUnitId}',
        
        'global/revenues/',
        
        'global/revenues/years/{yearId}',
        
        'global/revenues/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'refundDiscount',
          to: 'refundDiscount',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'refundDiscount',
          to: 'finalDiscount',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'refundVat',
          to: 'refundVat',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'refundVat',
          to: 'finalVat',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'refundAmount',
          to: 'refundAmount',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'refundAmount',
          to: 'finalRevenue',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'profitReversed',
          to: 'refundProfitLoss',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'profitReversed',
          to: 'finalProfit',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: '',
          to: 'totalRefundTransactions',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/products/{productId}/batches/{batchId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'refundBatches.quantityInBaseUnit',
          to: 'remainingQuantityInBaseUnit',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/revenues/{refundedAt:date}',
        
        'shops/{shopId}/products/{productId}/selling_unit_revenues/{sellingUnitId}',
        
        'global/revenues/',
        
        'global/revenues/years/{yearId}',
        
        'global/revenues/years/{yearId}/dates/{dateId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'refundedAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    },
    
    {
      triggerActionType: TriggerActionType.sendNotification,

      

      

      

      

      

      

      
      notificationPayload: {
        title: 'Refund Processed',
        
        body: 'Your refund has been successfully processed.',
        
        
        
        routerPaths: [
          
          '/refundDetails'
          
        ],
        
        
        tag: 'refund_created',
        
        
        type: 'fcm',
        
      },
      
    }
    
  ],
};