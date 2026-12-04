public with sharing class ProdOnlyHelper {
       public static String greet(String name) {
           return 'Hello ' + name;
       }

       public static String farewell(String name) {
           return 'Goodbye ' + name;
       }

       public static String shout(String name) {
           return greet(name).toUpperCase();
       }
   }
