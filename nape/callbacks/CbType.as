package nape.callbacks
{
   public class CbType
   {
      
      public static var DEFAULT:int = 0;
      
      public static var nextType:int = 1;
      
      public function CbType()
      {
      }
      
      public static function get() : int
      {
         var _temp_1:* = CbType;
         var _loc1_:int;
         _temp_1.nextType = int((_loc1_ = int(_temp_1.nextType)) + 1);
         return _loc1_;
      }
   }
}

