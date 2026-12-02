package FGKit.Properties
{
   import FGKit.Utils;
   import flash.utils.Dictionary;
   
   public class DictionaryProperty extends Property
   {
      
      private var m_value:Dictionary = new Dictionary();
      
      public function DictionaryProperty()
      {
         super();
      }
      
      public static function Create(param1:String, param2:Dictionary) : DictionaryProperty
      {
         var _loc3_:DictionaryProperty = new DictionaryProperty();
         _loc3_.SetName(param1);
         _loc3_.SetValue(param2);
         return _loc3_;
      }
      
      override public function GetStringValue() : String
      {
         return Utils.DictionaryToString(this.m_value);
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         this.m_value = Utils.StringToDictionary(param1);
         return true;
      }
      
      override public function CanSetStringValue(param1:String) : Boolean
      {
         return true;
      }
      
      public function GetValue() : Dictionary
      {
         return this.m_value;
      }
      
      public function SetValue(param1:Dictionary) : void
      {
         this.m_value = param1;
         OnValueChanged();
      }
   }
}

