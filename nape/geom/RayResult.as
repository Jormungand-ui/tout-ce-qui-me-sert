package nape.geom
{
   import nape.phys.PhysObj;
   import nape.shape.Shape;
   
   public class RayResult
   {
      
      public var t:Number;
      
      public var shape:Shape;
      
      public var py:Number;
      
      public var px:Number;
      
      public var obj:PhysObj;
      
      public var ny:Number;
      
      public var nx:Number;
      
      public function RayResult()
      {
      }
   }
}

