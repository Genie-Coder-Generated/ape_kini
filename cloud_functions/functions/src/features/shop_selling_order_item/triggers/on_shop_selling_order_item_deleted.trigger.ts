import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopSellingOrderItemDeletedTriggerInput } from '../data/on_shop_selling_order_item_deleted_trigger_input.data';

export const onShopSellingOrderItemDeleted = onDocumentDeleted(
  'shops/{shopId}/orders/{orderId}/order_items/{orderItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopSellingOrderItemDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopSellingOrderItemDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopSellingOrderItemDeleted executed successfully.');
  }
);