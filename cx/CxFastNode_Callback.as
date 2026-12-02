package cx
{
   import nape.callbacks.Callback;
   
   public class CxFastNode_Callback
   {
      
      public var next:CxFastNode_Callback;
      
      public var elt:Callback;
      
      public function CxFastNode_Callback()
      {
      }
      
      public function elem() : Callback
      {
         return elt;
      }
   }
}

