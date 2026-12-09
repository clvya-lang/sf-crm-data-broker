/**
 * @description Handler class for LicensingContractTrigger
 * Enforces data quality and business rules for Data Broker CRM.
 */
public with sharing class LicensingContractTriggerHandler {
    public static void validateRecords(List<Licensing_Contract__c> records) {
        for (Licensing_Contract__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for Licensing_Contract__c.');
            }
        }
    }
}
