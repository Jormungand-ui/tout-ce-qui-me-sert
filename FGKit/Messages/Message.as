package FGKit.Messages
{
   import FGKit.World.Entity;
   
   public class Message
   {
      
      private var m_sender:Entity;
      
      public function Message(param1:Entity)
      {
         super();
         this.m_sender = param1;
      }
      
      public function GetSender() : Entity
      {
         return this.m_sender;
      }
   }
}

