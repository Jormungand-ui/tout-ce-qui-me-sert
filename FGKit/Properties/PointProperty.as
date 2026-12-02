package FGKit.Properties
{
   import FGKit.Utils;
   import flash.geom.Point;
   
   public class PointProperty extends Property
   {
      
      private var m_value:Point;
      
      public function PointProperty()
      {
         super();
         this.m_value = new Point();
      }
      
      public static function Create(param1:String, param2:Number, param3:Number) : PointProperty
      {
         var _loc4_:PointProperty = new PointProperty();
         _loc4_.SetName(param1);
         _loc4_.SetValueXY(param2,param3);
         return _loc4_;
      }
      
      override public function GetStringValue() : String
      {
         return Utils.PointToString(this.m_value);
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return Utils.StringToPoint(param1) != null;
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         var _loc2_:Point = Utils.StringToPoint(param1);
         if(_loc2_ != null)
         {
            if(this.m_value.x != _loc2_.x || this.m_value.y != _loc2_.y)
            {
               this.m_value.x = _loc2_.x;
               this.m_value.y = _loc2_.y;
               OnValueChanged();
            }
            return true;
         }
         return false;
      }
      
      public function GetValue() : Point
      {
         return this.m_value;
      }
      
      public function SetValueXY(param1:Number, param2:Number) : void
      {
         if(this.m_value.x != param1 || this.m_value.y != param2)
         {
            this.m_value.x = param1;
            this.m_value.y = param2;
            OnValueChanged();
         }
      }
      
      public function SetValue(param1:Point) : void
      {
         this.SetValueXY(param1.x,param1.y);
      }
      
      public function AddShift(param1:Point) : void
      {
         this.m_value.x += param1.x;
         this.m_value.y += param1.y;
         OnValueChanged();
      }
   }
}

