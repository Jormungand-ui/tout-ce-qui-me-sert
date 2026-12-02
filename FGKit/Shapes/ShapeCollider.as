package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Collision.b2Collision;
   import Box2D.Collision.b2Manifold;
   import Box2D.Collision.b2ManifoldPoint;
   import Box2D.Collision.b2Segment;
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Common.Math.b2XForm;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class ShapeCollider
   {
      
      private static var m_manifold:b2Manifold = new b2Manifold();
      
      private static var transform1:b2XForm = new b2XForm();
      
      private static var transform2:b2XForm = new b2XForm();
      
      private static var s_tempVec:b2Vec2 = new b2Vec2();
      
      private static var s_testSegment:b2Segment = new b2Segment();
      
      public function ShapeCollider()
      {
         super();
      }
      
      public static function TestPoint(param1:Shape, param2:Matrix, param3:Point) : Boolean
      {
         var _loc4_:b2Shape = null;
         for each(_loc4_ in param1.GetB2Shapes())
         {
            if(!(_loc4_ is b2PolygonShape))
            {
               throw new IllegalOperationError("Non polygon shapes not supported");
            }
            Utils.MatrixTob2Matrix(param2,transform1);
            s_tempVec.x = param3.x;
            s_tempVec.y = param3.y;
            if((_loc4_ as b2PolygonShape).TestPoint(transform1,s_tempVec))
            {
               return true;
            }
         }
         return false;
      }
      
      public static function CastRay(param1:Shape, param2:Matrix, param3:Point, param4:Point, param5:Point) : Number
      {
         var _loc6_:Number = NaN;
         var _loc7_:b2Shape = null;
         var _loc8_:Array = null;
         _loc6_ = Number.MAX_VALUE;
         for each(_loc7_ in param1.GetB2Shapes())
         {
            if(!(_loc7_ is b2PolygonShape))
            {
               throw new IllegalOperationError("Non polygon shapes not supported");
            }
            Utils.MatrixTob2Matrix(param2,transform1);
            _loc8_ = [];
            s_testSegment.p1.x = param3.x;
            s_testSegment.p2.x = param4.x;
            s_testSegment.p1.y = param3.y;
            s_testSegment.p2.y = param4.y;
            if((_loc7_ as b2PolygonShape).TestSegment(transform1,_loc8_,s_tempVec,s_testSegment,Math.min(_loc6_,1)))
            {
               _loc6_ = Number(_loc8_[0]);
               if(param5 != null)
               {
                  param5.x = s_tempVec.x;
                  param5.y = s_tempVec.y;
               }
            }
         }
         return _loc6_;
      }
      
      public static function Collide(param1:Shape, param2:Matrix, param3:Shape, param4:Matrix, param5:Vector.<ShapeContact>) : int
      {
         var _loc6_:b2Shape = null;
         var _loc7_:b2Shape = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:ShapeContact = null;
         var _loc11_:b2ManifoldPoint = null;
         for each(_loc6_ in param1.GetB2Shapes())
         {
            for each(_loc7_ in param3.GetB2Shapes())
            {
               Utils.MatrixTob2Matrix(param2,transform1);
               Utils.MatrixTob2Matrix(param4,transform2);
               if(_loc6_ is b2PolygonShape && _loc7_ is b2PolygonShape)
               {
                  b2Collision.b2CollidePolygons(m_manifold,_loc6_ as b2PolygonShape,transform1,_loc7_ as b2PolygonShape,transform2);
               }
               else if(_loc6_ is b2PolygonShape && Boolean(_loc7_ as b2CircleShape))
               {
                  b2Collision.b2CollidePolygonAndCircle(m_manifold,_loc6_ as b2PolygonShape,transform1,_loc7_ as b2CircleShape,transform2);
               }
               else if(_loc6_ is b2CircleShape && Boolean(_loc7_ as b2PolygonShape))
               {
                  b2Collision.b2CollidePolygonAndCircle(m_manifold,_loc7_ as b2PolygonShape,transform2,_loc6_ as b2CircleShape,transform1);
               }
               else
               {
                  b2Collision.b2CollideCircles(m_manifold,_loc6_ as b2CircleShape,transform1,_loc7_ as b2CircleShape,transform2);
               }
               _loc8_ = m_manifold.pointCount;
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  _loc10_ = new ShapeContact();
                  _loc11_ = m_manifold.points[_loc9_];
                  _loc10_.position.x = _loc11_.localPoint1.x;
                  _loc10_.position.y = _loc11_.localPoint1.y;
                  _loc10_.normal.x = m_manifold.normal.x;
                  m_manifold.normal.y;
                  _loc10_.normal.y = m_manifold.normal.y;
                  _loc10_.depth = -_loc11_.separation;
                  param5.push(_loc10_);
                  _loc9_++;
               }
            }
         }
         return param5.length;
      }
   }
}

