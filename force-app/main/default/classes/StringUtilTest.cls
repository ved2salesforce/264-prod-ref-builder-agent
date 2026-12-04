@IsTest
private class StringUtilTest {
    @IsTest static void reversesNonEmptyString() {
        System.assertEquals('cba', StringUtil.reverse('abc'), 'reverse should return the reversed string');
    }

    @IsTest static void reversesEmptyString() {
        System.assertEquals('', StringUtil.reverse(''), 'reverse of an empty string should return an empty string');
    }

    @IsTest static void returnsNullForNullInput() {
        System.assertEquals(null, StringUtil.reverse(null), 'reverse should return null when input is null');
    }
}
