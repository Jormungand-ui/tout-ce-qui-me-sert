package FGKit.Properties
{
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   
   public class Property
   {
      
      private var m_name:String;
      
      private var m_object:ObjectWithProperties;
      
      public function Property()
      {
         super();
      }
      
      public function GetStringValue() : String
      {
         throw "Abstract function called";
      }
      
      public function CanSetStringValue(param1:String) : Boolean
      {
         throw "Abstract function called";
      }
      
      public function SetStringValue(param1:String) : Boolean
      {
         throw "Abstract function called";
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function Clone() : Property
      {
         var _loc1_:Property = new (Utils.GetClass(this))() as Property;
         _loc1_.SetName(this.GetName());
         _loc1_.SetStringValue(this.GetStringValue());
         return _loc1_;
      }
      
      protected function OnValueChanged() : void
      {
         if(this.m_object != null)
         {
            this.m_object.OnPropertyChanged(this.m_name);
         }
      }
      
      internal function OnAddedToObject(param1:ObjectWithProperties) : void
      {
         if(this.m_object != null)
         {
            throw new IllegalOperationError("Property is already attached to object");
         }
         this.m_object = param1;
      }
      
      internal function OnRemovedFromObject(param1:ObjectWithProperties) : void
      {
         if(this.m_object != param1)
         {
            throw new IllegalOperationError("Property is not attached to this object");
         }
         this.m_object = null;
      }
   }
}

