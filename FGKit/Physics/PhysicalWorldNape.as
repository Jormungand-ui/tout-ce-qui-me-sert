package FGKit.Physics
{
   import FGKit.Utils;
   import cx.CxFastAllocList_Callback;
   import flash.Boot;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import nape.callbacks.Callback;
   import nape.callbacks.CbType;
   import nape.constraint.Constraint;
   import nape.constraint.DampedSpring;
   import nape.constraint.GrooveJoint;
   import nape.constraint.PivotJoint;
   import nape.constraint.RotaryLimitJoint;
   import nape.geom.AABB;
   import nape.phys.Body;
   import nape.phys.Properties;
   import nape.shape.Shape;
   import nape.space.Space;
   import nape.space.UniformSleepSpace;
   
   public class PhysicalWorldNape extends PhysicalWorld
   {
      
      private static var h:Boot = new Boot();
      
      private var m_world:Space;
      
      private var m_ground:PhysicalBody;
      
      private var m_senseCallbacks:Dictionary = new Dictionary();
      
      private var m_collisionCallbacks:Dictionary = new Dictionary();
      
      private var m_breakCallbacks:Dictionary = new Dictionary();
      
      private var m_breakDependencies:Dictionary = new Dictionary();
      
      public function PhysicalWorldNape(param1:Rectangle, param2:Point)
      {
         super();
         var _loc3_:AABB = new AABB(param1.x * Utils.PhysicsScale,param1.y * Utils.PhysicsScale,param1.right * Utils.PhysicsScale,param1.bottom * Utils.PhysicsScale);
         this.m_world = new UniformSleepSpace(_loc3_,100,NapeUtils.PointToVecScaled(param2));
         this.m_ground = new PhysicalBodyNape(this.m_world.STATIC,this.m_world);
         this.m_world.addCbSenseBegin(CbType.DEFAULT,CbType.DEFAULT);
         this.m_world.addCbBegin(CbType.DEFAULT + 1,CbType.DEFAULT);
         this.m_world.addCbBegin(CbType.DEFAULT,CbType.DEFAULT + 1);
         this.m_world.addCbBegin(CbType.DEFAULT + 1,CbType.DEFAULT + 1);
      }
      
      override public function CreateBody(param1:Point, param2:Number, param3:Number, param4:Number) : PhysicalBody
      {
         var _loc5_:Properties = new Properties();
         _loc5_.angDamp = 1 - param4;
         _loc5_.linDamp = 1 - param3;
         var _loc6_:Body = new Body(param1.x * Utils.PhysicsScale,param1.y * Utils.PhysicsScale,_loc5_);
         _loc6_.setAngle(param2);
         return new PhysicalBodyNape(_loc6_,this.m_world);
      }
      
      override public function CreateRevoluteJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Number = NaN, param5:Number = NaN) : PhysicalRevoluteJoint
      {
         var _loc6_:Body = (param1 as PhysicalBodyNape).GetRawBody();
         var _loc7_:Body = (param2 as PhysicalBodyNape).GetRawBody();
         var _loc8_:PivotJoint = new PivotJoint(_loc6_,_loc7_,NapeUtils.PointToVecScaled(param3));
         this.m_world.addConstraint(_loc8_);
         var _loc9_:RotaryLimitJoint = null;
         if(!isNaN(param4) && !isNaN(param5))
         {
            _loc9_ = new RotaryLimitJoint(_loc6_,_loc7_,param4 + _loc7_.a - _loc6_.a,param5 + _loc7_.a - _loc6_.a);
            this.m_world.addConstraint(_loc9_);
         }
         _loc8_.cbBreak = true;
         this.m_breakDependencies[_loc8_.id] = _loc9_;
         return new PhysicalRevoluteJointNape(_loc8_,_loc9_);
      }
      
      override public function CreateGrooveJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Point, param5:Point) : PhysicalGrooveJoint
      {
         var _loc6_:Body = (param1 as PhysicalBodyNape).GetRawBody();
         var _loc7_:Body = (param2 as PhysicalBodyNape).GetRawBody();
         var _loc8_:GrooveJoint = new GrooveJoint(_loc6_,_loc7_,NapeUtils.PointToVecScaled(param3),NapeUtils.PointToVecScaled(param4),NapeUtils.PointToVecScaled(param5));
         this.m_world.addConstraint(_loc8_);
         return new PhysicalGrooveJointNape(_loc8_);
      }
      
      override public function CreateSpringJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Point, param5:Number, param6:Number, param7:Number) : PhysicalSpringJoint
      {
         var _loc8_:Body = (param1 as PhysicalBodyNape).GetRawBody();
         var _loc9_:Body = (param2 as PhysicalBodyNape).GetRawBody();
         var _loc10_:DampedSpring = new DampedSpring(_loc8_,_loc9_,NapeUtils.PointToVecScaled(param3),NapeUtils.PointToVecScaled(param4),param5 * Utils.PhysicsScale,param6,param7);
         this.m_world.addConstraint(_loc10_);
         return new PhysicalSpringJointNape(_loc10_);
      }
      
      public function AddSenseCallback(param1:int, param2:Function) : void
      {
         this.m_senseCallbacks[param1] = param2;
      }
      
      public function RemoveSenseCallback(param1:int) : void
      {
         delete this.m_senseCallbacks[param1];
      }
      
      public function AddCollisionCallback(param1:Shape, param2:Function) : void
      {
         param1.cbType = CbType.DEFAULT + 1;
         this.m_collisionCallbacks[param1.id] = param2;
      }
      
      public function RemoveCollisionCallback(param1:int) : void
      {
         delete this.m_collisionCallbacks[param1];
      }
      
      public function AddBreakCallback(param1:int, param2:Function) : void
      {
         this.m_breakCallbacks[param1] = param2;
      }
      
      override public function Update(param1:Number, param2:Number) : void
      {
         var _loc3_:int = this.m_world.properties.size();
         this.m_world.step(param1,param2,param2);
         this.ProcessCallbacks();
      }
      
      private function ProcessCallbacks() : void
      {
         var _loc2_:Callback = null;
         var _loc3_:Shape = null;
         var _loc4_:Shape = null;
         var _loc5_:Function = null;
         var _loc6_:Function = null;
         var _loc7_:Shape = null;
         var _loc8_:Shape = null;
         var _loc9_:Function = null;
         var _loc10_:Function = null;
         var _loc11_:Function = null;
         var _loc12_:Constraint = null;
         var _loc1_:CxFastAllocList_Callback = this.m_world.callbacks;
         while(!_loc1_.empty())
         {
            _loc2_ = _loc1_.front();
            switch(_loc2_.type)
            {
               case Callback.SENSE_BEGIN:
                  if(_loc2_.arbiter_type == Callback.ARBITER_SHAPE && _loc2_.arb != null)
                  {
                     _loc3_ = (_loc2_.arb as Object)._s1 as Shape;
                     _loc4_ = (_loc2_.arb as Object)._s2 as Shape;
                     if(_loc3_ != null)
                     {
                        _loc5_ = this.m_senseCallbacks[_loc3_.id];
                        if(_loc5_ != null)
                        {
                           _loc5_();
                        }
                     }
                     if(_loc4_ != null)
                     {
                        _loc6_ = this.m_senseCallbacks[_loc4_.id];
                        if(_loc6_ != null)
                        {
                           _loc6_();
                        }
                     }
                  }
                  break;
               case Callback.BEGIN:
                  if(_loc2_.arbiter_type == Callback.ARBITER_SHAPE && _loc2_.arb != null)
                  {
                     _loc7_ = (_loc2_.arb as Object)._s1 as Shape;
                     _loc8_ = (_loc2_.arb as Object)._s2 as Shape;
                     if(_loc7_ != null)
                     {
                        _loc9_ = this.m_collisionCallbacks[_loc7_.id];
                        if(_loc9_ != null)
                        {
                           _loc9_(_loc2_.arb);
                        }
                     }
                     if(_loc8_ != null)
                     {
                        _loc10_ = this.m_collisionCallbacks[_loc8_.id];
                        if(_loc10_ != null)
                        {
                           _loc10_(_loc2_.arb);
                        }
                     }
                  }
                  break;
               case Callback.CONSTRAINT_BREAK:
                  _loc11_ = this.m_breakCallbacks[_loc2_.constraint.id];
                  if(_loc11_ != null)
                  {
                     _loc11_(_loc2_.constraint);
                     delete this.m_breakCallbacks[_loc2_.constraint.id];
                  }
                  _loc12_ = this.m_breakDependencies[_loc2_.constraint.id];
                  if(_loc12_ != null)
                  {
                     this.m_world.removeConstraint(_loc12_);
                     delete this.m_breakDependencies[_loc2_.constraint.id];
                  }
            }
            _loc1_.pop();
         }
      }
      
      override public function GetGroundBody() : PhysicalBody
      {
         return this.m_ground;
      }
      
      override public function GetBodiesCount() : int
      {
         return this.m_world.dynamics.size() + this.m_world.statics.size();
      }
   }
}

