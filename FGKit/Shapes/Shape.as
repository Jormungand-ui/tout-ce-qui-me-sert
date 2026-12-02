package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2Shape;
   import flash.errors.IllegalOperationError;
   import flash.geom.Rectangle;
   
   public class Shape
   {
      
      public function Shape()
      {
         super();
      }
      
      public function GetLocalBounds() : Rectangle
      {
         throw IllegalOperationError("Abstract function");
      }
      
      public function GetB2Shapes() : Vector.<b2Shape>
      {
         throw IllegalOperationError("Abstract function");
      }
      
      public function Clone() : Shape
      {
         throw IllegalOperationError("Abstract function");
      }
   }
}

