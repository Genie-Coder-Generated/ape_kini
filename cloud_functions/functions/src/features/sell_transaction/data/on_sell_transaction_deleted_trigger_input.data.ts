import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onSellTransactionDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onSellTransactionDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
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
          , operation: 'decrement'
        },
        
        {
          from: 'grossProfit',
          to: 'totalGrossProfit',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'totalDiscountAmount',
          to: 'totalDiscount',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'offerFreeQuantity',
          to: 'totalOfferFreeQuantity',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'totalPaid',
          to: 'totalPaid',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'totalCost',
          to: 'totalCost',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'netRevenue',
          to: 'netRevenue',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'netProfit',
          to: 'netProfit',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'profit',
          to: 'totalProfit',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'vatAmount',
          to: 'totalVat',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: 'quantitySoldInBaseUnit',
          to: 'totalSoldQty',
          , amount: 1
          , operation: 'decrement'
        },
        
        {
          from: '',
          to: 'totalSellTransactions',
          , amount: 1
          , operation: 'decrement'
        }
        
      ],
      

      
    }
    
  ],
};