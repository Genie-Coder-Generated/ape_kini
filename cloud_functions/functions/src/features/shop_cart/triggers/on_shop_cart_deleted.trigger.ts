import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopCartDeletedTriggerInput } from '../data/on_shop_cart_deleted_trigger_input.data';

export const onShopCartDeleted = onDocumentDeleted(
  'shops/{shopId}/carts/{supplierId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopCartDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopCartDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopCartDeleted executed successfully.');
  }
);