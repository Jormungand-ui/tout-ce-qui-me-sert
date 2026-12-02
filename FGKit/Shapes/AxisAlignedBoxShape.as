package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2PolygonDef;
   import Box2D.Collision.Shapes.b2PolygonShape;
   import Box2D.Collision.Shapes.b2Shape;
   import flash.geom.Rectangle;
   
   public class AxisAlignedBoxShape extends Shape
   {
      
      private var m_b2Shapes:Vector.<b2Shape> = new Vector.<b2Shape>();
      
      private var m_rectangle:Rectangle;
      
      public function AxisAlignedBoxShape(param1:Rectangle = null)
      {
         super();
         if(param1 != null)
         {
            this.SetRectangle(param1);
         }
      }
      
      public function SetRectangle(param1:Rectangle) : void
      {
         this.m_rectangle = param1.clone();
         var _loc2_:b2PolygonDef = new b2PolygonDef();
         _loc2_.vertexCount = 4;
         _loc2_.vertices[0].x = param1.left;
         _loc2_.vertices[0].y = param1.top;
         _loc2_.vertices[1].x = param1.right;
         _loc2_.vertices[1].y = param1.top;
         _loc2_.vertices[2].x = param1.right;
         _loc2_.vertices[2].y = param1.bottom;
         _loc2_.vertices[3].x = param1.left;
         _loc2_.vertices[3].y = param1.bottom;
         this.m_b2Shapes = new Vector.<b2Shape>();
         this.m_b2Shapes.push(new b2PolygonShape(_loc2_));
      }
      
      public function GetRectangle() : Rectangle
      {
         return this.m_rectangle;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return this.m_rectangle;
      }
      
      override public function GetB2Shapes() : Vector.<b2Shape>
      {
         return this.m_b2Shapes;
      }
      
      override public function Clone() : Shape
      {
         return new AxisAlignedBoxShape(this.m_rectangle);
      }
   }
}

