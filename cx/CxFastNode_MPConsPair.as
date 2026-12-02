package cx
{
   import nape.constraint.MPConsPair;
   
   public class CxFastNode_MPConsPair
   {
      
      public var next:CxFastNode_MPConsPair;
      
      public var elt:MPConsPair;
      
      public function CxFastNode_MPConsPair()
      {
      }
      
      public function elem() : MPConsPair
      {
         return elt;
      }
   }
}

