package cx
{
   import nape.phys.PhysObj;
   
   public class CxFastNode_PhysObj
   {
      
      public var next:CxFastNode_PhysObj;
      
      public var elt:PhysObj;
      
      public function CxFastNode_PhysObj()
      {
      }
      
      public function elem() : PhysObj
      {
         return elt;
      }
   }
}

