package FGKit.Behaviours
{
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalJoint;
   import FGKit.Properties.StringProperty;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   
   public class JointBehaviour extends Behaviour
   {
      
      protected var m_joint:PhysicalJoint;
      
      public function JointBehaviour()
      {
         super();
         AddProperty(StringProperty.Create("body1",""));
         AddProperty(StringProperty.Create("body2",""));
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         super.OnPropertyChanged(param1);
         this.m_joint = null;
      }
      
      override public function OnRemovedFromEntity(param1:Entity) : void
      {
         super.OnRemovedFromEntity(param1);
         if(this.m_joint != null)
         {
            this.m_joint.Dispose();
            this.m_joint = null;
         }
      }
      
      override public function OnRemovedFromWorld(param1:World) : void
      {
         super.OnRemovedFromWorld(param1);
         if(this.m_joint != null)
         {
            this.m_joint.Dispose();
            this.m_joint = null;
         }
      }
      
      private function FindBody(param1:String) : PhysicalBody
      {
         var _loc3_:PhysicalBodyBehaviour = null;
         if(param1 == "")
         {
            return GetEntity().GetWorld().GetPhysicalWorld().GetGroundBody();
         }
         var _loc2_:Entity = GetEntity().GetWorld().FindEntityByName(param1);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.GetBehaviourByClass(PhysicalBodyBehaviour) as PhysicalBodyBehaviour;
            if(_loc3_ != null)
            {
               return _loc3_.GetBody();
            }
         }
         return null;
      }
      
      protected function CreateJoint(param1:PhysicalBody, param2:PhysicalBody) : PhysicalJoint
      {
         throw new IllegalOperationError("Abstract method called");
      }
      
      override public function OnPhysicsStep(param1:Number) : void
      {
         var _loc2_:PhysicalBody = null;
         var _loc3_:PhysicalBody = null;
         if(this.m_joint == null && GetEntity() != null && GetEntity().GetWorld() != null)
         {
            _loc2_ = this.FindBody(GetStringPropertyValue("body1"));
            _loc3_ = this.FindBody(GetStringPropertyValue("body2"));
            if(_loc2_ != null && _loc3_ != null)
            {
               this.m_joint = this.CreateJoint(_loc2_,_loc3_);
            }
         }
      }
      
      public function GetJoint() : PhysicalJoint
      {
         return this.m_joint;
      }
   }
}

