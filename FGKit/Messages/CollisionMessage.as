package FGKit.Messages
{
   import FGKit.World.Entity;
   
   public class CollisionMessage extends Message
   {
      
      private var m_entityContacts:Array;
      
      public function CollisionMessage(param1:Entity, param2:Array)
      {
         super(param1);
         this.m_entityContacts = param2;
      }
      
      public function GetContacts() : Array
      {
         return this.m_entityContacts;
      }
   }
}

