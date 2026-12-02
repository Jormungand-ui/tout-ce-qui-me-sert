package FGKit.World
{
   import FGKit.Messages.BehaviourFinishedMessage;
   import FGKit.Messages.Message;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   
   public class Behaviour extends ObjectWithProperties
   {
      
      private var m_entity:Entity = null;
      
      internal var m_active:Boolean = true;
      
      private var m_name:String = null;
      
      public function Behaviour()
      {
         super();
      }
      
      public function IsActive() : Boolean
      {
         return this.m_active;
      }
      
      public function SetActive(param1:Boolean) : void
      {
         this.m_active = param1;
      }
      
      protected function Finish() : void
      {
         this.SetActive(false);
         this.GetEntity().AcceptMessage(new BehaviourFinishedMessage(this.GetEntity(),this));
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function Update(param1:Number) : void
      {
      }
      
      public function OnPhysicsStep(param1:Number) : void
      {
      }
      
      public function OnAddedToEntity(param1:Entity) : void
      {
         if(this.m_entity != null)
         {
            throw new IllegalOperationError("Behaviour is already added to entity");
         }
         this.m_entity = param1;
      }
      
      public function OnRemovedFromEntity(param1:Entity) : void
      {
         if(this.m_entity != param1)
         {
            throw new IllegalOperationError("Behaviour is not added to this entity");
         }
         this.m_entity = null;
      }
      
      public function OnAddedToWorld(param1:World) : void
      {
      }
      
      public function OnRemovedFromWorld(param1:World) : void
      {
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
      
      public function AcceptMessage(param1:Message) : Boolean
      {
         return false;
      }
      
      public function Clone() : Behaviour
      {
         var _loc1_:Behaviour = new (Utils.GetClass(this))();
         _loc1_.m_active = this.m_active;
         _loc1_.m_name = this.m_name;
         CopyProperties(_loc1_);
         return _loc1_;
      }
   }
}

