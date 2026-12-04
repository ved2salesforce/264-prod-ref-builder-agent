@isTest
private class FoodOptionsServiceNewTest {
    private static FoodOptionsServiceNew.FoodOptionInput buildInput(String cuisine) {
        FoodOptionsServiceNew.FoodOptionInput input = new FoodOptionsServiceNew.FoodOptionInput();
        input.cuisineName = cuisine;
        return input;
    }

    private static List<FoodOptionsServiceNew.FoodOptionWrapper> run(String cuisine) {
        return FoodOptionsServiceNew.getFoodOptionsByCuisine(
            new List<FoodOptionsServiceNew.FoodOptionInput>{ buildInput(cuisine) }
        );
    }

    @isTest
    static void returnsItemsForEachKnownCuisine() {
        Map<String, String> firstTitleByCuisine = new Map<String, String>{
            'italian' => 'Pizza',
            'mexican' => 'Tacos',
            'french' => 'Croissant',
            'japanese' => 'Sushi',
            'chinese' => 'Dumplings',
            'american' => 'Burger',
            'indian' => 'Biryani'
        };

        Test.startTest();
        for (String cuisine : firstTitleByCuisine.keySet()) {
            List<FoodOptionsServiceNew.FoodOptionWrapper> wrappers = run(cuisine);
            System.assertEquals(1, wrappers.size(), 'One wrapper expected for ' + cuisine);
            System.assertEquals(
                3,
                wrappers[0].foodItems.size(),
                'Three food items expected for ' + cuisine
            );
            System.assertEquals(
                firstTitleByCuisine.get(cuisine),
                wrappers[0].foodItems[0].title,
                'Unexpected first item for ' + cuisine
            );
        }
        Test.stopTest();
    }

    @isTest
    static void isCaseInsensitive() {
        List<FoodOptionsServiceNew.FoodOptionWrapper> wrappers = run('ITALIAN');
        System.assertEquals('Pizza', wrappers[0].foodItems[0].title, 'Case should be ignored');
    }

    @isTest
    static void returnsFallbackForUnknownCuisine() {
        List<FoodOptionsServiceNew.FoodOptionWrapper> wrappers = run('klingon');
        System.assertEquals(1, wrappers.size(), 'One wrapper expected');
        System.assertEquals(1, wrappers[0].foodItems.size(), 'Fallback returns a single item');
        System.assertEquals(
            'Unknown Food',
            wrappers[0].foodItems[0].title,
            'Fallback item expected for unknown cuisine'
        );
    }

    @isTest
    static void foodItemConstructorSetsAllFields() {
        FoodOptionsServiceNew.FoodItem item = new FoodOptionsServiceNew.FoodItem(
            'Taco',
            'https://example.com/taco.jpg',
            'image/jpeg',
            'Tasty'
        );
        System.assertEquals('Taco', item.title, 'Title not set');
        System.assertEquals('https://example.com/taco.jpg', item.imageUrl, 'Image url not set');
        System.assertEquals('image/jpeg', item.mimeType, 'Mime type not set');
        System.assertEquals('Tasty', item.subTitle, 'Subtitle not set');
    }
}
