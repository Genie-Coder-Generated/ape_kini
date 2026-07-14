import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onDeliveryItemDeletedTriggerInput } from '../data/on_delivery_item_deleted_trigger_input.data';

export const onDeliveryItemDeleted = onDocumentDeleted(
  'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}/delivery_items/{deliveryItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onDeliveryItemDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onDeliveryItemDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onDeliveryItemDeleted executed successfully.');
  }
);