import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopCartItemCreatedTriggerInput } from '../data/on_shop_cart_item_created_trigger_input.data';

export const onShopCartItemCreated = onDocumentCreated(
  'shops/{shopId}/carts/{supplierId}/cart_items/{cartItemId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopCartItemCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopCartItemCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopCartItemCreated executed successfully.');
  }
);