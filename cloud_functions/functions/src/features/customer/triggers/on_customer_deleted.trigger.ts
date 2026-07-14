import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerDeletedTriggerInput } from '../data/on_customer_deleted_trigger_input.data';

export const onCustomerDeleted = onDocumentDeleted(
  'shops/{shopId}/customers/{customerId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onCustomerDeleted executed successfully.');
  }
);