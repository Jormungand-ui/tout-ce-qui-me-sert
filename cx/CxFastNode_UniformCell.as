package cx
{
   import nape.space.UniformCell;
   
   public class CxFastNode_UniformCell
   {
      
      public var next:CxFastNode_UniformCell;
      
      public var elt:UniformCell;
      
      public function CxFastNode_UniformCell()
      {
      }
      
      public function elem() : UniformCell
      {
         return elt;
      }
   }
}

