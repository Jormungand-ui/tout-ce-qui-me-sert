package FGKit.Physics
{
   import Box2D.Dynamics.Joints.b2RevoluteJoint;
   
   public class PhysicalRevoluteJointBox2D extends PhysicalRevoluteJoint
   {
      
      private var m_joint:b2RevoluteJoint;
      
      public function PhysicalRevoluteJointBox2D(param1:b2RevoluteJoint)
      {
         super();
         this.m_joint = param1;
      }
      
      override public function SetMotorEnabled(param1:Boolean) : void
      {
         this.m_joint.EnableMotor(param1);
      }
      
      override public function SetMotorSpeed(param1:Number) : void
      {
         this.m_joint.SetMotorSpeed(param1);
      }
      
      override public function SetMotorTorque(param1:Number) : void
      {
         this.m_joint.SetMaxMotorTorque(param1);
      }
      
      public function SetLimitsEnabled(param1:Boolean) : void
      {
         this.m_joint.EnableLimit(param1);
      }
      
      public function SetLimits(param1:Number, param2:Number) : void
      {
         this.m_joint.SetLimits(param1,param2);
      }
      
      override public function Dispose() : void
      {
         this.m_joint.GetBody1().GetWorld().DestroyJoint(this.m_joint);
      }
   }
}

