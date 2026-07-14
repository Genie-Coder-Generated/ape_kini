import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopSellingOrderCreatedTriggerInput } from '../data/on_shop_selling_order_created_trigger_input.data';

export const onShopSellingOrderCreated = onDocumentCreated(
  'shops/{shopId}/orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopSellingOrderCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopSellingOrderCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopSellingOrderCreated executed successfully.');
  }
);