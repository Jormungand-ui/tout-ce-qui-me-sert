package FGKit.Behaviours
{
   import Box2D.Dynamics.Contacts.b2ContactResult;
   import FGKit.Messages.CollisionMessage;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   
   public class PhysicalCollisionListenerBehaviour extends Behaviour
   {
      
      public function PhysicalCollisionListenerBehaviour()
      {
         super();
      }
      
      public function Contact(param1:b2ContactResult) : void
      {
         var _loc2_:Entity = (param1.shape1.GetBody().GetUserData() as Behaviour).GetEntity();
         var _loc3_:Entity = (param1.shape2.GetBody().GetUserData() as Behaviour).GetEntity();
         var _loc4_:Entity = _loc2_ == GetEntity() ? _loc3_ : _loc2_;
         GetEntity().AcceptMessage(new CollisionMessage(_loc4_,[param1]));
      }
   }
}

