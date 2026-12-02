package cx
{
   import nape.dynamics.ObjArb;
   
   public class CxFastNode_ObjArb
   {
      
      public var next:CxFastNode_ObjArb;
      
      public var elt:ObjArb;
      
      public function CxFastNode_ObjArb()
      {
      }
      
      public function elem() : ObjArb
      {
         return elt;
      }
   }
}

