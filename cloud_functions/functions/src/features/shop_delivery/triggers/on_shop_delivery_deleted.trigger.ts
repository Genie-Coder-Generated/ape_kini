import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopDeliveryDeletedTriggerInput } from '../data/on_shop_delivery_deleted_trigger_input.data';

export const onShopDeliveryDeleted = onDocumentDeleted(
  'shops/{shopId}/deliveries/{deliveryId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopDeliveryDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopDeliveryDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopDeliveryDeleted executed successfully.');
  }
);