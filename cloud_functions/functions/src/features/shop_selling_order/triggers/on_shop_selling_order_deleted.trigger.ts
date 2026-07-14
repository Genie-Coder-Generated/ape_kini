import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopSellingOrderDeletedTriggerInput } from '../data/on_shop_selling_order_deleted_trigger_input.data';

export const onShopSellingOrderDeleted = onDocumentDeleted(
  'shops/{shopId}/orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopSellingOrderDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopSellingOrderDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopSellingOrderDeleted executed successfully.');
  }
);