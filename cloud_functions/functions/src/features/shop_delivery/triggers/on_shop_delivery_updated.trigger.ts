import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopDeliveryUpdatedTriggerInput } from '../data/on_shop_delivery_updated_trigger_input.data';

export const onShopDeliveryUpdated = onDocumentUpdated(
  'shops/{shopId}/deliveries/{deliveryId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopDeliveryUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopDeliveryUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onShopDeliveryUpdated executed successfully.');
  }
);