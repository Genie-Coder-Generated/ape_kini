import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopSellingOrderItemCreatedTriggerInput } from '../data/on_shop_selling_order_item_created_trigger_input.data';

export const onShopSellingOrderItemCreated = onDocumentCreated(
  'shops/{shopId}/orders/{orderId}/order_items/{orderItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopSellingOrderItemCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopSellingOrderItemCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopSellingOrderItemCreated executed successfully.');
  }
);