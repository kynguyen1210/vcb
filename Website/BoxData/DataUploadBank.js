/**
 * @NApiVersion 2.1
 * @NScriptType WorkflowActionScript
 */
define(['N/record'],

	(recordModule) => {
		/**
		 * Defines the WorkflowAction script trigger point.
		 * @param {Object} scriptContext
		 * @param {Record} scriptContext.newRecord - New record
		 * @param {Record} scriptContext.oldRecord - Old record
		 * @param {string} scriptContext.workflowId - Internal ID of workflow which triggered this action
		 * @param {string} scriptContext.type - Event type
		 * @param {Form} scriptContext.form - Current form that the script uses to interact with the record
		 * @since 2016.1
		 */
		const onAction = (scriptContext) => {
			const bankRecord = recordModule.load({
				type: scriptContext.newRecord.type,
				id: scriptContext.newRecord.id,
				isDynamic: true
			});

			const depositRecord = recordModule.create({
				type: recordModule.Type.DEPOSIT,
				isDynamic: true,
			});

			const id = depositRecord.setValue('currency', 1)
				.setValue('exchangerate', 1)
				.setValue('trandate', bankRecord.getValue('custrecord_hvn_bank_trandate'))
          		.setValue('memo', bankRecord.getValue('custrecord_hvn_bank_memo'))
				.setValue('cseg_hvn_budgetcode', bankRecord.getValue('custrecord_hvn_bank_budgetcode'))
				.setValue('account', bankRecord.getValue('custrecord_hvn_bank_account'))
                .setValue('cseg_hvn_sc', bankRecord.getValue('custrecordcustrecord_hvn_bank_schannel'))
				.selectNewLine("other")
				.setCurrentSublistValue("other", "account", bankRecord.getValue('custrecord_hvn_bank_araccount'))
				.setCurrentSublistValue("other", "amount", bankRecord.getValue('custrecord_hvn_bank_amt') + bankRecord.getValue('custrecord_hvn_fee_amt'))
				.setCurrentSublistValue("other", "memo", bankRecord.getValue('custrecord_hvn_bank_memo'))
				.setCurrentSublistValue("other", "location", bankRecord.getValue('custrecord_hvn_bank_location'))
				.commitLine("other")
				.selectNewLine("cashback")
				.setCurrentSublistValue("cashback", "account", bankRecord.getValue('custrecord_hvn_feeaccount'))
				.setCurrentSublistValue("cashback", "amount", bankRecord.getValue('custrecord_hvn_fee_amt'))
				.setCurrentSublistValue("cashback", "memo", bankRecord.getValue('custrecord_hvn_bank_memo'))
				.setCurrentSublistValue("cashback", "location", bankRecord.getValue('custrecord_hvn_bank_location'))
				.commitLine("cashback")
				.save();

			if (id) {
				bankRecord.setValue('custrecord_hvn_bank_deposit', id)
					.save();
			}
		}

		return {onAction};
	});