@IsTest
private class FlexApexClassTest {

    @IsTest
    static void buildsCaseContactPrompt() {
        FlexApexClass.Request request = new FlexApexClass.Request();
        request.My_Account = new Account(Name = 'Acme Corp');
        request.My_Case = new Case(Subject = 'Broken widget');

        Test.startTest();
        List<FlexApexClass.Response> responses =
            FlexApexClass.getCaseContactPrompt(new List<FlexApexClass.Request>{ request });
        Test.stopTest();

        System.assertEquals(1, responses.size(),
            'Exactly one response should be returned');
        System.assertEquals(
            'create an new email for account=Acme Corp case=Broken widget',
            responses[0].Prompt,
            'Prompt should combine the account name and case subject');
    }
}
