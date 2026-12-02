package FGKit.Shapes
{
   import flash.geom.Point;
   
   public class ShapeContact
   {
      
      public var position:Point = new Point();
      
      public var worldPosition:Point = null;
      
      public var normal:Point = new Point();
      
      public var depth:Number;
      
      public function ShapeContact()
      {
         super();
      }
   }
}

