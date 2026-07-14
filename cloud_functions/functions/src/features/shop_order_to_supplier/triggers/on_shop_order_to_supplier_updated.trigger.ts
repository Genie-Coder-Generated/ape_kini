import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopOrderToSupplierUpdatedTriggerInput } from '../data/on_shop_order_to_supplier_updated_trigger_input.data';

export const onShopOrderToSupplierUpdated = onDocumentUpdated(
  'shops/{supplierId}/orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopOrderToSupplierUpdated');

    
      

const beforeData = event.data?.before?.data() as DocumentPayload;
const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopOrderToSupplierUpdatedTriggerInput,
      data,
      context as EventContext,
      event,
      beforeData
    );

    console.log('✅ onShopOrderToSupplierUpdated executed successfully.');
  }
);