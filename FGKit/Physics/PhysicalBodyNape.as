package FGKit.Physics
{
   import FGKit.Utils;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import nape.Const;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   import nape.space.Space;
   
   public class PhysicalBodyNape extends PhysicalBody
   {
      
      private static var s_tempMatrix:Matrix = new Matrix();
      
      private static var s_tempPoint:Point = new Point();
      
      private var m_body:Body;
      
      private var m_world:Space;
      
      private var m_shift:Point = new Point(0,0);
      
      private var m_dynamic:Boolean = false;
      
      public function PhysicalBodyNape(param1:Body, param2:Space)
      {
         super();
         this.m_body = param1;
         this.m_world = param2;
      }
      
      override public function GetPosition() : Point
      {
         this.Shift(s_tempPoint);
         s_tempPoint.x = this.m_body.px - s_tempPoint.x;
         s_tempPoint.y = this.m_body.py - s_tempPoint.y;
         return new Point(s_tempPoint.x / Utils.PhysicsScale,s_tempPoint.y / Utils.PhysicsScale);
      }
      
      override public function SetPosition(param1:Point) : void
      {
         this.Shift(s_tempPoint);
         s_tempPoint.x += param1.x * Utils.PhysicsScale;
         s_tempPoint.y += param1.y * Utils.PhysicsScale;
         this.m_body.setPos(s_tempPoint.x,s_tempPoint.y);
         this.m_body.update();
         this.m_body.space.sync(this.m_body);
      }
      
      override public function SetRotation(param1:Number) : void
      {
         this.m_body.a = param1;
         this.m_body.update();
         this.m_body.space.sync(this.m_body);
      }
      
      override public function GetRotation() : Number
      {
         return this.m_body.a;
      }
      
      override public function GetSpin() : Number
      {
         return this.m_body.w;
      }
      
      override public function GetVelocity() : Point
      {
         return new Point(this.m_body.vx / Utils.PhysicsScale,this.m_body.vy / Utils.PhysicsScale);
      }
      
      override public function SetVelocity(param1:Point) : void
      {
         this.m_body.setVel(param1.x * Utils.PhysicsScale,param1.y * Utils.PhysicsScale);
         this.m_body.space.wakeObject(this.m_body);
      }
      
      override public function SetSpin(param1:Number) : void
      {
         this.m_body.w = param1;
         this.m_body.space.wakeObject(this.m_body);
      }
      
      override public function Dispose() : void
      {
         if(this.m_body != null)
         {
            if(this.m_body.space != null)
            {
               this.m_body.space.removeObject(this.m_body);
            }
            this.m_body = null;
         }
      }
      
      private function ProcessDensity(param1:Number) : Number
      {
         if(param1 > 0)
         {
            this.m_dynamic = true;
            return param1;
         }
         return 1;
      }
      
      override public function CreatePolygonShape(param1:Array, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_.push(NapeUtils.PointToVecScaled(param1[_loc6_]));
            _loc6_++;
         }
         var _loc7_:Shape = new Polygon(_loc5_,null,new Material(param4,param3,param3,this.ProcessDensity(param2)));
         this.m_body.addShape(_loc7_);
         return new PhysicalShapeNape(_loc7_);
      }
      
      override public function CreateCircleShape(param1:Number, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         var _loc5_:Shape = new Circle(param1 * Utils.PhysicsScale,null,new Material(param4,param3,param3,this.ProcessDensity(param2)));
         this.m_body.addShape(_loc5_);
         return new PhysicalShapeNape(_loc5_);
      }
      
      override public function CreateRectangleShape(param1:Rectangle, param2:Number, param3:Number, param4:Number, param5:Number) : PhysicalShape
      {
         var _loc6_:Matrix = new Matrix();
         _loc6_.rotate(param2);
         var _loc7_:Array = [NapeUtils.PointToVecScaled(_loc6_.transformPoint(param1.topLeft)),NapeUtils.PointToVecScaled(_loc6_.transformPoint(new Point(param1.right,param1.y))),NapeUtils.PointToVecScaled(_loc6_.transformPoint(param1.bottomRight)),NapeUtils.PointToVecScaled(_loc6_.transformPoint(new Point(param1.left,param1.bottom)))];
         var _loc8_:Shape = new Polygon(_loc7_,null,new Material(param5,param4,param4,this.ProcessDensity(param3)));
         this.m_body.addShape(_loc8_);
         return new PhysicalShapeNape(_loc8_);
      }
      
      public function Shift(param1:Point) : void
      {
         var _loc2_:Number = Math.sin(this.m_body.a);
         var _loc3_:Number = Math.cos(this.m_body.a);
         param1.x = this.m_shift.x * _loc3_ - this.m_shift.y * _loc2_;
         param1.y = this.m_shift.x * _loc2_ + this.m_shift.y * _loc3_;
      }
      
      override public function Initialize() : void
      {
         var _loc1_:Vec2 = null;
         if(this.m_dynamic)
         {
            _loc1_ = this.m_body.COM();
            this.m_shift.x = _loc1_.px;
            this.m_shift.y = _loc1_.py;
            this.m_body.shift(new Vec2(-_loc1_.px,-_loc1_.py));
            this.Shift(s_tempPoint);
            this.m_body.setPos(this.m_body.px + s_tempPoint.x,this.m_body.py + s_tempPoint.y);
         }
         this.m_body.calcProperties();
         this.m_body.update();
         if(!this.m_dynamic)
         {
            this.m_body.stopAll();
         }
         this.m_world.addObject(this.m_body);
      }
      
      override public function ApplyForce(param1:Point, param2:Point) : void
      {
         this.m_body.applyGlobalForce(param1.x,param1.y,param2.x * Utils.PhysicsScale,param2.y * Utils.PhysicsScale);
         if(this.m_body.space != null)
         {
            this.m_body.space.wakeObject(this.m_body);
         }
      }
      
      override public function ApplyImpulse(param1:Point, param2:Point) : void
      {
         this.m_body.setVel(param1.x * Utils.PhysicsScale,param1.y * Utils.PhysicsScale);
         if(this.m_body.space != null)
         {
            this.m_body.space.wakeObject(this.m_body);
         }
      }
      
      override public function ApplyTorque(param1:Number) : void
      {
         this.m_body.t += param1;
         if(this.m_body.space != null)
         {
            this.m_body.space.wakeObject(this.m_body);
         }
      }
      
      override public function IsDynamic() : Boolean
      {
         return this.m_body.mass != Const.FMAX;
      }
      
      override public function SetLinearDamping(param1:Number) : void
      {
         this.m_body.properties.linDamp = 1 - param1;
      }
      
      override public function SetAngularDamping(param1:Number) : void
      {
         this.m_body.properties.angDamp = 1 - param1;
      }
      
      public function GetRawBody() : Body
      {
         return this.m_body;
      }
      
      override public function GetMass() : Number
      {
         return this.m_body.mass;
      }
      
      override public function SetCollisionGroup(param1:int, param2:int) : void
      {
         var _loc3_:Shape = this.m_body.shapes;
         while(_loc3_ != null)
         {
            _loc3_.group = param1;
            _loc3_.sensor = param2;
            _loc3_ = _loc3_.next;
         }
      }
      
      override public function SetCollisionCategory(param1:int, param2:int) : void
      {
         var _loc3_:Shape = this.m_body.shapes;
         while(_loc3_ != null)
         {
            _loc3_.category = param1;
            _loc3_.collideWith = param2;
            _loc3_ = _loc3_.next;
         }
      }
      
      override public function IsInWorld() : Boolean
      {
         return this.m_body != null && this.m_body.space != null;
      }
   }
}

