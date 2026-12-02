package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Common.Math.b2Vec2;
   import FGKit.Camera.Camera;
   import FGKit.Graphics.Helper;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ShapeRenderer
   {
      
      private static var m_sPoint:Point = new Point();
      
      public function ShapeRenderer()
      {
         super();
      }
      
      public static function RenderShape(param1:BitmapData, param2:Camera, param3:Shape, param4:Matrix, param5:Point, param6:int) : void
      {
         var _loc7_:b2Shape = null;
         var _loc8_:b2PolygonShape = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:b2Vec2 = null;
         var _loc12_:Point = null;
         var _loc13_:Rectangle = null;
         var _loc14_:Matrix = null;
         for each(_loc7_ in param3.GetB2Shapes())
         {
            if(_loc7_ is b2PolygonShape)
            {
               _loc8_ = _loc7_ as b2PolygonShape;
               _loc9_ = new Array();
               _loc10_ = 0;
               for each(_loc11_ in _loc8_.GetVertices())
               {
                  m_sPoint.x = _loc11_.x;
                  m_sPoint.y = _loc11_.y;
                  _loc12_ = param4.transformPoint(m_sPoint);
                  param2.PointWorldToScreen(_loc12_,_loc12_,param5);
                  _loc9_.push(_loc12_);
               }
               Helper.RenderPolygon(param1,_loc9_,param6,param6,1);
            }
            else
            {
               _loc13_ = param3.GetLocalBounds();
               _loc14_ = param4.clone();
               _loc14_.concat(param2.GetViewMatrix(param5));
               Helper.RenderEllipse(param1,new Point(0,0),new Point(_loc13_.width / 2,_loc13_.width / 2),param6,null,param6,1,_loc14_);
            }
         }
      }
   }
}

