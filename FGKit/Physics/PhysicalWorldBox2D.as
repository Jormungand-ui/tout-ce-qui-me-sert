package FGKit.Physics
{
   import Box2D.Collision.b2AABB;
   import Box2D.Dynamics.Joints.b2RevoluteJoint;
   import Box2D.Dynamics.Joints.b2RevoluteJointDef;
   import Box2D.Dynamics.b2BodyDef;
   import Box2D.Dynamics.b2World;
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PhysicalWorldBox2D extends PhysicalWorld
   {
      
      private static var s_bodyDef:b2BodyDef = new b2BodyDef();
      
      private var m_world:b2World;
      
      private var m_groundBody:PhysicalBody;
      
      public function PhysicalWorldBox2D(param1:Rectangle, param2:Point)
      {
         var _loc3_:b2AABB = null;
         super();
         _loc3_ = new b2AABB();
         _loc3_.lowerBound = Box2DUtils.PointToVecScaled(param1.topLeft);
         _loc3_.upperBound = Box2DUtils.PointToVecScaled(param1.bottomRight);
         this.m_world = new b2World(_loc3_,Box2DUtils.PointToVecScaled(param2),true);
         this.m_groundBody = new PhysicalBodyBox2D(this.m_world.GetGroundBody());
      }
      
      public function GetRawWorld() : b2World
      {
         return this.m_world;
      }
      
      override public function CreateBody(param1:Point, param2:Number, param3:Number, param4:Number) : PhysicalBody
      {
         s_bodyDef.position.x = param1.x * Utils.PhysicsScale;
         s_bodyDef.position.y = param1.y * Utils.PhysicsScale;
         s_bodyDef.angle = param2;
         s_bodyDef.linearDamping = param3;
         s_bodyDef.angularDamping = param4;
         return new PhysicalBodyBox2D(this.m_world.CreateBody(s_bodyDef));
      }
      
      override public function Update(param1:Number, param2:Number) : void
      {
         this.m_world.Step(param1,param2);
      }
      
      override public function GetGroundBody() : PhysicalBody
      {
         return this.m_groundBody;
      }
      
      override public function CreateRevoluteJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Number = NaN, param5:Number = NaN) : PhysicalRevoluteJoint
      {
         var _loc6_:b2RevoluteJointDef = new b2RevoluteJointDef();
         _loc6_.Initialize((param1 as PhysicalBodyBox2D).GetRawBody(),(param2 as PhysicalBodyBox2D).GetRawBody(),Box2DUtils.PointToVecScaled(param3));
         if(!isNaN(param4) && !isNaN(param5))
         {
            _loc6_.enableLimit = true;
            _loc6_.lowerAngle = param4;
            _loc6_.upperAngle = param5;
         }
         return new PhysicalRevoluteJointBox2D(this.m_world.CreateJoint(_loc6_) as b2RevoluteJoint);
      }
   }
}

