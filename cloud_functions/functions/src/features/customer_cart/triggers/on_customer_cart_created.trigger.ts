import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerCartCreatedTriggerInput } from '../data/on_customer_cart_created_trigger_input.data';

export const onCustomerCartCreated = onDocumentCreated(
  'users/{userId}/carts/{shopId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerCartCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerCartCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onCustomerCartCreated executed successfully.');
  }
);