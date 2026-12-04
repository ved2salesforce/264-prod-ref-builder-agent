@isTest
private class GetFoodDetailsInvocableTest {
    private static String titleFor(String foodName) {
        GetFoodDetailsInvocable.FoodDetailRequest request = new GetFoodDetailsInvocable.FoodDetailRequest();
        request.foodName = foodName;

        List<GetFoodDetailsInvocable.FoodDetailResponse> responses =
            GetFoodDetailsInvocable.getFoodDetails(
                new List<GetFoodDetailsInvocable.FoodDetailRequest>{ request }
            );

        System.assertEquals(1, responses.size(), 'One response expected for ' + foodName);
        System.assertEquals(
            1,
            responses[0].foodDetails.size(),
            'One food detail expected for ' + foodName
        );
        GetFoodDetailsInvocable.FoodDetail detail = responses[0].foodDetails[0];
        System.assertNotEquals(null, detail.linkURL, 'linkURL should be populated for ' + foodName);
        System.assertNotEquals(
            null,
            detail.linkImageURL,
            'linkImageURL should be populated for ' + foodName
        );
        System.assertEquals('image/jpeg', detail.linkImageMimeType, 'Unexpected mime type');
        return detail.linkTitle;
    }

    @isTest
    static void returnsExpectedTitleForEachKnownFood() {
        Map<String, String> expected = new Map<String, String>{
            'pizza' => 'Delicious Pizza',
            'pasta' => 'Tasty Pasta',
            'tiramisu' => 'Classic Tiramisu',
            'tacos' => 'Authentic Mexican Tacos',
            'quesadilla' => 'Cheesy Quesadilla',
            'nachos' => 'Loaded Nachos',
            'croissant' => 'Fresh Croissant',
            'ratatouille' => 'Traditional Ratatouille',
            'creme brulee' => 'French Crème Brûlée',
            'sushi' => 'Japanese Sushi',
            'ramen' => 'Delicious Ramen',
            'tempura' => 'Crispy Tempura',
            'dumplings' => 'Chinese Dumplings',
            'peking duck' => 'Peking Duck',
            'spring rolls' => 'Fresh Spring Rolls',
            'burger' => 'Classic Burger',
            'hot dog' => 'Grilled Hot Dog',
            'apple pie' => 'Homemade Apple Pie'
        };

        Test.startTest();
        for (String foodName : expected.keySet()) {
            System.assertEquals(
                expected.get(foodName),
                titleFor(foodName),
                'Unexpected title for ' + foodName
            );
        }
        Test.stopTest();
    }

    @isTest
    static void returnsFallbackForUnknownFood() {
        System.assertEquals(
            'Unknown Food',
            titleFor('somethingelse'),
            'Fallback title expected for unknown food'
        );
    }

    @isTest
    static void isCaseInsensitive() {
        System.assertEquals(
            'Delicious Pizza',
            titleFor('PIZZA'),
            'Food name matching should ignore case'
        );
    }

    @isTest
    static void returnsEmptyForNoRequests() {
        List<GetFoodDetailsInvocable.FoodDetailResponse> responses =
            GetFoodDetailsInvocable.getFoodDetails(
                new List<GetFoodDetailsInvocable.FoodDetailRequest>()
            );
        System.assertEquals(0, responses.size(), 'No responses expected when there are no requests');
    }
}
