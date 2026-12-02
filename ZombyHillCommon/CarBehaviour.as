package ZombyHillCommon
{
   import Box2D.Collision.Shapes.b2Shape;
   import FGKit.Behaviours.PhysicalSystemBehaviour;
   import FGKit.InputManager;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalBodyNape;
   import FGKit.Physics.PhysicalGrooveJoint;
   import FGKit.Physics.PhysicalShape;
   import FGKit.Physics.PhysicalSpringJoint;
   import FGKit.Physics.PhysicalWorld;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointArrayProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Shapes.PolygonShape;
   import FGKit.Sounds.FGSound;
   import FGKit.Sounds.FGSoundChannel;
   import FGKit.Utils;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import nape.phys.Body;
   
   public class CarBehaviour extends PhysicalSystemBehaviour
   {
      
      private var m_wheels:Array = null;
      
      private var m_body:PhysicalBody;
      
      public var m_joints:Array = null;
      
      private var m_fuel:Number = 0;
      
      private var m_boost:Number = 0;
      
      private var m_isBoosting:Boolean = false;
      
      private var m_engineSounds:Array;
      
      private var m_engineSoundChannels:Array;
      
      private var m_engineSpeed:Number = 0;
      
      private var m_fuelUsed:int = 0;
      
      private var m_boostSoundChannel:FGSoundChannel;
      
      private var m_stailed:Boolean = false;
      
      private var m_wheelsBlocked:Boolean = false;
      
      private var m_brakeForced:Boolean = false;
      
      public var m_superWheel:Boolean = false;
      
      public function CarBehaviour()
      {
         super();
         AddProperty(NumberProperty.Create("chasisDamping",0.01));
         AddProperty(NumberProperty.Create("chasisAngularDamping",0.0001));
         AddProperty(NumberProperty.Create("chasisDensity",0.1));
         AddProperty(NumberProperty.Create("chasisFriction",0.1));
         AddProperty(NumberProperty.Create("chasisRestitution",0.1));
         AddProperty(PointArrayProperty.Create("chasisCollision",[new Point(0,0),new Point(50,0),new Point(50,50)]));
         AddProperty(PointArrayProperty.Create("bumperCollision",[]));
         AddProperty(NumberProperty.Create("wheelRadius",20));
         AddProperty(NumberProperty.Create("wheelDensity",1));
         AddProperty(NumberProperty.Create("wheelFriction",0.1));
         AddProperty(NumberProperty.Create("wheelRestitution",0.1));
         AddProperty(NumberProperty.Create("wheelDamping",0.5));
         AddProperty(IntProperty.Create("drivingWheels",1));
         AddProperty(NumberProperty.Create("motorSpeed",1));
         AddProperty(NumberProperty.Create("motorTorque",1));
         AddProperty(NumberProperty.Create("fuelCount",5));
         AddProperty(NumberProperty.Create("boostCount",5));
         AddProperty(PointProperty.Create("boostForce",2000,0));
         AddProperty(PointProperty.Create("boostPoint",0,0));
         AddProperty(NumberProperty.Create("adjustTorque",1500));
         AddProperty(NumberProperty.Create("suspensionLength",10));
         AddProperty(NumberProperty.Create("suspensionStiffness",1000));
         AddProperty(NumberProperty.Create("suspensionDamping",0.99));
         AddProperty(NumberProperty.Create("brakeDamping",0.99));
         AddProperty(IntProperty.Create("soundSet",2));
      }
      
      override protected function CreateBodies() : void
      {
         this.CreateChasis();
         this.CreateWheels();
         this.m_fuel = GetNumberPropertyValue("fuelCount");
         this.m_boost = GetNumberPropertyValue("boostCount");
      }
      
      private function CreateChasis() : void
      {
         var _loc5_:b2Shape = null;
         var _loc6_:Array = null;
         var _loc7_:PhysicalShape = null;
         var _loc8_:PolygonShape = null;
         var _loc9_:b2Shape = null;
         var _loc10_:PhysicalShape = null;
         var _loc1_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         var _loc2_:Number = GetNumberPropertyValue("chasisDamping");
         var _loc3_:Number = GetNumberPropertyValue("chasisAngularDamping");
         this.m_body = _loc1_.CreateBody(GetEntity().GetPosition(),GetEntity().GetRotation(),_loc2_,_loc3_);
         var _loc4_:PolygonShape = new PolygonShape(GetArrayPropertyValue("chasisCollision"));
         for each(_loc5_ in _loc4_.GetB2Shapes())
         {
            _loc7_ = this.m_body.CreateShapeFromB2Shape(_loc5_,null,GetNumberPropertyValue("chasisDensity"),GetNumberPropertyValue("chasisFriction"),GetNumberPropertyValue("chasisRestitution"));
            _loc7_.SetCollisionGroup(0,4294967295);
            _loc7_.SetCollisionCategory(CollisionMask.CAR,CollisionMask.BOX | CollisionMask.LANDSCAPE | CollisionMask.ZOMBIE);
         }
         _loc6_ = GetArrayPropertyValue("bumperCollision");
         if(_loc6_.length > 0)
         {
            _loc8_ = new PolygonShape(_loc6_);
            for each(_loc9_ in _loc8_.GetB2Shapes())
            {
               _loc10_ = this.m_body.CreateShapeFromB2Shape(_loc9_,null,GetNumberPropertyValue("chasisDensity"),GetNumberPropertyValue("chasisFriction"),GetNumberPropertyValue("chasisRestitution"));
               _loc10_.SetCollisionGroup(0,4294967295);
               _loc10_.SetCollisionCategory(CollisionMask.CAR,CollisionMask.BOX | CollisionMask.ZOMBIE);
            }
         }
         this.m_body.Initialize();
      }
      
      private function CreateWheels() : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         var _loc4_:Matrix = null;
         var _loc5_:Number = NaN;
         var _loc6_:PhysicalBody = null;
         var _loc7_:Number = NaN;
         var _loc8_:PhysicalGrooveJoint = null;
         var _loc9_:PhysicalSpringJoint = null;
         var _loc1_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         this.m_wheels = [];
         this.m_joints = [];
         for each(_loc2_ in (GetEntity().GetGraphic() as CarGraphic).GetWheelPositions())
         {
            _loc3_ = GetEntity().GetTransform().transformPoint(_loc2_);
            _loc4_ = GetEntity().GetTransform().clone();
            _loc4_.tx = 0;
            _loc4_.ty = 0;
            _loc5_ = GetNumberPropertyValue("wheelDamping");
            _loc6_ = _loc1_.CreateBody(_loc3_,0,_loc5_,_loc5_);
            _loc6_.CreateCircleShape(GetNumberPropertyValue("wheelRadius"),GetNumberPropertyValue("wheelDensity"),GetNumberPropertyValue("wheelFriction"),GetNumberPropertyValue("wheelRestitution"));
            _loc6_.Initialize();
            _loc6_.SetCollisionGroup(0,4294967295);
            _loc6_.SetCollisionCategory(CollisionMask.CAR,CollisionMask.BOX | CollisionMask.LANDSCAPE | CollisionMask.ZOMBIE);
            _loc7_ = GetNumberPropertyValue("suspensionLength");
            _loc8_ = _loc1_.CreateGrooveJoint(this.m_body,_loc6_,_loc3_.add(_loc4_.transformPoint(new Point(0,-_loc7_))),_loc3_,_loc3_);
            _loc9_ = _loc1_.CreateSpringJoint(this.m_body,_loc6_,_loc3_.add(_loc4_.transformPoint(new Point(0,-100))),_loc3_,100,GetNumberPropertyValue("suspensionStiffness"),GetNumberPropertyValue("suspensionDamping"));
            this.m_wheels.push(_loc6_);
            this.m_joints.push(_loc8_);
         }
      }
      
      override protected function BodiesCreated() : Boolean
      {
         return this.m_wheels != null;
      }
      
      override protected function DestroyBodies() : void
      {
         var _loc1_:PhysicalBody = null;
         for each(_loc1_ in this.m_wheels)
         {
            _loc1_.Dispose();
         }
         this.m_wheels = null;
         this.m_joints = null;
         this.m_body.Dispose();
         this.m_body = null;
      }
      
      override public function OnPhysicsStep(param1:Number) : void
      {
         var _loc6_:Matrix = null;
         var _loc7_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:Point = null;
         var _loc10_:PhysicalBody = null;
         var _loc11_:Number = NaN;
         super.OnPhysicsStep(param1);
         if(this.m_wheelsBlocked)
         {
            this.m_isBoosting = false;
            return;
         }
         if(GetEntity().GetWorld().GetInputManager().IsActionActive(InputManager.ACTION_LEFT))
         {
            this.m_body.ApplyTorque(-GetNumberPropertyValue("adjustTorque"));
         }
         if(GetEntity().GetWorld().GetInputManager().IsActionActive(InputManager.ACTION_RIGHT))
         {
            this.m_body.ApplyTorque(GetNumberPropertyValue("adjustTorque"));
         }
         var _loc2_:Boolean = GetEntity().GetWorld().GetInputManager().IsActionActive(InputManager.ACTION_FIRE);
         if(_loc2_ && this.m_boost > 0)
         {
            this.m_boost = Utils.AdvanceNumber(this.m_boost,0,param1);
            this.m_isBoosting = true;
            _loc6_ = new Matrix();
            _loc6_.rotate(GetEntity().GetRotation());
            _loc7_ = _loc6_.transformPoint(GetPointPropertyValue("boostForce"));
            _loc8_ = _loc7_.length;
            _loc7_.y *= 0.1;
            _loc7_.normalize(_loc8_);
            _loc9_ = GetEntity().GetTransform().transformPoint(GetPointPropertyValue("boostPoint"));
            this.m_body.ApplyForce(_loc7_,_loc9_);
         }
         else
         {
            this.m_isBoosting = false;
         }
         var _loc3_:int = GetIntPropertyValue("drivingWheels");
         this.m_fuelUsed = 0;
         var _loc4_:int = 0;
         while(_loc4_ < this.m_wheels.length)
         {
            _loc10_ = this.m_wheels[_loc4_];
            if(_loc4_ < _loc3_ && this.m_fuel > 0 && this.IsAcceleratorPressed() && _loc10_.GetSpin() < GetNumberPropertyValue("motorSpeed"))
            {
               _loc10_.ApplyTorque(GetNumberPropertyValue("motorTorque"));
               ++this.m_fuelUsed;
            }
            if(this.IsBrakePressed())
            {
               _loc10_.SetAngularDamping(GetNumberPropertyValue("brakeDamping"));
            }
            else
            {
               _loc10_.SetAngularDamping(GetNumberPropertyValue("wheelDamping"));
            }
            _loc4_++;
         }
         var _loc5_:Number = Math.max(this.m_body.GetVelocity().length - 1300,0) * 0.003 + GetNumberPropertyValue("chasisDamping");
         _loc5_ = Math.min(0.999,_loc5_);
         this.m_body.SetLinearDamping(_loc5_);
         if(this.m_fuelUsed > 0)
         {
            _loc11_ = this.m_superWheel ? 1.25 : 1;
            this.m_fuel = Utils.AdvanceNumber(this.m_fuel,0,param1 * (this.m_fuelUsed / _loc3_) * _loc11_);
         }
      }
      
      private function CreateSounds() : void
      {
         var _loc1_:int = GetIntPropertyValue("soundSet");
         switch(_loc1_)
         {
            case 1:
         }
         this.m_engineSounds = [{
            "sound":Sounds.m_newHatchEngine[0],
            "minSpeed":0,
            "maxSpeed":200
         },{
            "sound":Sounds.m_newHatchEngine[1],
            "minSpeed":200,
            "maxSpeed":300
         },{
            "sound":Sounds.m_newHatchEngine[2],
            "minSpeed":300,
            "maxSpeed":400
         },{
            "sound":Sounds.m_newHatchEngine[3],
            "minSpeed":400,
            "maxSpeed":450
         },{
            "sound":Sounds.m_newHatchEngine[4],
            "minSpeed":450,
            "maxSpeed":500
         },{
            "sound":Sounds.m_newHatchEngine[5],
            "minSpeed":500,
            "maxSpeed":600
         },{
            "sound":Sounds.m_newHatchEngine[6],
            "minSpeed":600,
            "maxSpeed":700
         },{
            "sound":Sounds.m_newHatchEngine[7],
            "minSpeed":700,
            "maxSpeed":5000
         }];
      }
      
      private function IsAcceleratorPressed() : Boolean
      {
         return !this.m_brakeForced && GetEntity().GetWorld().GetInputManager().IsActionActive(InputManager.ACTION_UP);
      }
      
      private function IsBrakePressed() : Boolean
      {
         return this.m_brakeForced || GetEntity().GetWorld().GetInputManager().IsActionActive(InputManager.ACTION_DOWN);
      }
      
      private function GetDesiredEngineSpeed() : Number
      {
         if(this.m_wheelsBlocked || this.m_fuel == 0 || this.m_stailed)
         {
            return 0;
         }
         var _loc1_:Number = this.m_body.GetVelocity().length * 0.6;
         if(this.m_fuelUsed)
         {
            _loc1_ *= 2.1;
         }
         if(this.IsAcceleratorPressed())
         {
            _loc1_ += 200;
         }
         return _loc1_;
      }
      
      private function UpdateEngineSpeed(param1:Number) : void
      {
         var _loc2_:Number = this.GetDesiredEngineSpeed();
         if(this.m_engineSpeed < _loc2_)
         {
            this.m_engineSpeed = Utils.AdvanceNumber(this.m_engineSpeed,_loc2_,param1 * 1000);
         }
         else
         {
            this.m_engineSpeed = Utils.AdvanceNumber(this.m_engineSpeed,_loc2_,param1 * 1000);
         }
      }
      
      private function GetDesiredVolume(param1:Object) : Number
      {
         if(this.m_stailed)
         {
            return 0;
         }
         var _loc3_:Number = 0;
         if(this.m_engineSpeed < param1.minSpeed)
         {
            _loc3_ = param1.minSpeed - this.m_engineSpeed;
         }
         else if(this.m_engineSpeed > param1.maxSpeed)
         {
            _loc3_ = this.m_engineSpeed - param1.maxSpeed;
         }
         return Math.max(1 - _loc3_ / 25,0);
      }
      
      private function ProcessSounds(param1:Number) : void
      {
         var _loc4_:Object = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(this.m_engineSounds == null)
         {
            this.CreateSounds();
            this.m_engineSoundChannels = [];
         }
         this.UpdateEngineSpeed(param1);
         if(this.m_engineSpeed == 0 && this.m_fuel == 0 && !this.m_stailed)
         {
            this.m_stailed = true;
            switch(GetIntPropertyValue("soundSet"))
            {
               case 1:
                  GetEntity().GetWorld().GetSoundContext().PlaySound(Sounds.m_hatchStail,null,1,1);
                  break;
               case 2:
                  GetEntity().GetWorld().GetSoundContext().PlaySound(Sounds.m_pickupStail,null,1,1);
                  break;
               case 3:
                  GetEntity().GetWorld().GetSoundContext().PlaySound(Sounds.m_truckStail,null,1,1);
            }
         }
         var _loc2_:Number = Math.min(1,0.2 + this.m_engineSpeed * 0.0005);
         var _loc3_:int = 0;
         while(_loc3_ < this.m_engineSounds.length)
         {
            _loc4_ = this.m_engineSounds[_loc3_];
            _loc5_ = this.GetDesiredVolume(_loc4_) * _loc2_;
            if(_loc5_ > 0 && (this.m_engineSoundChannels[_loc3_] == null || !this.m_engineSoundChannels[_loc3_].IsPlaying()))
            {
               this.m_engineSoundChannels[_loc3_] = GetEntity().GetWorld().GetSoundContext().PlaySound(_loc4_.sound as FGSound,null,2147483647,_loc5_);
            }
            else if(this.m_engineSoundChannels[_loc3_] != null)
            {
               _loc6_ = Number(this.m_engineSoundChannels[_loc3_].GetVolume());
               _loc7_ = _loc5_ > _loc6_ ? Utils.AdvanceNumber(_loc6_,_loc5_,param1 * 7) : Utils.AdvanceNumber(_loc6_,_loc5_,param1 * 5);
               if(_loc7_ > 0 || _loc6_ > 0)
               {
                  this.m_engineSoundChannels[_loc3_].SetVolume(_loc7_);
               }
               else
               {
                  this.m_engineSoundChannels[_loc3_].Stop();
                  this.m_engineSoundChannels[_loc3_] = null;
               }
            }
            _loc3_++;
         }
         if(this.IsBoosting())
         {
            if(this.m_boostSoundChannel == null || !this.m_boostSoundChannel.IsPlaying())
            {
               switch(GetIntPropertyValue("soundSet"))
               {
                  case 1:
                     this.m_boostSoundChannel = GetEntity().GetWorld().GetSoundContext().PlaySound(Sounds.m_boost1,null,1,0);
                     break;
                  case 2:
                     this.m_boostSoundChannel = GetEntity().GetWorld().GetSoundContext().PlaySound(Sounds.m_boost2,null,1,0);
                     break;
                  case 3:
                     this.m_boostSoundChannel = GetEntity().GetWorld().GetSoundContext().PlaySound(Sounds.m_boost3,null,1,0);
               }
            }
            else
            {
               this.m_boostSoundChannel.SetVolume(Utils.AdvanceNumber(this.m_boostSoundChannel.GetVolume(),1.5,param1 * 4));
            }
         }
         else if(this.m_boostSoundChannel != null)
         {
            this.m_boostSoundChannel.SetVolume(Utils.AdvanceNumber(this.m_boostSoundChannel.GetVolume(),0,param1 * 4));
            if(!this.m_boostSoundChannel.IsPlaying() || this.m_boostSoundChannel.GetVolume() == 0)
            {
               this.m_boostSoundChannel.Stop();
               this.m_boostSoundChannel = null;
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         if(this.m_body != null)
         {
            GetEntity().SetPosition(this.m_body.GetPosition());
            GetEntity().SetRotation(this.m_body.GetRotation());
         }
         this.ProcessSounds(param1);
      }
      
      public function GetBody() : PhysicalBody
      {
         return this.m_body;
      }
      
      public function GetFuel() : Number
      {
         return this.m_fuel;
      }
      
      public function GetBoost() : Number
      {
         return this.m_boost;
      }
      
      public function IsBoosting() : Boolean
      {
         return this.m_isBoosting;
      }
      
      public function GetWheels() : Array
      {
         return this.m_wheels;
      }
      
      public function Brake() : void
      {
         this.m_body.SetLinearDamping(0.995);
         this.BlockWheels();
      }
      
      public function IsWheelsBlocked() : Boolean
      {
         return this.m_wheelsBlocked;
      }
      
      public function BlockWheels() : void
      {
         var _loc2_:PhysicalBody = null;
         var _loc3_:Body = null;
         this.m_wheelsBlocked = true;
         var _loc1_:int = 0;
         while(_loc1_ < this.m_wheels.length)
         {
            _loc2_ = this.m_wheels[_loc1_];
            _loc2_.SetAngularDamping(1);
            if(_loc1_ == 0 || this.m_wheels.length == 3 && _loc1_ == 2)
            {
               _loc3_ = (_loc2_ as PhysicalBodyNape).GetRawBody();
               _loc3_.stopRotation();
            }
            _loc1_++;
         }
         this.m_body.SetCollisionGroup(0,0);
      }
      
      public function IsOutOfFuelAndBoost() : Boolean
      {
         return this.m_fuel <= 0 && this.m_boost <= 0;
      }
   }
}

