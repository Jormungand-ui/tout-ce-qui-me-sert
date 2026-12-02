package ZombyHillCommon
{
   import FGKit.Messages.Message;
   import FGKit.World.Behaviour;
   
   public class ScoperBehaviour extends Behaviour
   {
      
      public function ScoperBehaviour()
      {
         super();
      }
      
      override public function AcceptMessage(param1:Message) : Boolean
      {
         var _loc2_:Behaviour = null;
         if(param1 is ActivateScoperMessage)
         {
            for each(_loc2_ in GetEntity().GetBehaviours())
            {
               _loc2_.SetActive(true);
            }
            return true;
         }
         if(param1 is DestroyScoperMessage)
         {
            GetEntity().RemoveFromWorld();
            return true;
         }
         return false;
      }
   }
}

