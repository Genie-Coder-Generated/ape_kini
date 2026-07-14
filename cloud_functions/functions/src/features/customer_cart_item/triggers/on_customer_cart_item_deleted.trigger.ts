import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerCartItemDeletedTriggerInput } from '../data/on_customer_cart_item_deleted_trigger_input.data';

export const onCustomerCartItemDeleted = onDocumentDeleted(
  'users/{userId}/carts/{shopId}/cart_items/{cartItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerCartItemDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerCartItemDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onCustomerCartItemDeleted executed successfully.');
  }
);