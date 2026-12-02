package FGKit.Properties
{
   public class ArrayProperty extends Property
   {
      
      private var m_value:Array;
      
      public function ArrayProperty()
      {
         super();
         this.m_value = [];
      }
      
      override public function GetStringValue() : String
      {
         var _loc2_:Object = null;
         var _loc1_:String = "";
         for each(_loc2_ in this.m_value)
         {
            if(_loc1_ != "")
            {
               _loc1_ += ",";
            }
            _loc1_ += this.ConvertToString(_loc2_);
         }
         return _loc1_;
      }
      
      private function ValueEqualsTo(param1:Array) : Boolean
      {
         if(this.m_value.length != param1.length)
         {
            return false;
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(!this.Equals(param1[_loc2_],this.m_value[_loc2_]))
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      override public function SetStringValue(param1:String) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1.split(","))
         {
            _loc4_ = this.ConvertFromString(_loc3_);
            if(_loc4_ != null)
            {
               _loc2_.push(_loc4_);
            }
         }
         if(!this.ValueEqualsTo(_loc2_))
         {
            this.m_value = _loc2_;
            OnValueChanged();
         }
         return true;
      }
      
      public function GetValue() : Array
      {
         return this.m_value;
      }
      
      public function GetValueAt(param1:int) : Object
      {
         return this.m_value[param1];
      }
      
      public function SetValue(param1:Array) : void
      {
         if(!this.ValueEqualsTo(param1))
         {
            this.m_value = param1;
            OnValueChanged();
         }
      }
      
      public function SetValueAt(param1:int, param2:Object) : Boolean
      {
         if(!this.Equals(param2,this.m_value[param1]))
         {
            this.m_value[param1] = param2;
            OnValueChanged();
            return true;
         }
         return false;
      }
      
      public function InsertValueAt(param1:int, param2:Object) : void
      {
         this.m_value.splice(param1,0,param2);
         OnValueChanged();
      }
      
      public function DeleteValueAt(param1:int) : void
      {
         this.m_value.splice(param1,1);
         OnValueChanged();
      }
      
      protected function ConvertToString(param1:Object) : String
      {
         throw "Abstract function called";
      }
      
      protected function ConvertFromString(param1:String) : Object
      {
         throw "Abstract function called";
      }
      
      protected function Equals(param1:Object, param2:Object) : Boolean
      {
         throw "Abstract function called";
      }
   }
}

