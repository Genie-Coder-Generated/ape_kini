import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onSellTransactionDeletedTriggerInput } from '../data/on_sell_transaction_deleted_trigger_input.data';

export const onSellTransactionDeleted = onDocumentDeleted(
  'shops/{shopId}/sell_transactions/{transactionId}',
  async (event, context) => {
    console.log('🔥 Trigger: onSellTransactionDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onSellTransactionDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onSellTransactionDeleted executed successfully.');
  }
);