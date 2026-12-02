package cx
{
   import nape.phys.Particle;
   
   public class CxFastNode_Particle
   {
      
      public var next:CxFastNode_Particle;
      
      public var elt:Particle;
      
      public function CxFastNode_Particle()
      {
      }
      
      public function elem() : Particle
      {
         return elt;
      }
   }
}

