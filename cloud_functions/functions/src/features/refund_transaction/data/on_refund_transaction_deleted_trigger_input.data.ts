import { FireStoreTriggerModel } from './firestore_trigger_model';
import { TriggerActionType, TriggerEventType } from '../enums';

export const onRefundTransactionDeletedTriggerInput: FireStoreTriggerModel = {
  triggerName: 'onRefundTransactionDeleted',
  eventType: TriggerEventType.onDocumentDeleted,
  documentPath: 'shops/{shopId}/refund_transactions/{refundId}',
  actions: [
    
  ],
};