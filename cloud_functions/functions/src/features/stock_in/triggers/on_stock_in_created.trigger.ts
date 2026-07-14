import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onStockInCreatedTriggerInput } from '../data/on_stock_in_created_trigger_input.data';

export const onStockInCreated = onDocumentCreated(
  'shops/{shopId}/stock_ins/{stockInId}',
  async (event, context) => {
    console.log('🔥 Trigger: onStockInCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onStockInCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onStockInCreated executed successfully.');
  }
);