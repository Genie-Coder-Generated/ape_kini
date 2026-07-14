import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onRiderDeliveryUpdatedTriggerInput } from '../data/on_rider_delivery_updated_trigger_input.data';

export const onRiderDeliveryUpdated = onDocumentUpdated(
  'riders/{riderId}/deliveries/{deliveryId}',
  async (event, context) => {
    console.log('🔥 Trigger: onRiderDeliveryUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onRiderDeliveryUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onRiderDeliveryUpdated executed successfully.');
  }
);