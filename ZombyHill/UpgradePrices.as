package ZombyHill
{
   import flash.utils.Dictionary;
   
   public class UpgradePrices
   {
      
      private static var m_dictionary:Dictionary;
      
      public function UpgradePrices()
      {
         super();
      }
      
      public static function Get(param1:String, param2:int, param3:int) : int
      {
         if(m_dictionary == null)
         {
            m_dictionary = new Dictionary();
            m_dictionary["Chasis0"] = 500;
            m_dictionary["Chasis1"] = 25000;
            m_dictionary["Chasis2"] = 200000;
            m_dictionary["Wheels01"] = 50;
            m_dictionary["Wheels02"] = 500;
            m_dictionary["Fuel01"] = 20;
            m_dictionary["Fuel02"] = 40;
            m_dictionary["Fuel03"] = 60;
            m_dictionary["Fuel03"] = 80;
            m_dictionary["Fuel04"] = 100;
            m_dictionary["Fuel05"] = 130;
            m_dictionary["Fuel06"] = 170;
            m_dictionary["Fuel07"] = 220;
            m_dictionary["Fuel08"] = 300;
            m_dictionary["Fuel09"] = 500;
            m_dictionary["BoostCount01"] = 500;
            m_dictionary["BoostCount02"] = 700;
            m_dictionary["BoostCount03"] = 900;
            m_dictionary["BoostCount04"] = 1100;
            m_dictionary["BoostCount05"] = 1300;
            m_dictionary["BoostCount06"] = 1500;
            m_dictionary["BoostCount07"] = 1800;
            m_dictionary["BoostCount08"] = 2200;
            m_dictionary["BoostCount09"] = 2700;
            m_dictionary["Engine01"] = 150;
            m_dictionary["Engine02"] = 2500;
            m_dictionary["Transmission01"] = 200;
            m_dictionary["Transmission02"] = 3000;
            m_dictionary["Boost01"] = 1500;
            m_dictionary["Weapon01"] = 2300;
            m_dictionary["Bullets01"] = 500;
            m_dictionary["Bullets02"] = 700;
            m_dictionary["Bullets03"] = 900;
            m_dictionary["Bullets04"] = 1100;
            m_dictionary["Bullets05"] = 1300;
            m_dictionary["Bullets06"] = 1500;
            m_dictionary["Bullets07"] = 1700;
            m_dictionary["Bullets08"] = 1900;
            m_dictionary["Bullets09"] = 2100;
            m_dictionary["Wheels11"] = 8000;
            m_dictionary["Wheels12"] = 25000;
            m_dictionary["Fuel11"] = 3000;
            m_dictionary["Fuel12"] = 3500;
            m_dictionary["Fuel13"] = 4000;
            m_dictionary["Fuel14"] = 5000;
            m_dictionary["Fuel15"] = 6000;
            m_dictionary["Fuel16"] = 7000;
            m_dictionary["Fuel17"] = 8000;
            m_dictionary["Fuel18"] = 9000;
            m_dictionary["Fuel19"] = 10000;
            m_dictionary["BoostCount11"] = 5000;
            m_dictionary["BoostCount12"] = 5500;
            m_dictionary["BoostCount13"] = 6000;
            m_dictionary["BoostCount14"] = 6500;
            m_dictionary["BoostCount15"] = 7000;
            m_dictionary["BoostCount16"] = 8000;
            m_dictionary["BoostCount17"] = 9000;
            m_dictionary["BoostCount18"] = 10000;
            m_dictionary["BoostCount19"] = 11000;
            m_dictionary["Engine11"] = 12000;
            m_dictionary["Engine12"] = 40000;
            m_dictionary["Transmission11"] = 17000;
            m_dictionary["Transmission12"] = 50000;
            m_dictionary["Boost11"] = 25000;
            m_dictionary["Weapon11"] = 12000;
            m_dictionary["Bullets11"] = 700;
            m_dictionary["Bullets12"] = 900;
            m_dictionary["Bullets13"] = 1000;
            m_dictionary["Bullets14"] = 1200;
            m_dictionary["Bullets15"] = 1500;
            m_dictionary["Bullets16"] = 2000;
            m_dictionary["Bullets17"] = 2500;
            m_dictionary["Bullets18"] = 3000;
            m_dictionary["Bullets19"] = 5000;
            m_dictionary["Wheels21"] = 100000;
            m_dictionary["Wheels22"] = 350000;
            m_dictionary["Fuel21"] = 15000;
            m_dictionary["Fuel22"] = 16000;
            m_dictionary["Fuel23"] = 17000;
            m_dictionary["Fuel24"] = 18000;
            m_dictionary["Fuel25"] = 19000;
            m_dictionary["Fuel26"] = 20000;
            m_dictionary["Fuel27"] = 21000;
            m_dictionary["Fuel28"] = 22000;
            m_dictionary["Fuel29"] = 23000;
            m_dictionary["BoostCount21"] = 7000;
            m_dictionary["BoostCount22"] = 8000;
            m_dictionary["BoostCount23"] = 9000;
            m_dictionary["BoostCount24"] = 10000;
            m_dictionary["BoostCount25"] = 11000;
            m_dictionary["BoostCount26"] = 12000;
            m_dictionary["BoostCount27"] = 13000;
            m_dictionary["BoostCount28"] = 14000;
            m_dictionary["BoostCount29"] = 15000;
            m_dictionary["Engine21"] = 50000;
            m_dictionary["Engine22"] = 150000;
            m_dictionary["Transmission21"] = 80000;
            m_dictionary["Transmission22"] = 200000;
            m_dictionary["Boost21"] = 80000;
            m_dictionary["Weapon21"] = 50000;
            m_dictionary["Bullets21"] = 1000;
            m_dictionary["Bullets22"] = 2000;
            m_dictionary["Bullets23"] = 3000;
            m_dictionary["Bullets24"] = 4000;
            m_dictionary["Bullets25"] = 5000;
            m_dictionary["Bullets26"] = 6000;
            m_dictionary["Bullets27"] = 7500;
            m_dictionary["Bullets28"] = 8000;
            m_dictionary["Bullets29"] = 9000;
         }
         if(param1 == "Chasis")
         {
            return int(m_dictionary["Chasis" + param3]) || 0;
         }
         return int(m_dictionary[param1 + param2 + param3]) || 0;
      }
   }
}

