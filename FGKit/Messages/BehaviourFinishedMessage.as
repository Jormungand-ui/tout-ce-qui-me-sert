package FGKit.Messages
{
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   
   public class BehaviourFinishedMessage extends Message
   {
      
      private var m_behaviour:Behaviour;
      
      public function BehaviourFinishedMessage(param1:Entity, param2:Behaviour)
      {
         super(param1);
         this.m_behaviour = param2;
      }
      
      public function GetBehaviour() : Behaviour
      {
         return this.m_behaviour;
      }
   }
}

