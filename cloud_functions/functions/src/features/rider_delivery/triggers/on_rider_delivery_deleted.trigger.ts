import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRiderDeliveryDeletedTriggerInput } from '../data/on_rider_delivery_deleted_trigger_input.data';

export const onRiderDeliveryDeleted = onDocumentDeleted(
  'riders/{riderId}/deliveries/{deliveryId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRiderDeliveryDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRiderDeliveryDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onRiderDeliveryDeleted executed successfully.');
  }
);