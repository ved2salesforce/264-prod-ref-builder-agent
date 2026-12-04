@isTest
private class FieldGenerationApexClassTest {
    @isTest
    static void buildsPromptFromAccount() {
        // CRUD/FLS verification before creating test data
        System.assert(
            Schema.sObjectType.Account.isCreateable(),
            'Account must be createable to run this test'
        );
        System.assert(
            Schema.sObjectType.Account.fields.Name.isAccessible(),
            'Account.Name must be accessible'
        );
        System.assert(
            Schema.sObjectType.Account.fields.Phone.isAccessible(),
            'Account.Phone must be accessible'
        );

        Account acct = new Account(Name = 'Globex', Phone = '555-1234');
        insert acct;

        FieldGenerationApexClass.Request request = new FieldGenerationApexClass.Request();
        request.RelatedEntity = acct;

        Test.startTest();
        List<FieldGenerationApexClass.Response> responses =
            FieldGenerationApexClass.getAccountsPrompt(
                new List<FieldGenerationApexClass.Request>{ request }
            );
        Test.stopTest();

        System.assertEquals(1, responses.size(), 'One response expected');
        System.assertEquals(
            'Account Name= Globex having Phone number as : 555-1234',
            responses[0].Prompt,
            'Prompt text did not match expected value'
        );
    }
}
