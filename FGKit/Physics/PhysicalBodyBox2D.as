package FGKit.Physics
{
   import Box2D.Collision.Shapes.b2CircleDef;
   import Box2D.Collision.Shapes.b2PolygonDef;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.b2Body;
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PhysicalBodyBox2D extends PhysicalBody
   {
      
      private static var s_polygonDef:b2PolygonDef = new b2PolygonDef();
      
      private static var s_circleDef:b2CircleDef = new b2CircleDef();
      
      private var m_body:b2Body;
      
      public function PhysicalBodyBox2D(param1:b2Body)
      {
         super();
         this.m_body = param1;
      }
      
      override public function GetPosition() : Point
      {
         return Box2DUtils.VecToPointScaled(this.m_body.GetPosition());
      }
      
      override public function GetRotation() : Number
      {
         return this.m_body.GetAngle();
      }
      
      override public function GetSpin() : Number
      {
         return this.m_body.GetAngularVelocity();
      }
      
      override public function GetVelocity() : Point
      {
         return Box2DUtils.VecToPointScaled(this.m_body.GetLinearVelocity());
      }
      
      override public function Dispose() : void
      {
         this.m_body.GetWorld().DestroyBody(this.m_body);
         this.m_body = null;
      }
      
      override public function CreatePolygonShape(param1:Array, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         s_polygonDef.density = param2;
         s_polygonDef.friction = param3;
         s_polygonDef.restitution = param4;
         s_polygonDef.vertexCount = param1.length;
         var _loc5_:int = 0;
         while(_loc5_ < param1.length)
         {
            s_polygonDef.vertices[_loc5_] = Box2DUtils.PointToVecScaled(param1[_loc5_]);
            _loc5_++;
         }
         return new PhysicalShapeBox2D(this.m_body.CreateShape(s_polygonDef));
      }
      
      override public function CreateCircleShape(param1:Number, param2:Number, param3:Number, param4:Number) : PhysicalShape
      {
         s_circleDef.density = param2;
         s_circleDef.friction = param3;
         s_circleDef.restitution = param4;
         s_circleDef.radius = param1 * Utils.PhysicsScale;
         return new PhysicalShapeBox2D(this.m_body.CreateShape(s_circleDef));
      }
      
      override public function CreateRectangleShape(param1:Rectangle, param2:Number, param3:Number, param4:Number, param5:Number) : PhysicalShape
      {
         s_polygonDef.density = param3;
         s_polygonDef.friction = param4;
         s_polygonDef.restitution = param5;
         var _loc6_:Number = param1.width * 0.5 * Utils.PhysicsScale;
         var _loc7_:Number = param1.height * 0.5 * Utils.PhysicsScale;
         s_polygonDef.SetAsOrientedBox(_loc6_,_loc7_,new b2Vec2(param1.x * Utils.PhysicsScale + _loc6_,param1.y * Utils.PhysicsScale + _loc7_),param2);
         return new PhysicalShapeBox2D(this.m_body.CreateShape(s_polygonDef));
      }
      
      public function GetRawBody() : b2Body
      {
         return this.m_body;
      }
      
      override public function Initialize() : void
      {
         this.m_body.SetMassFromShapes();
      }
      
      override public function ApplyForce(param1:Point, param2:Point) : void
      {
         this.m_body.ApplyForce(new b2Vec2(param1.x,param1.y),Box2DUtils.PointToVecScaled(param2));
      }
      
      override public function ApplyImpulse(param1:Point, param2:Point) : void
      {
         this.m_body.ApplyImpulse(new b2Vec2(param1.x,param1.y),Box2DUtils.PointToVecScaled(param2));
      }
      
      override public function ApplyTorque(param1:Number) : void
      {
         this.m_body.ApplyTorque(param1);
      }
      
      override public function IsDynamic() : Boolean
      {
         return this.m_body.IsDynamic();
      }
   }
}

