import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onDeliveryItemCreatedTriggerInput } from '../data/on_delivery_item_created_trigger_input.data';

export const onDeliveryItemCreated = onDocumentCreated(
  'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}/delivery_items/{deliveryItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onDeliveryItemCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onDeliveryItemCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onDeliveryItemCreated executed successfully.');
  }
);