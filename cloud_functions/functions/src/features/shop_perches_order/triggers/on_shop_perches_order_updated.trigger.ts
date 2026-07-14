import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopPerchesOrderUpdatedTriggerInput } from '../data/on_shop_perches_order_updated_trigger_input.data';

export const onShopPerchesOrderUpdated = onDocumentUpdated(
  'shops/{shopId}/perches_orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopPerchesOrderUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopPerchesOrderUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onShopPerchesOrderUpdated executed successfully.');
  }
);