package cx
{
   import nape.dynamics.Arbiter;
   
   public class CxFastNode_Arbiter
   {
      
      public var next:CxFastNode_Arbiter;
      
      public var elt:Arbiter;
      
      public function CxFastNode_Arbiter()
      {
      }
      
      public function elem() : Arbiter
      {
         return elt;
      }
   }
}

