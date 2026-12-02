package ZombyHillCommon
{
   import FGKit.Messages.Message;
   import FGKit.World.Entity;
   
   public class DestroyScoperMessage extends Message
   {
      
      public function DestroyScoperMessage(param1:Entity)
      {
         super(param1);
      }
   }
}

