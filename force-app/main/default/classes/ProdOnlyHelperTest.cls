@IsTest
private class ProdOnlyHelperTest {
    @IsTest static void greetsByName() {
        System.assertEquals('Hello Ved', ProdOnlyHelper.greet('Ved'));
    }

    @IsTest static void testFarewell() {
        System.assertEquals('Goodbye World', ProdOnlyHelper.farewell('World'), 'farewell should prepend "Goodbye " to the name');
        System.assertEquals('Goodbye ', ProdOnlyHelper.farewell(''), 'farewell with empty string should return "Goodbye " with trailing space');
    }

    @IsTest static void testShout() {
        System.assertEquals('HELLO VED', ProdOnlyHelper.shout('Ved'), 'shout should return the greeting in all uppercase');
    }
}
