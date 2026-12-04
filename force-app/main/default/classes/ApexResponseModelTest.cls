@isTest
private class ApexResponseModelTest {
    @isTest
    static void apexResponseBodyHoldsValues() {
        ApexResponseBody body = new ApexResponseBody();
        body.text = 'Hello world';
        body.responseId = 'resp-1';

        System.assertEquals('Hello world', body.text, 'text not set correctly');
        System.assertEquals('resp-1', body.responseId, 'responseId not set correctly');
    }

    @isTest
    static void apexResponseCustomAggregatesBodies() {
        ApexResponseCustom custom = new ApexResponseCustom();
        System.assertNotEquals(null, custom.generations, 'generations list should be initialized');
        System.assertEquals(0, custom.generations.size(), 'generations list should start empty');

        ApexResponseBody body = new ApexResponseBody();
        body.text = 'Generated text';
        body.responseId = 'resp-2';
        custom.generations.add(body);

        System.assertEquals(1, custom.generations.size(), 'One generation expected');
        System.assertEquals(
            'Generated text',
            custom.generations[0].text,
            'Nested body text not retained'
        );
    }

    @isTest
    static void caseEmailHoldsSubjectAndBody() {
        CaseEmail email = new CaseEmail();
        email.subject = 'Subject line';
        email.body = 'Body content';

        System.assertEquals('Subject line', email.subject, 'subject not set correctly');
        System.assertEquals('Body content', email.body, 'body not set correctly');
    }
}
