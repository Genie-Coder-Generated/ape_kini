import {
  onDocumentCreated,
  onDocumentUpdated,
  onDocumentDeleted,
  onDocumentWritten
} from 'firebase-functions/v2/firestore';
import { triggerFactory } from '../register/trigger_factory_instance';
import { DocumentPayload, EventContext } from '../type_def/types';
import { onShopOrderToSupplierDeletedTriggerInput } from '../data/on_shop_order_to_supplier_deleted_trigger_input.data';

export const onShopOrderToSupplierDeleted = onDocumentDeleted(
  'shops/{supplierId}/orders/{orderId}',
  async (event, context) => {
    console.log('🔥 Trigger: onShopOrderToSupplierDeleted');

    
      

const data = event.data?.before?.data() as DocumentPayload;


    


    // Execute trigger, pass beforeData only if needed
    await triggerFactory.executeTrigger(
      onShopOrderToSupplierDeletedTriggerInput,
      data,
      context as EventContext,
      event,
      
    );

    console.log('✅ onShopOrderToSupplierDeleted executed successfully.');
  }
);