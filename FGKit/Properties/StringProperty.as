package FGKit.Properties
{
   public class StringProperty extends Property
   {
      
      private var m_value:String;
      
      public function StringProperty()
      {
         super();
         this.m_value = "";
      }
      
      public static function Create(param1:String, param2:String) : StringProperty
      {
         var _loc3_:StringProperty = new StringProperty();
         _loc3_.SetName(param1);
         _loc3_.SetValue(param2);
         return _loc3_;
      }
      
      override public function GetStringValue() : String
      {
         return this.m_value;
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         if(this.m_value != param1)
         {
            this.m_value = param1;
            OnValueChanged();
         }
         return true;
      }
      
      public function GetValue() : String
      {
         return this.m_value;
      }
      
      public function SetValue(param1:String) : void
      {
         if(this.m_value != param1)
         {
            this.m_value = param1;
            OnValueChanged();
         }
      }
   }
}

