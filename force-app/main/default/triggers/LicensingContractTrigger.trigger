/**
 * @description Domain trigger for Licensing_Contract__c (Data Broker CRM)
 * Rule: Blocks activating a Licensing Contract if Broker Fee Disclosed is unchecked or Annual License Fee is <= 0.
 */
trigger LicensingContractTrigger on Licensing_Contract__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        LicensingContractTriggerHandler.validateRecords(Trigger.new);
    }
}
