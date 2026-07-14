import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onSellTransactionUpdatedTriggerInput } from '../data/on_sell_transaction_updated_trigger_input.data';

export const onSellTransactionUpdated = onDocumentUpdated(
  'shops/{shopId}/sell_transactions/{transactionId}',
  async (event, context) => {
    console.log('🔥 Trigger: onSellTransactionUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onSellTransactionUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onSellTransactionUpdated executed successfully.');
  }
);