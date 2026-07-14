import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onDeliveryItemUpdatedTriggerInput } from '../data/on_delivery_item_updated_trigger_input.data';

export const onDeliveryItemUpdated = onDocumentUpdated(
  'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}/delivery_items/{deliveryItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onDeliveryItemUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onDeliveryItemUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onDeliveryItemUpdated executed successfully.');
  }
);