package FGKit.Physics
{
   import nape.constraint.PivotJoint;
   import nape.constraint.RotaryLimitJoint;
   
   public class PhysicalRevoluteJointNape extends PhysicalRevoluteJoint
   {
      
      private var m_joint:PivotJoint;
      
      private var m_limitJoint:RotaryLimitJoint;
      
      public function PhysicalRevoluteJointNape(param1:PivotJoint, param2:RotaryLimitJoint)
      {
         super();
         this.m_joint = param1;
         this.m_limitJoint = param2;
      }
      
      override public function SetMotorEnabled(param1:Boolean) : void
      {
      }
      
      override public function SetMotorSpeed(param1:Number) : void
      {
      }
      
      override public function SetMotorTorque(param1:Number) : void
      {
      }
      
      override public function SetBreakForce(param1:Number) : void
      {
         if(param1 > 0)
         {
            this.m_joint.breakable = true;
            this.m_joint.maxForce = param1;
         }
         else
         {
            this.m_joint.breakable = false;
            this.m_joint.maxForce = Number.MAX_VALUE;
         }
      }
      
      override public function Dispose() : void
      {
      }
      
      override public function GetUniqueId() : int
      {
         return this.m_joint.id;
      }
   }
}

