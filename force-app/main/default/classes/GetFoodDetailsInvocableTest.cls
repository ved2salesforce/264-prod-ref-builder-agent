@IsTest
private class GetFoodDetailsInvocableTest {

    private static GetFoodDetailsInvocable.FoodDetailResponse invokeForFood(String foodName) {
        GetFoodDetailsInvocable.FoodDetailRequest request =
            new GetFoodDetailsInvocable.FoodDetailRequest();
        request.foodName = foodName;
        List<GetFoodDetailsInvocable.FoodDetailResponse> responses =
            GetFoodDetailsInvocable.getFoodDetails(
                new List<GetFoodDetailsInvocable.FoodDetailRequest>{ request });
        System.assertEquals(1, responses.size(),
            'Exactly one response should be returned for ' + foodName);
        System.assertEquals(1, responses[0].foodDetails.size(),
            'Response should contain a single food detail for ' + foodName);
        return responses[0];
    }

    private static void assertDetail(String foodName, String expectedTitle) {
        GetFoodDetailsInvocable.FoodDetailResponse response = invokeForFood(foodName);
        GetFoodDetailsInvocable.FoodDetail detail = response.foodDetails[0];
        System.assertEquals(expectedTitle, detail.linkTitle,
            'Link title should match for ' + foodName);
        System.assertNotEquals(null, detail.linkURL,
            'Link URL should be populated for ' + foodName);
        System.assertEquals('image/jpeg', detail.linkImageMimeType,
            'Image mime type should be image/jpeg for ' + foodName);
    }

    @IsTest
    static void returnsPizzaDetails() {
        Test.startTest();
        assertDetail('Pizza', 'Delicious Pizza');
        Test.stopTest();
    }

    @IsTest
    static void returnsDetailsForKnownFoods() {
        assertDetail('Pasta', 'Tasty Pasta');
        assertDetail('Tiramisu', 'Classic Tiramisu');
        assertDetail('Tacos', 'Authentic Mexican Tacos');
        assertDetail('Quesadilla', 'Cheesy Quesadilla');
        assertDetail('Nachos', 'Loaded Nachos');
        assertDetail('Croissant', 'Fresh Croissant');
        assertDetail('Ratatouille', 'Traditional Ratatouille');
        assertDetail('Creme Brulee', 'French Crème Brûlée');
        assertDetail('Sushi', 'Japanese Sushi');
        assertDetail('Ramen', 'Delicious Ramen');
        assertDetail('Tempura', 'Crispy Tempura');
        assertDetail('Dumplings', 'Chinese Dumplings');
        assertDetail('Peking Duck', 'Peking Duck');
        assertDetail('Spring Rolls', 'Fresh Spring Rolls');
        assertDetail('Burger', 'Classic Burger');
        assertDetail('Hot Dog', 'Grilled Hot Dog');
        assertDetail('Apple Pie', 'Homemade Apple Pie');
    }

    @IsTest
    static void returnsUnknownFoodFallback() {
        assertDetail('Something Exotic', 'Unknown Food');
    }

    @IsTest
    static void responseWrapperInitializesList() {
        GetFoodDetailsInvocable.FoodDetailResponse response =
            new GetFoodDetailsInvocable.FoodDetailResponse();
        System.assertNotEquals(null, response.foodDetails,
            'Food details list should be initialized by the constructor');
        System.assertEquals(0, response.foodDetails.size(),
            'Food details list should start empty');
    }
}
