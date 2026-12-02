package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2PolygonDef;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import Box2D.Common.Math.b2Vec2;
   import FGKit.Utils;
   import com.touchmypixel.geom.Polygon;
   import com.touchmypixel.geom.Triangulator;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PolygonShape extends Shape
   {
      
      private var m_b2Shapes:Vector.<b2Shape>;
      
      private var m_localBounds:Rectangle = new Rectangle(Number.NaN);
      
      private var m_points:Array;
      
      public function PolygonShape(param1:Array = null, param2:Boolean = true)
      {
         super();
         if(param1 != null)
         {
            this.SetPoints(param1,param2);
         }
      }
      
      public function SetRectangle(param1:Rectangle) : void
      {
         var _loc2_:Array = [param1.topLeft,new Point(param1.right,param1.top),param1.bottomRight,new Point(param1.left,param1.bottom)];
         this.SetPoints(_loc2_,false);
      }
      
      public function SetPoints(param1:Array, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:Polygon = null;
         var _loc6_:b2PolygonDef = null;
         var _loc7_:int = 0;
         var _loc8_:b2PolygonDef = null;
         var _loc9_:int = 0;
         this.m_points = Utils.CloneArrayDeep(param1);
         this.m_b2Shapes = new Vector.<b2Shape>();
         if(param2)
         {
            _loc3_ = Triangulator.triangulatePolygon(param1);
            if(_loc3_ == null)
            {
               _loc3_ = Triangulator.triangulatePolygon(Utils.ReverseArray(param1));
            }
            _loc4_ = Triangulator.polygonizeTriangles(_loc3_);
            if(_loc4_ != null)
            {
               for each(_loc5_ in _loc4_)
               {
                  _loc6_ = new b2PolygonDef();
                  _loc6_.vertexCount = _loc5_.nVertices;
                  _loc7_ = 0;
                  while(_loc7_ < _loc5_.nVertices)
                  {
                     _loc6_.vertices[_loc7_].x = _loc5_.x[_loc7_];
                     _loc6_.vertices[_loc7_].y = _loc5_.y[_loc7_];
                     _loc7_++;
                  }
                  this.m_b2Shapes.push(new b2PolygonShape(_loc6_));
               }
            }
         }
         if(this.m_b2Shapes.length == 0)
         {
            _loc8_ = new b2PolygonDef();
            _loc8_.vertexCount = param1.length;
            _loc9_ = 0;
            while(_loc9_ < param1.length)
            {
               _loc8_.vertices[_loc9_].x = param1[_loc9_].x;
               _loc8_.vertices[_loc9_].y = param1[_loc9_].y;
               _loc9_++;
            }
            this.m_b2Shapes.push(new b2PolygonShape(_loc8_));
         }
         this.m_localBounds.left = Number.NaN;
      }
      
      public function GetPoints() : Array
      {
         return this.m_points;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         var _loc1_:b2PolygonShape = null;
         var _loc2_:int = 0;
         var _loc3_:b2Vec2 = null;
         if(isNaN(this.m_localBounds.left))
         {
            this.m_localBounds.left = (this.m_b2Shapes[0] as b2PolygonShape).m_vertices[0].x;
            this.m_localBounds.top = (this.m_b2Shapes[0] as b2PolygonShape).m_vertices[0].y;
            this.m_localBounds.width = 0;
            this.m_localBounds.height = 0;
            for each(_loc1_ in this.m_b2Shapes)
            {
               _loc2_ = 1;
               while(_loc2_ < _loc1_.m_vertexCount)
               {
                  _loc3_ = _loc1_.m_vertices[_loc2_];
                  this.m_localBounds.left = Math.min(this.m_localBounds.left,_loc3_.x);
                  this.m_localBounds.top = Math.min(this.m_localBounds.top,_loc3_.y);
                  this.m_localBounds.right = Math.max(this.m_localBounds.right,_loc3_.x);
                  this.m_localBounds.bottom = Math.max(this.m_localBounds.bottom,_loc3_.y);
                  _loc2_++;
               }
            }
         }
         return this.m_localBounds;
      }
      
      override public function GetB2Shapes() : Vector.<b2Shape>
      {
         return this.m_b2Shapes;
      }
      
      override public function Clone() : Shape
      {
         return new PolygonShape(this.m_points,true);
      }
   }
}

