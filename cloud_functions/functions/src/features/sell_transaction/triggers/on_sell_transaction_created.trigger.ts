import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onSellTransactionCreatedTriggerInput } from '../data/on_sell_transaction_created_trigger_input.data';

export const onSellTransactionCreated = onDocumentCreated(
  'shops/{shopId}/sell_transactions/{transactionId}',
  async (event, context) => {
    console.log('🔥 Trigger: onSellTransactionCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onSellTransactionCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onSellTransactionCreated executed successfully.');
  }
);