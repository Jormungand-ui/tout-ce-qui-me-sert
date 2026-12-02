package cx
{
   import nape.constraint.Constraint;
   
   public class CxFastNode_Constraint
   {
      
      public var next:CxFastNode_Constraint;
      
      public var elt:Constraint;
      
      public function CxFastNode_Constraint()
      {
      }
      
      public function elem() : Constraint
      {
         return elt;
      }
   }
}

