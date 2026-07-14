import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerCartItemUpdatedTriggerInput } from '../data/on_customer_cart_item_updated_trigger_input.data';

export const onCustomerCartItemUpdated = onDocumentUpdated(
  'users/{userId}/carts/{shopId}/cart_items/{cartItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerCartItemUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerCartItemUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onCustomerCartItemUpdated executed successfully.');
  }
);