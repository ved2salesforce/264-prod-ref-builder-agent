@IsTest
private class FoodOptionsServiceNewTest {

    private static FoodOptionsServiceNew.FoodOptionWrapper invokeForCuisine(String cuisine) {
        FoodOptionsServiceNew.FoodOptionInput input = new FoodOptionsServiceNew.FoodOptionInput();
        input.cuisineName = cuisine;
        List<FoodOptionsServiceNew.FoodOptionWrapper> results =
            FoodOptionsServiceNew.getFoodOptionsByCuisine(
                new List<FoodOptionsServiceNew.FoodOptionInput>{ input });
        System.assertEquals(1, results.size(),
            'Exactly one wrapper should be returned for cuisine ' + cuisine);
        return results[0];
    }

    @IsTest
    static void returnsItalianOptions() {
        Test.startTest();
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('Italian');
        Test.stopTest();

        System.assertEquals(3, wrapper.foodItems.size(),
            'Italian cuisine should return three food items');
        System.assertEquals('Pizza', wrapper.foodItems[0].title,
            'First Italian item should be Pizza');
        System.assertEquals('image/jpeg', wrapper.foodItems[0].mimeType,
            'Food item mime type should be image/jpeg');
    }

    @IsTest
    static void returnsMexicanOptions() {
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('Mexican');
        System.assertEquals(3, wrapper.foodItems.size(),
            'Mexican cuisine should return three food items');
        System.assertEquals('Tacos', wrapper.foodItems[0].title,
            'First Mexican item should be Tacos');
    }

    @IsTest
    static void returnsFrenchOptions() {
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('French');
        System.assertEquals(3, wrapper.foodItems.size(),
            'French cuisine should return three food items');
        System.assertEquals('Croissant', wrapper.foodItems[0].title,
            'First French item should be Croissant');
    }

    @IsTest
    static void returnsJapaneseOptions() {
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('Japanese');
        System.assertEquals(3, wrapper.foodItems.size(),
            'Japanese cuisine should return three food items');
        System.assertEquals('Sushi', wrapper.foodItems[0].title,
            'First Japanese item should be Sushi');
    }

    @IsTest
    static void returnsChineseOptions() {
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('Chinese');
        System.assertEquals(3, wrapper.foodItems.size(),
            'Chinese cuisine should return three food items');
        System.assertEquals('Dumplings', wrapper.foodItems[0].title,
            'First Chinese item should be Dumplings');
    }

    @IsTest
    static void returnsAmericanOptions() {
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('American');
        System.assertEquals(3, wrapper.foodItems.size(),
            'American cuisine should return three food items');
        System.assertEquals('Burger', wrapper.foodItems[0].title,
            'First American item should be Burger');
    }

    @IsTest
    static void returnsIndianOptions() {
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('Indian');
        System.assertEquals(3, wrapper.foodItems.size(),
            'Indian cuisine should return three food items');
        System.assertEquals('Biryani', wrapper.foodItems[0].title,
            'First Indian item should be Biryani');
    }

    @IsTest
    static void returnsUnknownFoodForUnrecognizedCuisine() {
        FoodOptionsServiceNew.FoodOptionWrapper wrapper = invokeForCuisine('Martian');
        System.assertEquals(1, wrapper.foodItems.size(),
            'Unknown cuisine should return a single fallback item');
        System.assertEquals('Unknown Food', wrapper.foodItems[0].title,
            'Fallback item should be labeled Unknown Food');
    }

    @IsTest
    static void foodItemConstructorStoresValues() {
        FoodOptionsServiceNew.FoodItem item =
            new FoodOptionsServiceNew.FoodItem('T', 'U', 'M', 'S');
        System.assertEquals('T', item.title, 'Title should be stored');
        System.assertEquals('U', item.imageUrl, 'Image URL should be stored');
        System.assertEquals('M', item.mimeType, 'Mime type should be stored');
        System.assertEquals('S', item.subTitle, 'Subtitle should be stored');
    }
}
