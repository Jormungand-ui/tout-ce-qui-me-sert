package ZombyHillCommon
{
   import FGKit.Behaviours.PhysicalSystemBehaviour;
   import FGKit.Graphics.MovieClipGraphic;
   import FGKit.Messages.DamageMessage;
   import FGKit.Messages.Message;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalBodyNape;
   import FGKit.Physics.PhysicalShape;
   import FGKit.Physics.PhysicalShapeNape;
   import FGKit.Physics.PhysicalWorldNape;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Sounds.FGSoundChannel;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import nape.shape.Shape;
   
   public class WalkingZomby extends PhysicalSystemBehaviour
   {
      
      private var m_body:PhysicalBody;
      
      private var m_collided:Boolean = false;
      
      private var m_life:int;
      
      private var m_sayBrains:Boolean = true;
      
      private var m_brainsChannel:FGSoundChannel;
      
      public function WalkingZomby()
      {
         super();
         AddProperty(IntProperty.Create("life",3));
         AddProperty(StringProperty.Create("ragdollTemplate","Zombie"));
         this.m_sayBrains = Math.random() < 0.54;
      }
      
      override protected function CreateBodies() : void
      {
         this.m_body = GetEntity().GetWorld().GetPhysicalWorld().CreateBody(GetEntity().GetPosition(),0,0,0);
         var _loc1_:PhysicalShape = this.m_body.CreateRectangleShape(GetEntity().GetCollisionAt(0).GetShape().GetLocalBounds(),0,0,0,0);
         _loc1_.SetCollisionGroup(0,4294967295);
         (GetEntity().GetWorld().GetPhysicalWorld() as PhysicalWorldNape).AddSenseCallback((_loc1_ as PhysicalShapeNape).GetRawShape().id,this.OnCarCollided);
         this.m_body.Initialize();
         this.m_life = GetIntPropertyValue("life");
         var _loc2_:MovieClipGraphic = GetEntity().GetGraphic() as MovieClipGraphic;
         _loc2_.SetIntPropertyValue("frame",Utils.RandomInt(1,_loc2_.GetTotalFrames()));
      }
      
      override public function AcceptMessage(param1:Message) : Boolean
      {
         if(param1 is DamageMessage)
         {
            this.m_life -= (param1 as DamageMessage).GetAmount();
            return true;
         }
         return false;
      }
      
      private function OnCarCollided() : void
      {
         this.m_collided = true;
      }
      
      override protected function DestroyBodies() : void
      {
         var _loc1_:Shape = (this.m_body as PhysicalBodyNape).GetRawBody().shapes.next;
         (GetEntity().GetWorld().GetPhysicalWorld() as PhysicalWorldNape).RemoveSenseCallback(_loc1_.id);
         this.m_body.Dispose();
         this.m_body = null;
      }
      
      override protected function BodiesCreated() : Boolean
      {
         return this.m_body != null;
      }
      
      private function Rand(param1:Dictionary) : PhysicalBody
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            _loc2_.push(_loc3_);
         }
         _loc4_ = _loc2_[Utils.RandomInt(0,_loc2_.length - 1)];
         return param1[_loc4_];
      }
      
      override public function OnPhysicsStep(param1:Number) : void
      {
         var _loc2_:String = null;
         var _loc3_:Entity = null;
         var _loc4_:FlyingZombieBehaviour = null;
         var _loc5_:Point = null;
         var _loc6_:PhysicalBody = null;
         var _loc7_:Entity = null;
         var _loc8_:Entity = null;
         var _loc9_:CarBehaviour = null;
         if(this.m_collided || this.m_life <= 0)
         {
            _loc2_ = GetStringPropertyValue("ragdollTemplate");
            _loc3_ = new Entity(GetEntity().GetWorld().GetEntityTemplates().GetTemplateByFriendlyName(_loc2_));
            _loc4_ = _loc3_.GetBehaviourByClass(FlyingZombieBehaviour) as FlyingZombieBehaviour;
            if(this.m_life <= 0)
            {
               _loc4_.SetNumberPropertyValue("breakForce",_loc4_.GetNumberPropertyValue("breakForce") * 2);
            }
            _loc3_.SetPosition(GetEntity().GetPosition());
            _loc3_.SetRotation(GetEntity().GetRotation());
            GetEntity().GetWorld().AddEntity(_loc3_);
            if(this.m_life <= 0)
            {
               _loc5_ = new Point(Utils.Random(1000,1800),Utils.Random(-1000,100));
               _loc6_ = this.Rand(_loc4_.GetParts());
               _loc6_.ApplyImpulse(_loc5_,_loc6_.GetPosition());
               _loc7_ = new Entity(GetEntity().GetWorld().GetEntityTemplates().GetTemplateByFriendlyName("blood"));
               (_loc7_.GetBehaviourByClass(BloodBehaviour) as BloodBehaviour).Init(_loc6_,new Point(0,0));
               GetEntity().GetWorld().AddEntity(_loc7_);
               _loc4_.Gunned();
            }
            else
            {
               _loc8_ = GetEntity().GetWorld().GetObjectPropertyValue("car") as Entity;
               _loc9_ = _loc8_.GetBehaviourByClass(CarBehaviour) as CarBehaviour;
               Sounds.PlayHit(GetEntity().GetWorld().GetSoundContext(),GetEntity().GetPosition(),_loc9_.GetBody().GetVelocity().length);
            }
            SetActive(false);
            GetEntity().RemoveFromWorld();
            if(this.m_brainsChannel != null)
            {
               this.m_brainsChannel.Stop();
               this.m_brainsChannel = null;
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         var _loc2_:Entity = GetEntity().GetWorld().GetObjectPropertyValue("car") as Entity;
         var _loc3_:CarBehaviour = _loc2_.GetBehaviourByClass(CarBehaviour) as CarBehaviour;
         if(this.m_brainsChannel != null)
         {
            this.m_brainsChannel.SetPosition(GetEntity().GetPosition());
         }
         else if(this.m_sayBrains)
         {
            _loc4_ = _loc3_.GetBody().GetVelocity().x;
            _loc5_ = (_loc2_.GetBehaviourByClass(CarWeaponBehaviour) as CarWeaponBehaviour).GetAmmoCount();
            if(_loc4_ < 400 && _loc5_ == 0)
            {
               this.m_brainsChannel = Sounds.PlayBrains(GetEntity().GetWorld().GetSoundContext(),GetEntity().GetPosition());
               this.m_sayBrains = false;
            }
         }
         if(this.m_body != null)
         {
            this.m_body.SetPosition(GetEntity().GetPosition());
         }
      }
   }
}

