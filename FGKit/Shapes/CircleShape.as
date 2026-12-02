package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2CircleDef;
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2Shape;
   import flash.geom.Rectangle;
   
   public class CircleShape extends Shape
   {
      
      private var m_b2Shapes:Vector.<b2Shape> = new Vector.<b2Shape>();
      
      private var m_localBounds:Rectangle = new Rectangle(Number.NaN);
      
      public function CircleShape(param1:Number = 0)
      {
         var _loc2_:b2CircleDef = null;
         super();
         _loc2_ = new b2CircleDef();
         _loc2_.radius = param1;
         this.m_b2Shapes.push(new b2CircleShape(_loc2_));
      }
      
      public function SetRadius(param1:Number) : void
      {
         (this.m_b2Shapes[0] as b2CircleShape).m_radius = param1;
         this.m_localBounds.left = Number.NaN;
      }
      
      public function GetRadius() : Number
      {
         return (this.m_b2Shapes[0] as b2CircleShape).m_radius;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         var _loc1_:b2CircleShape = null;
         if(isNaN(this.m_localBounds.left))
         {
            _loc1_ = this.m_b2Shapes[0] as b2CircleShape;
            this.m_localBounds.left = -_loc1_.m_radius;
            this.m_localBounds.top = -_loc1_.m_radius;
            this.m_localBounds.right = _loc1_.m_radius;
            this.m_localBounds.bottom = _loc1_.m_radius;
         }
         return this.m_localBounds;
      }
      
      override public function GetB2Shapes() : Vector.<b2Shape>
      {
         return this.m_b2Shapes;
      }
      
      override public function Clone() : Shape
      {
         return new CircleShape(this.GetRadius());
      }
   }
}

