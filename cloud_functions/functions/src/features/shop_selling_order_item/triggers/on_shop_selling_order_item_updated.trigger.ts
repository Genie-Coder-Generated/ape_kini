import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopSellingOrderItemUpdatedTriggerInput } from '../data/on_shop_selling_order_item_updated_trigger_input.data';

export const onShopSellingOrderItemUpdated = onDocumentUpdated(
  'shops/{shopId}/orders/{orderId}/order_items/{orderItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopSellingOrderItemUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopSellingOrderItemUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onShopSellingOrderItemUpdated executed successfully.');
  }
);