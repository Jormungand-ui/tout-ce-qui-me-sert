package cx
{
   import nape.dynamics.Arbiter_true_true_true_false_Shape_Particle;
   
   public class CxFastNode_Arbiter_true_true_true_false_Shape_Particle
   {
      
      public var next:CxFastNode_Arbiter_true_true_true_false_Shape_Particle;
      
      public var elt:Arbiter_true_true_true_false_Shape_Particle;
      
      public function CxFastNode_Arbiter_true_true_true_false_Shape_Particle()
      {
      }
      
      public function elem() : Arbiter_true_true_true_false_Shape_Particle
      {
         return elt;
      }
   }
}

