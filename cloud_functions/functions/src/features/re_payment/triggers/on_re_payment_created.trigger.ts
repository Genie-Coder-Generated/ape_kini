import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRePaymentCreatedTriggerInput } from '../data/on_re_payment_created_trigger_input.data';

export const onRePaymentCreated = onDocumentCreated(
  'shops/{shopId}/customers/{customerId}/re_payments/{rePaymentId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRePaymentCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRePaymentCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onRePaymentCreated executed successfully.');
  }
);