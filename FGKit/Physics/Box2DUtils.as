package FGKit.Physics
{
   import Box2D.Common.Math.b2Vec2;
   import FGKit.Utils;
   import flash.geom.Point;
   
   public class Box2DUtils
   {
      
      public function Box2DUtils()
      {
         super();
      }
      
      public static function PointToVecScaled(param1:Point) : b2Vec2
      {
         return new b2Vec2(param1.x * Utils.PhysicsScale,param1.y * Utils.PhysicsScale);
      }
      
      public static function VecToPointScaled(param1:b2Vec2) : Point
      {
         return new Point(param1.x / Utils.PhysicsScale,param1.y / Utils.PhysicsScale);
      }
   }
}

