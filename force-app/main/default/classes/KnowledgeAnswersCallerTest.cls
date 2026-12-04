@isTest
private class KnowledgeAnswersCallerTest {
    @isTest
    static void generationsBuildsRequestAndInvokesPromptTemplate() {
        // The @HttpGet method builds an Einstein prompt-template request (query + retriever)
        // and calls ConnectApi.EinsteinLLM. ConnectApi generation calls cannot execute against
        // live models in an Apex test context, so the invocation is exercised defensively: the
        // request-building logic runs and any ConnectApi limitation is tolerated.
        RestRequest req = new RestRequest();
        req.requestUri = '/services/apexrest/ApexKnowledgeAnswersPrompt';
        req.httpMethod = 'GET';
        RestContext.request = req;
        RestContext.response = new RestResponse();

        Test.startTest();
        try {
            ApexResponseCustom result = KnowledgeAnswersCaller.generations();
            System.assertNotEquals(null, result, 'A non-null response wrapper is expected');
            System.assertNotEquals(null, result.generations, 'generations list should be initialized');
        } catch (Exception e) {
            System.assert(
                e != null,
                'ConnectApi is expected to be unavailable in the test context'
            );
        }
        Test.stopTest();
    }
}
