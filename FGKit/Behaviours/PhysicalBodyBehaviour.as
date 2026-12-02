package FGKit.Behaviours
{
   import Box2D.Collision.Shapes.b2Shape;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalWorld;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.World.Collision;
   import flash.geom.Point;
   
   public class PhysicalBodyBehaviour extends PhysicalSystemBehaviour
   {
      
      protected var m_body:PhysicalBody;
      
      private var m_forceProp:PointProperty;
      
      public function PhysicalBodyBehaviour()
      {
         super();
         AddProperty(NumberProperty.Create("density",0));
         AddProperty(NumberProperty.Create("friction",0.1));
         AddProperty(NumberProperty.Create("restitution",0.1));
         this.m_forceProp = PointProperty.Create("force",0,0);
         AddProperty(this.m_forceProp);
         AddProperty(NumberProperty.Create("damping",0.05));
         AddProperty(IntProperty.Create("categoryBits",1));
         AddProperty(IntProperty.Create("maskBits",65535));
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         var _loc2_:Number = NaN;
         if(param1 == "damping" && this.m_body != null)
         {
            _loc2_ = GetNumberPropertyValue("damping");
         }
      }
      
      override protected function CreateBodies() : void
      {
         var _loc3_:Collision = null;
         var _loc4_:Number = NaN;
         var _loc5_:b2Shape = null;
         var _loc1_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         _loc4_ = GetNumberPropertyValue("damping");
         this.m_body = _loc1_.CreateBody(GetEntity().GetPosition(),GetEntity().GetRotation(),_loc4_,_loc4_);
         for each(_loc3_ in GetEntity().GetCollisions())
         {
            for each(_loc5_ in _loc3_.GetShape().GetB2Shapes())
            {
               this.m_body.CreateShapeFromB2Shape(_loc5_,null,GetNumberPropertyValue("density"),GetNumberPropertyValue("friction"),GetNumberPropertyValue("restitution"));
            }
         }
         this.m_body.Initialize();
         this.m_body.SetCollisionGroup(0,0);
         this.m_body.SetCollisionCategory(GetIntPropertyValue("categoryBits"),GetIntPropertyValue("maskBits"));
      }
      
      override protected function BodiesCreated() : Boolean
      {
         return this.m_body != null;
      }
      
      override protected function DestroyBodies() : void
      {
         this.m_body.Dispose();
         this.m_body = null;
      }
      
      public function ApplyForce(param1:Point, param2:Point) : void
      {
         if(this.m_body != null)
         {
            this.m_body.ApplyForce(param1,param2);
         }
      }
      
      public function ApplyImpulse(param1:Point, param2:Point) : void
      {
         if(this.m_body != null)
         {
            this.m_body.ApplyImpulse(param1,param2);
         }
      }
      
      override public function OnPhysicsStep(param1:Number) : void
      {
         var _loc2_:Point = null;
         if(this.m_body != null)
         {
            _loc2_ = this.m_forceProp.GetValue();
            if(_loc2_.x != 0 || _loc2_.y != 0)
            {
               this.m_body.ApplyForce(_loc2_,this.m_body.GetPosition());
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         if(this.m_body != null && this.m_body.IsDynamic())
         {
            GetEntity().SetPosition(this.m_body.GetPosition());
            GetEntity().SetRotation(this.m_body.GetRotation());
         }
      }
      
      public function GetBody() : PhysicalBody
      {
         return this.m_body;
      }
      
      public function SetLinearDamping(param1:Number) : void
      {
         if(this.m_body != null)
         {
            this.m_body.SetLinearDamping(param1);
         }
      }
   }
}

