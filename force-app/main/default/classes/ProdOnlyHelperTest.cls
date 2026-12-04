@IsTest
private class ProdOnlyHelperTest {
    @IsTest static void greetsByName() {
        System.assertEquals('Hello Ved', ProdOnlyHelper.greet('Ved'));
    }

    @IsTest static void testFarewell() {
        System.assertEquals('Goodbye World', ProdOnlyHelper.farewell('World'), 'farewell should prepend "Goodbye " to the name');
        System.assertEquals('Goodbye ', ProdOnlyHelper.farewell(''), 'farewell with empty string should return "Goodbye " with trailing space');
    }

    @IsTest static void testEcho() {
        System.assertEquals('VedVed', ProdOnlyHelper.echo('Ved'), 'echo should return the name concatenated with itself');
        System.assertEquals('', ProdOnlyHelper.echo(''), 'echo with empty string should return an empty string');
    }
}