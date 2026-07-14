import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onDeliveryOrderUpdatedTriggerInput } from '../data/on_delivery_order_updated_trigger_input.data';

export const onDeliveryOrderUpdated = onDocumentUpdated(
  'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onDeliveryOrderUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onDeliveryOrderUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onDeliveryOrderUpdated executed successfully.');
  }
);