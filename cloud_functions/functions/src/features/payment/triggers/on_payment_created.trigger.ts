import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onPaymentCreatedTriggerInput } from '../data/on_payment_created_trigger_input.data';

export const onPaymentCreated = onDocumentCreated(
  'shops/{shopId}/customers/{customerId}/payments/{paymentId}',
  async (event, context) => {
    console.log('🔥 Trigger: onPaymentCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onPaymentCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onPaymentCreated executed successfully.');
  }
);