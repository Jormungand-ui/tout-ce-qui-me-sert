package cx
{
   import nape.dynamics.Contact;
   
   public class CxFastNode_Contact
   {
      
      public var next:CxFastNode_Contact;
      
      public var elt:Contact;
      
      public function CxFastNode_Contact()
      {
      }
      
      public function elem() : Contact
      {
         return elt;
      }
   }
}

