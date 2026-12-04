@IsTest
private class SimpleCtrlTest {

    @IsTest
    static void reverseStringReturnsValue() {
        Test.startTest();
        List<String> results = SimpleCtrl.reverseString(new List<String>{ 'abc' });
        Test.stopTest();

        System.assertEquals(1, results.size(),
            'reverseString should return a single-element list');
        System.assertEquals('hellooooooo', results[0],
            'reverseString should return the expected constant value');
    }
}
