import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onDeliveryOrderDeletedTriggerInput } from '../data/on_delivery_order_deleted_trigger_input.data';

export const onDeliveryOrderDeleted = onDocumentDeleted(
  'shops/{shopId}/deliveries/{deliveryId}/delivery_orders/{deliveryOrderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onDeliveryOrderDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onDeliveryOrderDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onDeliveryOrderDeleted executed successfully.');
  }
);