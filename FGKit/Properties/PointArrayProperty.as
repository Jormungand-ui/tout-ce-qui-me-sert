package FGKit.Properties
{
   import FGKit.Utils;
   import flash.geom.Point;
   
   public class PointArrayProperty extends ArrayProperty
   {
      
      public function PointArrayProperty()
      {
         super();
      }
      
      public static function Create(param1:String, param2:Array) : PointArrayProperty
      {
         var _loc3_:PointArrayProperty = new PointArrayProperty();
         _loc3_.SetName(param1);
         _loc3_.SetValue(param2);
         return _loc3_;
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      override protected function ConvertToString(param1:Object) : String
      {
         return Utils.PointToString(param1 as Point);
      }
      
      override protected function ConvertFromString(param1:String) : Object
      {
         return Utils.StringToPoint(param1);
      }
      
      override protected function Equals(param1:Object, param2:Object) : Boolean
      {
         return (param1 as Point).equals(param2 as Point);
      }
      
      public function AddShift(param1:Point) : void
      {
         var _loc2_:Point = null;
         for each(_loc2_ in GetValue())
         {
            _loc2_.x += param1.x;
            _loc2_.y += param1.y;
         }
         OnValueChanged();
      }
   }
}

