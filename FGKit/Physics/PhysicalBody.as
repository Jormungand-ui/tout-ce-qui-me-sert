package FGKit.Physics
{
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PhysicalBody
   {
      
      private static var s_tempPoint:Point = new Point();
      
      public function PhysicalBody()
      {
         super();
      }
      
      public function GetPosition() : Point
      {
         throw new IllegalOperationError();
      }
      
      public function SetPosition(param1:Point) : void
      {
      }
      
      public function SetRotation(param1:Number) : void
      {
      }
      
      public function GetRotation() : Number
      {
         throw new IllegalOperationError();
      }
      
      public function GetSpin() : Number
      {
         throw new IllegalOperationError();
      }
      
      public function GetVelocity() : Point
      {
         throw new IllegalOperationError();
      }
      
      public function SetVelocity(param1:Point) : void
      {
      }
      
      public function SetSpin(param1:Number) : void
      {
      }
      
      public function Dispose() : void
      {
         throw new IllegalOperationError();
      }
      
      public function CreatePolygonShape(param1:Array, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         throw new IllegalOperationError();
      }
      
      public function CreateCircleShape(param1:Number, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         throw new IllegalOperationError();
      }
      
      public function CreateRectangleShape(param1:Rectangle, param2:Number, param3:Number, param4:Number, param5:Number) : PhysicalShape
      {
         throw new IllegalOperationError();
      }
      
      public function CreateShapeFromB2Shape(param1:b2Shape, param2:Matrix, param3:Number, param4:Number, param5:Number) : PhysicalShape
      {
         var _loc6_:b2PolygonShape = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:Point = null;
         var _loc10_:b2CircleShape = null;
         if(param1 is b2PolygonShape)
         {
            _loc6_ = param1 as b2PolygonShape;
            _loc7_ = [];
            _loc8_ = 0;
            while(_loc8_ < _loc6_.m_vertexCount)
            {
               s_tempPoint.x = _loc6_.m_vertices[_loc8_].x;
               s_tempPoint.y = _loc6_.m_vertices[_loc8_].y;
               _loc9_ = new Point(_loc6_.m_vertices[_loc8_].x,_loc6_.m_vertices[_loc8_].y);
               if(param2 != null)
               {
                  _loc9_ = param2.transformPoint(_loc9_);
               }
               _loc7_.push(_loc9_);
               _loc8_++;
            }
            return this.CreatePolygonShape(_loc7_,param3,param4,param5);
         }
         if(param1 is b2CircleShape)
         {
            _loc10_ = param1 as b2CircleShape;
            return this.CreateCircleShape(_loc10_.m_radius,param3,param4,param5);
         }
         throw new IllegalOperationError();
      }
      
      public function GetTransform() : Matrix
      {
         var _loc1_:Matrix = new Matrix();
         Utils.BuildTransformMatrix(this.GetPosition(),this.GetRotation(),new Point(1,1),_loc1_);
         return _loc1_;
      }
      
      public function ApplyForce(param1:Point, param2:Point) : void
      {
      }
      
      public function ApplyImpulse(param1:Point, param2:Point) : void
      {
      }
      
      public function ApplyTorque(param1:Number) : void
      {
      }
      
      public function IsDynamic() : Boolean
      {
         throw new IllegalOperationError();
      }
      
      public function SetLinearDamping(param1:Number) : void
      {
      }
      
      public function SetAngularDamping(param1:Number) : void
      {
      }
      
      public function GetMass() : Number
      {
         throw new IllegalOperationError();
      }
      
      public function Initialize() : void
      {
      }
      
      public function SetCollisionGroup(param1:int, param2:int) : void
      {
      }
      
      public function SetCollisionCategory(param1:int, param2:int) : void
      {
      }
      
      public function IsInWorld() : Boolean
      {
         throw new IllegalOperationError();
      }
   }
}

