package com.mcleodgaming.ssf2.util
{
   public class CountryRegionData
   {
      
      private static const countryRegionDataJSON:Class = CountryRegionData_countryRegionDataJSON;
      
      public static const data:Object = JSON.parse(new String(new CountryRegionData.countryRegionDataJSON())) as Object;
      
      public function CountryRegionData()
      {
         super();
      }
      
      public static function getCountryName(countryCode:String) : String
      {
         var country:Object = null;
         var i:int = 0;
         while(i < CountryRegionData.data.length)
         {
            country = CountryRegionData.data[i];
            if(country.countryShortCode === countryCode)
            {
               return country.countryName;
            }
            i++;
         }
         return "";
      }
      
      public static function getRegionName(countryCode:String, regionCode:String) : String
      {
         var country:Object = null;
         var j:int = 0;
         var region:Object = null;
         var i:int = 0;
         while(i < CountryRegionData.data.length)
         {
            country = CountryRegionData.data[i];
            if(country.countryShortCode === countryCode)
            {
               j = 0;
               while(j < country.regions.length)
               {
                  region = country.regions[j];
                  if(region.shortCode === regionCode)
                  {
                     return region.name;
                  }
                  j++;
               }
               break;
            }
            i++;
         }
         return "";
      }
      
      public static function getLocationClean(countryCode:String, regionCode:String) : String
      {
         var countryName:String = getCountryName(countryCode);
         var regionName:String = getRegionName(countryCode,regionCode);
         if(!countryName)
         {
            return "Unknown";
         }
         if(!regionName)
         {
            return countryName;
         }
         return countryName + "/" + regionName;
      }
   }
}

