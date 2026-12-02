package cx
{
   import nape.shape.Shape;
   
   public class CxFastNode_Shape
   {
      
      public var next:CxFastNode_Shape;
      
      public var elt:Shape;
      
      public function CxFastNode_Shape()
      {
      }
      
      public function elem() : Shape
      {
         return elt;
      }
   }
}

