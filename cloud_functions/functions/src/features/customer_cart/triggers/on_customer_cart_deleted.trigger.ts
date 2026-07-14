import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerCartDeletedTriggerInput } from '../data/on_customer_cart_deleted_trigger_input.data';

export const onCustomerCartDeleted = onDocumentDeleted(
  'users/{userId}/carts/{shopId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerCartDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerCartDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onCustomerCartDeleted executed successfully.');
  }
);