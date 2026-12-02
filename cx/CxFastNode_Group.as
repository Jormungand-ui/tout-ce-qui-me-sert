package cx
{
   import nape.phys.Group;
   
   public class CxFastNode_Group
   {
      
      public var next:CxFastNode_Group;
      
      public var elt:Group;
      
      public function CxFastNode_Group()
      {
      }
      
      public function elem() : Group
      {
         return elt;
      }
   }
}

