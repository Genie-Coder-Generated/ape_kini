import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onSellTransactionUpdatedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onSellTransactionUpdated',
  eventType: TriggerEventType.onDocumentUpdated,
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
          , operation: 'delta'
        },
        
        {
          from: 'grossProfit',
          to: 'totalGrossProfit',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'totalDiscountAmount',
          to: 'totalDiscount',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'offerFreeQuantity',
          to: 'totalOfferFreeQuantity',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'totalPaid',
          to: 'totalPaid',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'totalCost',
          to: 'totalCost',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'netRevenue',
          to: 'netRevenue',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'netProfit',
          to: 'netProfit',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'profit',
          to: 'totalProfit',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'vatAmount',
          to: 'totalVat',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: 'quantitySoldInBaseUnit',
          to: 'totalSoldQty',
          , amount: 1
          , operation: 'delta'
        },
        
        {
          from: '',
          to: 'totalSellTransactions',
          , amount: 1
          , operation: 'delta'
        }
        
      ],
      

      
    }
    
  ],
};