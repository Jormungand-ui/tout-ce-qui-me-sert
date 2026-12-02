package FGKit.Properties
{
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class ObjectWithProperties
   {
      
      private var m_properties:Array;
      
      public function ObjectWithProperties()
      {
         super();
         this.m_properties = new Array();
      }
      
      public function AddProperty(param1:Property) : void
      {
         if(this.GetProperty(param1.GetName()) != null)
         {
            throw new ArgumentError("Property with name " + param1.GetName() + " already exists");
         }
         this.m_properties.push(param1);
         param1.OnAddedToObject(this);
      }
      
      public function ClearProperties() : void
      {
         var _loc1_:Property = null;
         for each(_loc1_ in this.m_properties)
         {
            _loc1_.OnRemovedFromObject(this);
         }
         this.m_properties.length = 0;
      }
      
      public function RemoveProperty(param1:String) : Boolean
      {
         var _loc2_:int = this.GetPropertyIndex(param1);
         if(_loc2_ != -1)
         {
            this.m_properties[_loc2_].OnRemovedFromObject(this);
            this.m_properties.splice(_loc2_,1);
            return true;
         }
         return false;
      }
      
      public function GetProperty(param1:String) : Property
      {
         var _loc2_:int = this.GetPropertyIndex(param1);
         if(_loc2_ != -1)
         {
            return this.m_properties[_loc2_];
         }
         return null;
      }
      
      public function GetPropertyCount() : int
      {
         return this.m_properties.length;
      }
      
      public function GetPropertyAt(param1:int) : Property
      {
         return this.m_properties[param1];
      }
      
      public function GetProperties() : Array
      {
         return this.m_properties;
      }
      
      private function GetPropertyIndex(param1:String) : int
      {
         var _loc3_:Property = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_properties.length)
         {
            _loc3_ = this.m_properties[_loc2_];
            if(_loc3_.GetName() == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function CopyProperties(param1:ObjectWithProperties) : void
      {
         var _loc3_:Property = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_properties.length)
         {
            _loc3_ = param1.GetProperty(this.m_properties[_loc2_].GetName());
            if(_loc3_ == null)
            {
               _loc3_ = new (Utils.GetClass(this.m_properties[_loc2_]))();
               _loc3_.SetName(this.m_properties[_loc2_].GetName());
               param1.AddProperty(_loc3_);
            }
            _loc3_.SetStringValue(this.m_properties[_loc2_].GetStringValue());
            _loc2_++;
         }
      }
      
      public function HasEqualProperties(param1:ObjectWithProperties) : Boolean
      {
         var _loc3_:Property = null;
         var _loc4_:Property = null;
         if(this.GetPropertyCount() != param1.GetPropertyCount())
         {
            return false;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.GetPropertyCount())
         {
            _loc3_ = this.GetPropertyAt(_loc2_);
            _loc4_ = param1.GetProperty(_loc3_.GetName());
            if(_loc4_ == null || _loc3_.GetStringValue() != _loc4_.GetStringValue())
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function OnPropertyChanged(param1:String) : void
      {
      }
      
      public function GetStringPropertyValue(param1:String) : String
      {
         return (this.GetProperty(param1) as StringProperty).GetValue();
      }
      
      public function GetBoolPropertyValue(param1:String) : Boolean
      {
         return (this.GetProperty(param1) as BoolProperty).GetValue();
      }
      
      public function GetPointPropertyValue(param1:String) : Point
      {
         return (this.GetProperty(param1) as PointProperty).GetValue();
      }
      
      public function GetArrayPropertyValue(param1:String) : Array
      {
         return (this.GetProperty(param1) as ArrayProperty).GetValue();
      }
      
      public function GetIntPropertyValue(param1:String) : int
      {
         return (this.GetProperty(param1) as IntProperty).GetValue();
      }
      
      public function GetNumberPropertyValue(param1:String) : Number
      {
         return (this.GetProperty(param1) as NumberProperty).GetValue();
      }
      
      public function GetDictionaryPropertyValue(param1:String) : Dictionary
      {
         return (this.GetProperty(param1) as DictionaryProperty).GetValue();
      }
      
      public function GetObjectPropertyValue(param1:String) : Object
      {
         return (this.GetProperty(param1) as ObjectProperty).GetValue();
      }
      
      public function SetStringPropertyValue(param1:String, param2:String) : void
      {
         (this.GetProperty(param1) as StringProperty).SetValue(param2);
      }
      
      public function SetBoolPropertyValue(param1:String, param2:Boolean) : void
      {
         (this.GetProperty(param1) as BoolProperty).SetValue(param2);
      }
      
      public function SetPointPropertyValue(param1:String, param2:Point) : void
      {
         (this.GetProperty(param1) as PointProperty).SetValue(param2);
      }
      
      public function SetArrayPropertyValue(param1:String, param2:Array) : void
      {
         (this.GetProperty(param1) as ArrayProperty).SetValue(param2);
      }
      
      public function SetIntPropertyValue(param1:String, param2:int) : void
      {
         (this.GetProperty(param1) as IntProperty).SetValue(param2);
      }
      
      public function AddIntPropertyValue(param1:String, param2:int) : void
      {
         var _loc3_:IntProperty = this.GetProperty(param1) as IntProperty;
         _loc3_.SetValue(_loc3_.GetValue() + param2);
      }
      
      public function SetNumberPropertyValue(param1:String, param2:Number) : void
      {
         (this.GetProperty(param1) as NumberProperty).SetValue(param2);
      }
      
      public function AddNumberPropertyValue(param1:String, param2:Number) : void
      {
         var _loc3_:NumberProperty = this.GetProperty(param1) as NumberProperty;
         _loc3_.SetValue(_loc3_.GetValue() + param2);
      }
      
      public function SetDictionaryPropertyValue(param1:String, param2:Dictionary) : void
      {
         (this.GetProperty(param1) as DictionaryProperty).SetValue(param2);
      }
      
      public function SetObjectPropertyValue(param1:String, param2:Object) : void
      {
         (this.GetProperty(param1) as ObjectProperty).SetValue(param2);
      }
   }
}

