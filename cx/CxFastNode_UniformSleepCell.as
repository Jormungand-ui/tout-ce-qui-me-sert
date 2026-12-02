package cx
{
   import nape.space.UniformSleepCell;
   
   public class CxFastNode_UniformSleepCell
   {
      
      public var next:CxFastNode_UniformSleepCell;
      
      public var elt:UniformSleepCell;
      
      public function CxFastNode_UniformSleepCell()
      {
      }
      
      public function elem() : UniformSleepCell
      {
         return elt;
      }
   }
}

