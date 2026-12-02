package FGKit.World
{
   import flash.geom.Point;
   
   public class Parallax
   {
      
      public var Scale:Point;
      
      public var MaxLayer:int;
      
      public function Parallax(param1:Point, param2:int)
      {
         super();
         this.Scale = param1;
         this.MaxLayer = param2;
      }
   }
}

