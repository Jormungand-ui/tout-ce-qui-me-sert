package FGKit.Properties
{
   public class NumberProperty extends Property
   {
      
      private var m_value:Number;
      
      public function NumberProperty()
      {
         super();
         this.m_value = 0;
      }
      
      public static function Create(param1:String, param2:Number) : NumberProperty
      {
         var _loc3_:NumberProperty = new NumberProperty();
         _loc3_.SetName(param1);
         _loc3_.SetValue(param2);
         return _loc3_;
      }
      
      override public function GetStringValue() : String
      {
         return this.m_value.toString();
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return !isNaN(new Number(param1));
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         var _loc2_:Number = new Number(param1);
         if(!isNaN(_loc2_))
         {
            if(this.m_value != _loc2_)
            {
               this.m_value = _loc2_;
               OnValueChanged();
            }
            return true;
         }
         return false;
      }
      
      public function GetValue() : Number
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Number) : void
      {
         if(this.m_value != param1)
         {
            this.m_value = param1;
            OnValueChanged();
         }
      }
   }
}

