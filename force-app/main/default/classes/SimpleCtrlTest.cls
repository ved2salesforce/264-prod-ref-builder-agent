@isTest
private class SimpleCtrlTest {
    @isTest
    static void reverseStringReturnsExpectedValue() {
        List<String> inputs = new List<String>{ 'abc' };

        Test.startTest();
        List<String> results = SimpleCtrl.reverseString(inputs);
        Test.stopTest();

        System.assertNotEquals(null, results, 'Result list should not be null');
        System.assertEquals(1, results.size(), 'Exactly one value should be returned');
        System.assertEquals('hellooooooo', results[0], 'Unexpected returned value');
    }

    @isTest
    static void reverseStringHandlesEmptyInput() {
        Test.startTest();
        List<String> results = SimpleCtrl.reverseString(new List<String>());
        Test.stopTest();

        System.assertEquals(1, results.size(), 'A single value is always returned');
        System.assertEquals('hellooooooo', results[0], 'Unexpected returned value');
    }
}
