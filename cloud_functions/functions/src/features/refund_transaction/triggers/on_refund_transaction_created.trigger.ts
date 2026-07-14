import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRefundTransactionCreatedTriggerInput } from '../data/on_refund_transaction_created_trigger_input.data';

export const onRefundTransactionCreated = onDocumentCreated(
  'shops/{shopId}/refund_transactions/{refundId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRefundTransactionCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRefundTransactionCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onRefundTransactionCreated executed successfully.');
  }
);
import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRefundTransactionCreatedTriggerInput } from '../data/on_refund_transaction_created_trigger_input.data';

export const onRefundTransactionCreated = onDocumentCreated(
  'shops/{shopId}/refund_transactions/{refundId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRefundTransactionCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRefundTransactionCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onRefundTransactionCreated executed successfully.');
  }
);
import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRefundTransactionCreatedTriggerInput } from '../data/on_refund_transaction_created_trigger_input.data';

export const onRefundTransactionCreated = onDocumentCreated(
  'shops/{shopId}/refund_transactions/{refundId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRefundTransactionCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRefundTransactionCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onRefundTransactionCreated executed successfully.');
  }
);