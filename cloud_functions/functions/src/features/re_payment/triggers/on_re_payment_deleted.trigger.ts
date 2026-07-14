import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRePaymentDeletedTriggerInput } from '../data/on_re_payment_deleted_trigger_input.data';

export const onRePaymentDeleted = onDocumentDeleted(
  'shops/{shopId}/customers/{customerId}/re_payments/{rePaymentId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRePaymentDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRePaymentDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onRePaymentDeleted executed successfully.');
  }
);