import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onDueDeletedTriggerInput } from '../data/on_due_deleted_trigger_input.data';

export const onDueDeleted = onDocumentDeleted(
  'shops/{shopId}/customers/{customerId}/dues/{dueId}',
  async (event, context) => {
    console.log('🔥 Trigger: onDueDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onDueDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onDueDeleted executed successfully.');
  }
);