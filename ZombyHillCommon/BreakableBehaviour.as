package ZombyHillCommon
{
   import FGKit.Behaviours.MCphysicalBodyBehaviourBase;
   import FGKit.Behaviours.PhysicalBodyBehaviour;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalBodyNape;
   import FGKit.Physics.PhysicalWorldNape;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplate;
   import flash.geom.Point;
   import nape.dynamics.Arbiter;
   import nape.shape.Shape;
   
   public class BreakableBehaviour extends PhysicalBodyBehaviour
   {
      
      private var m_breakImpulseProp:NumberProperty;
      
      public function BreakableBehaviour()
      {
         super();
         this.m_breakImpulseProp = NumberProperty.Create("breakImpulse",500);
         AddProperty(this.m_breakImpulseProp);
         AddProperty(StringProperty.Create("brokenTemplate","BrokenBox"));
      }
      
      override protected function CreateBodies() : void
      {
         super.CreateBodies();
         var _loc1_:Shape = (m_body as PhysicalBodyNape).GetRawBody().shapes.next;
         (GetEntity().GetWorld().GetPhysicalWorld() as PhysicalWorldNape).AddCollisionCallback(_loc1_,this.OnCollide);
      }
      
      override protected function DestroyBodies() : void
      {
         var _loc1_:Shape = (m_body as PhysicalBodyNape).GetRawBody().shapes.next;
         (GetEntity().GetWorld().GetPhysicalWorld() as PhysicalWorldNape).RemoveCollisionCallback(_loc1_.id);
         super.DestroyBodies();
      }
      
      private function Break() : void
      {
         var _loc4_:PhysicalBody = null;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         var _loc1_:EntityTemplate = GetEntity().GetWorld().GetEntityTemplates().GetTemplateByFriendlyName(GetStringPropertyValue("brokenTemplate"));
         var _loc2_:Entity = new Entity(_loc1_);
         _loc2_.SetPosition(GetEntity().GetPosition());
         _loc2_.SetRotation(GetEntity().GetRotation());
         GetEntity().GetWorld().AddEntity(_loc2_);
         var _loc3_:MCphysicalBodyBehaviourBase = _loc2_.GetBehaviourByClass(MCphysicalBodyBehaviourBase) as MCphysicalBodyBehaviourBase;
         for each(_loc4_ in _loc3_.GetParts())
         {
            _loc5_ = m_body.GetVelocity();
            _loc6_ = new Point(Utils.Random(-_loc5_.length * 0.5,_loc5_.length * 0.5),Utils.Random(-_loc5_.length * 0.5,_loc5_.length * 0.1));
            _loc4_.SetVelocity(_loc5_.add(_loc6_));
            _loc4_.SetSpin(m_body.GetSpin() + Utils.Random(-50,50));
         }
         GetEntity().RemoveFromWorld();
      }
      
      private function OnCollide(param1:Arbiter) : void
      {
         var _loc2_:Number = param1.totalImpulse().length();
         Sounds.PlayBoxHit(GetEntity().GetWorld().GetSoundContext(),GetEntity().GetPosition(),_loc2_);
         if(_loc2_ > this.m_breakImpulseProp.GetValue())
         {
            this.Break();
         }
      }
   }
}

