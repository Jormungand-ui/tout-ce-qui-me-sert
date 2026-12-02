package nape.phys
{
   import flash.Boot;
   
   public class Properties
   {
      
      public static var nextId:int = 0;
      
      public var linDamp:Number;
      
      public var lfdt:Number;
      
      public var id:int;
      
      public var count:int;
      
      public var angDamp:Number;
      
      public var afdt:Number;
      
      public function Properties(param1:Number = 0, param2:Number = 0)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         linDamp = param1;
         angDamp = param2;
         afdt = 0;
         lfdt = 0;
         var _temp_2:* = Properties;
         var _loc4_:int;
         _temp_2.nextId = int((_loc4_ = int(_temp_2.nextId)) + 1);
         id = _loc4_;
         count = 0;
      }
   }
}

