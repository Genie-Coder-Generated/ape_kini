import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerCartItemCreatedTriggerInput } from '../data/on_customer_cart_item_created_trigger_input.data';

export const onCustomerCartItemCreated = onDocumentCreated(
  'users/{userId}/carts/{shopId}/cart_items/{cartItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerCartItemCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerCartItemCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onCustomerCartItemCreated executed successfully.');
  }
);