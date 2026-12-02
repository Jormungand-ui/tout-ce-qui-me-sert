package FGKit.Physics
{
   import nape.shape.Shape;
   
   public class PhysicalShapeNape extends PhysicalShape
   {
      
      private var m_shape:Shape;
      
      public function PhysicalShapeNape(param1:Shape)
      {
         super();
         this.m_shape = param1;
      }
      
      override public function Dispose() : void
      {
         this.m_shape.body.removeShape(this.m_shape);
         this.m_shape = null;
      }
      
      override public function SetCollisionGroup(param1:int, param2:int) : void
      {
         this.m_shape.group = param1;
         this.m_shape.sensor = param2;
      }
      
      override public function SetCollisionCategory(param1:int, param2:int) : void
      {
         this.m_shape.category = param1;
         this.m_shape.collideWith = param2;
      }
      
      public function GetRawShape() : Shape
      {
         return this.m_shape;
      }
   }
}

