import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRePaymentUpdatedTriggerInput } from '../data/on_re_payment_updated_trigger_input.data';

export const onRePaymentUpdated = onDocumentUpdated(
  'shops/{shopId}/customers/{customerId}/re_payments/{rePaymentId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRePaymentUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRePaymentUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onRePaymentUpdated executed successfully.');
  }
);