package cx
{
   import nape.phys.Body;
   
   public class CxFastNode_Body
   {
      
      public var next:CxFastNode_Body;
      
      public var elt:Body;
      
      public function CxFastNode_Body()
      {
      }
      
      public function elem() : Body
      {
         return elt;
      }
   }
}

