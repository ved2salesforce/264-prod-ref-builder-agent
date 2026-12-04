@isTest
private class FlexApexClassTest {
    @isTest
    static void buildsPromptFromAccountAndCase() {
        // CRUD/FLS verification before creating test data
        System.assert(
            Schema.sObjectType.Account.isCreateable(),
            'Account must be createable to run this test'
        );
        System.assert(
            Schema.sObjectType.Case.isCreateable(),
            'Case must be createable to run this test'
        );
        System.assert(
            Schema.sObjectType.Account.fields.Name.isAccessible(),
            'Account.Name must be accessible'
        );
        System.assert(
            Schema.sObjectType.Case.fields.Subject.isAccessible(),
            'Case.Subject must be accessible'
        );

        Account acct = new Account(Name = 'Acme Corp');
        insert acct;
        Case cse = new Case(Subject = 'Broken widget', AccountId = acct.Id);
        insert cse;

        FlexApexClass.Request request = new FlexApexClass.Request();
        request.My_Account = acct;
        request.My_Case = cse;

        Test.startTest();
        List<FlexApexClass.Response> responses = FlexApexClass.getCaseContactPrompt(
            new List<FlexApexClass.Request>{ request }
        );
        Test.stopTest();

        System.assertEquals(1, responses.size(), 'One response expected');
        System.assertEquals(
            'create an new email for account=Acme Corp case=Broken widget',
            responses[0].Prompt,
            'Prompt text did not match expected value'
        );
    }
}
