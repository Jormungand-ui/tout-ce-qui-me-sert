package FGKit.Behaviours
{
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalJoint;
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.NumberProperty;
   
   public class RevoluteJointBehaviour extends JointBehaviour
   {
      
      private var m_baseRotation:Number;
      
      public function RevoluteJointBehaviour()
      {
         super();
         AddProperty(BoolProperty.Create("enableMotor",false));
         AddProperty(NumberProperty.Create("motorSpeed",0));
         AddProperty(NumberProperty.Create("maxMotorTorque",0));
      }
      
      override protected function CreateJoint(param1:PhysicalBody, param2:PhysicalBody) : PhysicalJoint
      {
         return GetEntity().GetWorld().GetPhysicalWorld().CreateRevoluteJoint(param1,param2,GetEntity().GetPosition());
      }
      
      override public function Update(param1:Number) : void
      {
         super.Update(param1);
      }
   }
}

