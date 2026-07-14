import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopCartCreatedTriggerInput } from '../data/on_shop_cart_created_trigger_input.data';

export const onShopCartCreated = onDocumentCreated(
  'shops/{shopId}/carts/{supplierId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopCartCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopCartCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopCartCreated executed successfully.');
  }
);