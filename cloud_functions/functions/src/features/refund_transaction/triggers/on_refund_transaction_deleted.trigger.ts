import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRefundTransactionDeletedTriggerInput } from '../data/on_refund_transaction_deleted_trigger_input.data';

export const onRefundTransactionDeleted = onDocumentDeleted(
  'shops/{shopId}/refund_transactions/{refundId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRefundTransactionDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRefundTransactionDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onRefundTransactionDeleted executed successfully.');
  }
);