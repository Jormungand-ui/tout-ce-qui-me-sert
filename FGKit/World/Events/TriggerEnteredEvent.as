package FGKit.World.Events
{
   import FGKit.World.Entity;
   import flash.events.Event;
   
   public class TriggerEnteredEvent extends Event
   {
      
      private var m_entity:Entity;
      
      private var m_trigger:Entity;
      
      public function TriggerEnteredEvent(param1:Entity, param2:Entity)
      {
         super("triggerEntered",false,false);
         this.m_entity = param2;
         this.m_trigger = param1;
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
      
      public function GetTrigger() : Entity
      {
         return this.m_trigger;
      }
   }
}

