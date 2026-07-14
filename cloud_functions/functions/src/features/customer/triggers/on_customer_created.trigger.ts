import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerCreatedTriggerInput } from '../data/on_customer_created_trigger_input.data';

export const onCustomerCreated = onDocumentCreated(
  'shops/{shopId}/customers/{customerId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onCustomerCreated executed successfully.');
  }
);