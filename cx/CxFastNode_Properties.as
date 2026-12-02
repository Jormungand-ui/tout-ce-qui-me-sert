package cx
{
   import nape.phys.Properties;
   
   public class CxFastNode_Properties
   {
      
      public var next:CxFastNode_Properties;
      
      public var elt:Properties;
      
      public function CxFastNode_Properties()
      {
      }
      
      public function elem() : Properties
      {
         return elt;
      }
   }
}

