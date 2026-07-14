import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onProductCreatedTriggerInput } from '../data/on_product_created_trigger_input.data';

export const onProductCreated = onDocumentCreated(
  'shops/{shopId}/products/{productId}',
  async (event, context) => {
    console.log('🔥 Trigger: onProductCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onProductCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onProductCreated executed successfully.');
  }
);