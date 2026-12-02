package FGKit.Properties
{
   public class BoolProperty extends Property
   {
      
      private var m_value:Boolean;
      
      public function BoolProperty()
      {
         super();
         this.m_value = false;
      }
      
      public static function Create(param1:String, param2:Boolean) : BoolProperty
      {
         var _loc3_:BoolProperty = new BoolProperty();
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
         return param1 == "true" || param1 == "false";
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         if(param1 == "true")
         {
            if(!this.m_value)
            {
               this.m_value = true;
               OnValueChanged();
            }
            return true;
         }
         if(param1 == "false")
         {
            if(this.m_value)
            {
               this.m_value = false;
               OnValueChanged();
            }
            return true;
         }
         return false;
      }
      
      public function GetValue() : Boolean
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Boolean) : void
      {
         if(this.m_value != param1)
         {
            this.m_value = param1;
            OnValueChanged();
         }
      }
   }
}

