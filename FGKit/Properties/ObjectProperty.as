package FGKit.Properties
{
   public class ObjectProperty extends Property
   {
      
      private var m_value:Object;
      
      public function ObjectProperty()
      {
         super();
         this.m_value = null;
      }
      
      public static function Create(param1:String, param2:Object) : ObjectProperty
      {
         var _loc3_:ObjectProperty = new ObjectProperty();
         _loc3_.SetName(param1);
         _loc3_.SetValue(param2);
         return _loc3_;
      }
      
      override public function GetStringValue() : String
      {
         return this.m_value != null ? this.m_value.toString() : "null";
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         return false;
      }
      
      public function GetValue() : Object
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Object) : void
      {
         if(this.m_value != param1)
         {
            this.m_value = param1;
            OnValueChanged();
         }
      }
   }
}

