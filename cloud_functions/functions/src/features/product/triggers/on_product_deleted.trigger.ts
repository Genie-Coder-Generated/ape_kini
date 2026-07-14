import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onProductDeletedTriggerInput } from '../data/on_product_deleted_trigger_input.data';

export const onProductDeleted = onDocumentDeleted(
  'shops/{shopId}/products/{productId}',
  async (event, context) => {
    console.log('🔥 Trigger: onProductDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onProductDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onProductDeleted executed successfully.');
  }
);