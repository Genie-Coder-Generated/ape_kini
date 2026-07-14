import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopSellingOrderUpdatedTriggerInput } from '../data/on_shop_selling_order_updated_trigger_input.data';

export const onShopSellingOrderUpdated = onDocumentUpdated(
  'shops/{shopId}/orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopSellingOrderUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopSellingOrderUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onShopSellingOrderUpdated executed successfully.');
  }
);