package FGKit.Physics
{
   import nape.constraint.GrooveJoint;
   
   public class PhysicalGrooveJointNape extends PhysicalGrooveJoint
   {
      
      private var m_joint:GrooveJoint;
      
      public function PhysicalGrooveJointNape(param1:GrooveJoint)
      {
         super();
         this.m_joint = param1;
      }
      
      public function GetRawJoint() : GrooveJoint
      {
         return this.m_joint;
      }
   }
}

