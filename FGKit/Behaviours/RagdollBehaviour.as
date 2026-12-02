package FGKit.Behaviours
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalRevoluteJoint;
   import FGKit.Physics.PhysicalWorld;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Resources.Ragdoll;
   import FGKit.Resources.RagdollJoint;
   import FGKit.Resources.RagdollResourceManager;
   import FGKit.Utils;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class RagdollBehaviour extends MCphysicalBodyBehaviourBase
   {
      
      public function RagdollBehaviour()
      {
         super();
         AddProperty(StringProperty.Create("movieClip",""));
         AddProperty(StringProperty.Create("ragdollResource",""));
         AddProperty(NumberProperty.Create("damping",0.8));
         AddProperty(NumberProperty.Create("density",0.1));
         AddProperty(NumberProperty.Create("friction",1));
         AddProperty(NumberProperty.Create("restitution",0.5));
         AddProperty(NumberProperty.Create("breakForce",1000));
      }
      
      protected function CreateBody(param1:String, param2:MovieClipEx) : void
      {
         var _loc5_:Point = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:PhysicalBody = null;
         var _loc9_:Rectangle = null;
         if(m_parts[param1] != null)
         {
            return;
         }
         var _loc3_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         var _loc4_:MovieClip = param2.GetRawClip().getChildByName(param1) as MovieClip;
         if(_loc4_ != null)
         {
            _loc5_ = GetEntity().GetTransform().transformPoint(new Point(_loc4_.x,_loc4_.y));
            _loc6_ = GetEntity().GetRotation() + Utils.Deg2Rad(_loc4_.rotation);
            _loc7_ = GetNumberPropertyValue("damping");
            _loc8_ = _loc3_.CreateBody(_loc5_,_loc6_,_loc7_,_loc7_);
            _loc9_ = _loc4_.getBounds(_loc4_);
            _loc8_.CreateRectangleShape(_loc9_,0,GetNumberPropertyValue("density"),GetNumberPropertyValue("friction"),GetNumberPropertyValue("restitution"));
            _loc8_.Initialize();
            m_parts[param1] = _loc8_;
         }
      }
      
      protected function CreateJoint(param1:RagdollJoint, param2:MovieClipEx) : PhysicalRevoluteJoint
      {
         var _loc3_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         var _loc4_:PhysicalBody = m_parts[param1.body1];
         var _loc5_:PhysicalBody = m_parts[param1.body2];
         var _loc6_:Point = param1.anchor != null ? GetEntity().GetTransform().transformPoint(param1.anchor) : _loc5_.GetPosition();
         var _loc7_:PhysicalRevoluteJoint = _loc3_.CreateRevoluteJoint(_loc4_,_loc5_,_loc6_,Utils.Deg2Rad(param1.minAngle),Utils.Deg2Rad(param1.maxAngle));
         var _loc8_:Number = GetNumberPropertyValue("breakForce");
         _loc7_.SetBreakForce(_loc8_);
         return _loc7_;
      }
      
      override protected function CreateBodies() : void
      {
         var _loc4_:RagdollJoint = null;
         var _loc5_:RagdollJoint = null;
         var _loc6_:String = null;
         var _loc7_:MovieClip = null;
         var _loc1_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         m_parts = new Dictionary();
         var _loc2_:MovieClipEx = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("movieClip"));
         var _loc3_:Ragdoll = RagdollResourceManager.Instance().GetResource(GetStringPropertyValue("ragdollResource"));
         for each(_loc4_ in _loc3_.Joints)
         {
            this.CreateBody(_loc4_.body1,_loc2_);
            this.CreateBody(_loc4_.body2,_loc2_);
         }
         for each(_loc5_ in _loc3_.Joints)
         {
            this.CreateJoint(_loc5_,_loc2_);
         }
         _loc6_ = _loc3_.Joints[0].body1;
         m_rootBody = m_parts[_loc6_];
         _loc7_ = _loc2_.GetRawClip().getChildByName(_loc6_) as MovieClip;
         m_rotationShift = Utils.Deg2Rad(-_loc7_.rotation);
         m_positionShift = new Point(-_loc7_.x,-_loc7_.y);
      }
   }
}

