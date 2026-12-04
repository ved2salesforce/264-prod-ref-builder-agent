public with sharing class ProdOnlyHelper {
       public static String greet(String name) {
           return 'Hello ' + name;
       }

       public static String farewell(String name) {
           return 'Goodbye ' + name;
       }

       public static String echo(String name) {
           return name + name;
       }
   }