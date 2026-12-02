package FGKit.Physics
{
   import FGKit.Utils;
   import flash.geom.Point;
   import nape.geom.Vec2;
   
   public class NapeUtils
   {
      
      public function NapeUtils()
      {
         super();
      }
      
      public static function PointToVecScaled(param1:Point) : Vec2
      {
         return new Vec2(param1.x * Utils.PhysicsScale,param1.y * Utils.PhysicsScale);
      }
      
      public static function VecToPointScaled(param1:Vec2) : Point
      {
         return new Point(param1.px / Utils.PhysicsScale,param1.py / Utils.PhysicsScale);
      }
   }
}

