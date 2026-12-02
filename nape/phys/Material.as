package nape.phys
{
   import flash.Boot;
   
   public class Material
   {
      
      public static var Wood:Material = new Material(0.4,0.2,0.38,0.7);
      
      public static var Steel:Material = new Material(0.2,0.57,0.74,7.8);
      
      public static var Ice:Material = new Material(0.3,0.03,0.1,0.9);
      
      public static var Rubber:Material = new Material(0.8,1,1.4,1.5);
      
      public static var Glass:Material = new Material(0.4,0.4,0.94,2.6);
      
      public static var SoftPart:Material = new Material(0,1,1.4,1);
      
      public static var Tire:Material = new Material(0.2,2.5,2,1.5);
      
      public var stat_fric:Number;
      
      public var eCoef:Number;
      
      public var dyn_fric:Number;
      
      public var density:Number;
      
      public function Material(param1:Number = 0, param2:Number = 0, param3:Number = 0, param4:Number = 1)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         eCoef = param1;
         dyn_fric = param2;
         stat_fric = param3;
         density = param4;
      }
   }
}

