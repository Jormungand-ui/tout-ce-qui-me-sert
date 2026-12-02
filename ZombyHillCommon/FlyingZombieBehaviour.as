package ZombyHillCommon
{
   import FGKit.Behaviours.RagdollBehaviour;
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Physics.NapeUtils;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalRevoluteJoint;
   import FGKit.Physics.PhysicalWorldNape;
   import FGKit.Properties.NumberProperty;
   import FGKit.Resources.Ragdoll;
   import FGKit.Resources.RagdollJoint;
   import FGKit.Resources.RagdollResourceManager;
   import FGKit.Sounds.FGSoundChannel;
   import FGKit.World.Entity;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import nape.constraint.Constraint;
   import nape.constraint.PivotJoint;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   
   public class FlyingZombieBehaviour extends RagdollBehaviour
   {
      
      private var m_jointDefs:Dictionary = new Dictionary();
      
      private var m_screamChannel:FGSoundChannel;
      
      private var m_brokenJointsCount:int = 0;
      
      private var m_lifeTime:Number = 0;
      
      private var m_wheel:PhysicalBody;
      
      private var m_collisionDisabled:Boolean = false;
      
      public function FlyingZombieBehaviour()
      {
         super();
         AddProperty(NumberProperty.Create("collisionTimeout",5));
         AddProperty(NumberProperty.Create("minTimeout",1));
         AddProperty(NumberProperty.Create("triggerDistance",100));
      }
      
      protected function EnableCollision() : void
      {
         var _loc1_:PhysicalBody = null;
         for each(_loc1_ in m_parts)
         {
            _loc1_.SetCollisionGroup(0,0);
            _loc1_.SetCollisionCategory(CollisionMask.ZOMBIE,CollisionMask.CAR | CollisionMask.LANDSCAPE);
         }
      }
      
      protected function DisableCollision() : void
      {
         var _loc1_:PhysicalBody = null;
         for each(_loc1_ in m_parts)
         {
            _loc1_.SetCollisionGroup(0,0);
            _loc1_.SetCollisionCategory(CollisionMask.ZOMBIE,CollisionMask.LANDSCAPE);
         }
         this.m_collisionDisabled = true;
      }
      
      public function Gunned() : void
      {
         this.DisableCollision();
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         super.Update(param1);
         if(!this.m_collisionDisabled)
         {
            _loc2_ = GetNumberPropertyValue("collisionTimeout");
            _loc3_ = GetNumberPropertyValue("minTimeout");
            _loc4_ = GetEntity().GetY() - this.m_wheel.GetPosition().y;
            if(this.m_lifeTime > _loc2_ || _loc4_ > -10 && this.m_lifeTime > _loc3_)
            {
               this.DisableCollision();
            }
         }
         this.m_lifeTime += param1;
         if(this.m_screamChannel != null)
         {
            if(this.m_screamChannel.IsPlaying())
            {
               this.m_screamChannel.SetPosition(GetEntity().GetPosition());
            }
            else
            {
               this.m_screamChannel = null;
            }
         }
      }
      
      override protected function CreateBodies() : void
      {
         super.CreateBodies();
         this.m_wheel = GetEntity().GetWorld().GetObjectPropertyValue("frontWheel") as PhysicalBody;
         this.EnableCollision();
         this.m_screamChannel = Sounds.PlayScream(GetEntity().GetWorld().GetSoundContext(),GetEntity().GetPosition(),1000);
      }
      
      private function DisablePartCollisionRecursive(param1:String) : void
      {
         var _loc4_:RagdollJoint = null;
         var _loc2_:PhysicalBody = m_parts[param1];
         _loc2_.SetCollisionGroup(0,0);
         _loc2_.SetCollisionCategory(CollisionMask.ZOMBIE,CollisionMask.LANDSCAPE);
         var _loc3_:Ragdoll = RagdollResourceManager.Instance().GetResource(GetStringPropertyValue("ragdollResource"));
         for each(_loc4_ in _loc3_.Joints)
         {
            if(_loc4_.body1 == param1)
            {
               this.DisablePartCollisionRecursive(_loc4_.body2);
            }
         }
      }
      
      override protected function CreateJoint(param1:RagdollJoint, param2:MovieClipEx) : PhysicalRevoluteJoint
      {
         var _loc3_:PhysicalRevoluteJoint = super.CreateJoint(param1,param2);
         (GetEntity().GetWorld().GetPhysicalWorld() as PhysicalWorldNape).AddBreakCallback(_loc3_.GetUniqueId(),this.OnJointBreak);
         this.m_jointDefs[_loc3_.GetUniqueId()] = param1;
         return _loc3_;
      }
      
      private function OnCollide(param1:Arbiter) : void
      {
         var _loc2_:Number = NaN;
         if(this.m_screamChannel == null)
         {
            _loc2_ = param1.totalImpulse().length();
            this.m_screamChannel = Sounds.PlayScream(GetEntity().GetWorld().GetSoundContext(),GetEntity().GetPosition(),_loc2_);
         }
      }
      
      private function OnJointBreak(param1:Constraint) : void
      {
         if(!this.m_collisionDisabled && this.m_lifeTime < 0.5 && this.m_brokenJointsCount < 5)
         {
            ++this.m_brokenJointsCount;
            GetEntity().GetWorld().dispatchEvent(new ZombieBlowEvent("zb",this.m_brokenJointsCount));
         }
         var _loc2_:PivotJoint = param1 as PivotJoint;
         var _loc3_:RagdollJoint = this.m_jointDefs[param1.id];
         this.DisablePartCollisionRecursive(_loc3_.body2);
         var _loc4_:Entity = new Entity(GetEntity().GetWorld().GetEntityTemplates().GetTemplateByFriendlyName("blood"));
         var _loc5_:Point = NapeUtils.VecToPointScaled(new Vec2(_loc2_.r1x,_loc2_.r1y));
         (_loc4_.GetBehaviourByClass(BloodBehaviour) as BloodBehaviour).Init(m_parts[_loc3_.body1],_loc5_);
         GetEntity().GetWorld().AddEntity(_loc4_);
         var _loc6_:Entity = new Entity(GetEntity().GetWorld().GetEntityTemplates().GetTemplateByFriendlyName("blood"));
         var _loc7_:Point = NapeUtils.VecToPointScaled(new Vec2(_loc2_.r2x,_loc2_.r2y));
         (_loc6_.GetBehaviourByClass(BloodBehaviour) as BloodBehaviour).Init(m_parts[_loc3_.body2],_loc7_);
         GetEntity().GetWorld().AddEntity(_loc6_);
      }
   }
}

