package FGKit.Physics
{
   import Box2D.Collision.Shapes.b2Shape;
   
   public class PhysicalShapeBox2D extends PhysicalShape
   {
      
      private var m_shape:b2Shape;
      
      public function PhysicalShapeBox2D(param1:b2Shape)
      {
         super();
         this.m_shape = param1;
      }
      
      override public function Dispose() : void
      {
         this.m_shape.GetBody().DestroyShape(this.m_shape);
      }
   }
}

