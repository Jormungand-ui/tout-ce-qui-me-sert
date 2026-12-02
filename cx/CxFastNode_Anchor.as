package cx
{
   import nape.constraint.Anchor;
   
   public class CxFastNode_Anchor
   {
      
      public var next:CxFastNode_Anchor;
      
      public var elt:Anchor;
      
      public function CxFastNode_Anchor()
      {
      }
      
      public function elem() : Anchor
      {
         return elt;
      }
   }
}

