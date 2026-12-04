@IsTest
private class FieldGenerationApexClassTest {

    @IsTest
    static void buildsAccountPrompt() {
        FieldGenerationApexClass.Request request = new FieldGenerationApexClass.Request();
        request.RelatedEntity = new Account(Name = 'Acme Corp', Phone = '555-1234');

        Test.startTest();
        List<FieldGenerationApexClass.Response> responses =
            FieldGenerationApexClass.getAccountsPrompt(
                new List<FieldGenerationApexClass.Request>{ request });
        Test.stopTest();

        System.assertEquals(1, responses.size(),
            'Exactly one response should be returned');
        System.assertEquals(
            'Account Name= Acme Corp having Phone number as : 555-1234',
            responses[0].Prompt,
            'Prompt should combine the account name and phone number');
    }
}
