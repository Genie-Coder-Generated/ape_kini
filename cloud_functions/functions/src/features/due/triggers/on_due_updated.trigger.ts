import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onDueUpdatedTriggerInput } from '../data/on_due_updated_trigger_input.data';

export const onDueUpdated = onDocumentUpdated(
  'shops/{shopId}/customers/{customerId}/dues/{dueId}',
  async (event, context) => {
    console.log('🔥 Trigger: onDueUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onDueUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onDueUpdated executed successfully.');
  }
);