package FGKit.World.Events
{
   import FGKit.World.Entity;
   import flash.events.Event;
   
   public class EntityDestroyedEvent extends Event
   {
      
      private var m_entity:Entity;
      
      public function EntityDestroyedEvent(param1:Entity)
      {
         super("entityDestroyed",false,false);
         this.m_entity = param1;
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
   }
}

