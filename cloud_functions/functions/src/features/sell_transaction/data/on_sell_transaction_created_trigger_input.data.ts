import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onSellTransactionCreatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onSellTransactionCreated',
  eventType: TriggerEventType.onDocumentCreated,
  documentPath: 'shops/{shopId}/sell_transactions/{transactionId}',
  actions: [
    
    {
      triggerActionType: TriggerActionType.fieldCounter,

      
      targetPaths: [
        
        'shops/{shopId}/products/{productId}',
        
        'shops/{shopId}',
        
        'shops/{shopId}/analytics/years/{yearId}',
        
        'shops/{shopId}/analytics/years/{yearId}/dates/{dateId}',
        
        'global/analytics',
        
        'global/analytics/years/{yearId}',
        
        'global/analytics/years/{yearId}/dates/{dateId}',
        
        'shops/{shopId}/customers/{customerId}',
        
        'users/{customerId}'
        
      ],
      

      

      

      

      

      
      counterFields: [
        
        {
          from: 'grossRevenue',
          to: 'totalGrossRevenue',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'grossProfit',
          to: 'totalGrossProfit',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'totalDiscountAmount',
          to: 'totalDiscount',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'offerFreeQuantity',
          to: 'totalOfferFreeQuantity',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'totalPaid',
          to: 'totalPaid',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'totalCost',
          to: 'totalCost',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'netRevenue',
          to: 'netRevenue',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'netProfit',
          to: 'netProfit',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'profit',
          to: 'totalProfit',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'vatAmount',
          to: 'totalVat',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: 'quantitySoldInBaseUnit',
          to: 'totalSoldQty',
          , amount: 1
          , operation: 'increment'
        },
        
        {
          from: '',
          to: 'totalSellTransactions',
          , amount: 1
          , operation: 'increment'
        }
        
      ],
      

      
    },
    
    {
      triggerActionType: TriggerActionType.sync,

      
      targetPaths: [
        
        'shops/{shopId}',
        
        'shops/{shopId}/products/{productId}',
        
        'shops/{shopId}/customers/{customerId}'
        
      ],
      

      

      

      
      targetFieldMappings: [
        
        { from: 'soldAt', to: 'updatedAt' }
        
      ],
      

      

      

      
    }
    
  ],
};