import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopOrderToSupplierCreatedTriggerInput } from '../data/on_shop_order_to_supplier_created_trigger_input.data';

export const onShopOrderToSupplierCreated = onDocumentCreated(
  'shops/{supplierId}/orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopOrderToSupplierCreated');

    
      

const data = event.data?.after?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopOrderToSupplierCreatedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopOrderToSupplierCreated executed successfully.');
  }
);