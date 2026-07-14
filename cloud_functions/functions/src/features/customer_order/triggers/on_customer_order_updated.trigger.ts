import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onCustomerOrderUpdatedTriggerInput } from '../data/on_customer_order_updated_trigger_input.data';

export const onCustomerOrderUpdated = onDocumentUpdated(
  'users/{customerId}/orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onCustomerOrderUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onCustomerOrderUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onCustomerOrderUpdated executed successfully.');
  }
);