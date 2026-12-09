@IsTest
private class LicensingContractTriggerTest {
    @IsTest
    static void testValidInsert() {
        Licensing_Contract__c rec = new Licensing_Contract__c(Name = 'Test LicensingContract Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        Licensing_Contract__c inserted = [SELECT Id, Name FROM Licensing_Contract__c WHERE Id = :rec.Id];
        System.assertEquals('Test LicensingContract Record', inserted.Name, 'Record should insert cleanly.');
    }
}
