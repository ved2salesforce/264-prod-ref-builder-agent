@isTest
private class ASimpleCtrlObjApexForActionTest {
    @isTest
    static void returnsAccountWhenPresent() {
        // CRUD/FLS verification before creating/querying test data
        System.assert(
            Schema.sObjectType.Account.isCreateable(),
            'Account must be createable to run this test'
        );
        System.assert(
            Schema.sObjectType.Account.isAccessible(),
            'Account must be accessible to run this test'
        );

        insert new Account(Name = 'Test Account');

        Test.startTest();
        List<Account> results = ASimpleCtrlObjectApexForActionTest.getPropertyBasedOnCity(
            new List<Integer>{ 100 }
        );
        Test.stopTest();

        System.assertEquals(1, results.size(), 'Exactly one account should be returned');
        System.assertEquals('Test Account', results[0].Name, 'Unexpected account returned');
    }

    @isTest
    static void returnsEmptyWhenNoAccounts() {
        Test.startTest();
        List<Account> results = ASimpleCtrlObjectApexForActionTest.getPropertyBasedOnCity(
            new List<Integer>{ 1 }
        );
        Test.stopTest();

        System.assertEquals(0, results.size(), 'No accounts should be returned when none exist');
    }
}
