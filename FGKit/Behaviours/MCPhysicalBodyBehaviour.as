package FGKit.Behaviours
{
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalWorld;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Utils;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class MCPhysicalBodyBehaviour extends MCphysicalBodyBehaviourBase
   {
      
      public function MCPhysicalBodyBehaviour()
      {
         super();
         AddProperty(StringProperty.Create("movieClip",""));
         AddProperty(NumberProperty.Create("damping",0.5));
         AddProperty(NumberProperty.Create("density",0.1));
         AddProperty(NumberProperty.Create("friction",1));
         AddProperty(NumberProperty.Create("restitution",0.5));
         AddProperty(IntProperty.Create("categoryBits",1));
         AddProperty(IntProperty.Create("maskBits",65535));
      }
      
      private function CreateBody(param1:MovieClip) : void
      {
         var _loc2_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         var _loc3_:Point = GetEntity().GetTransform().transformPoint(new Point(param1.x,param1.y));
         var _loc4_:Number = GetEntity().GetRotation() + Utils.Deg2Rad(param1.rotation);
         var _loc5_:Number = GetNumberPropertyValue("damping");
         var _loc6_:PhysicalBody = _loc2_.CreateBody(_loc3_,_loc4_,_loc5_,_loc5_);
         var _loc7_:Rectangle = param1.getBounds(param1);
         _loc6_.CreateRectangleShape(_loc7_,0,GetNumberPropertyValue("density"),GetNumberPropertyValue("friction"),GetNumberPropertyValue("restitution"));
         _loc6_.Initialize();
         _loc6_.SetCollisionGroup(0,0);
         _loc6_.SetCollisionCategory(GetIntPropertyValue("categoryBits"),GetIntPropertyValue("maskBits"));
         m_parts[param1.name] = _loc6_;
         if(m_rootBody == null)
         {
            m_rootBody = _loc6_;
            m_rotationShift = Utils.Deg2Rad(-param1.rotation);
            m_positionShift = new Point(-param1.x,-param1.y);
         }
      }
      
      override protected function CreateBodies() : void
      {
         var _loc4_:MovieClip = null;
         var _loc1_:PhysicalWorld = GetEntity().GetWorld().GetPhysicalWorld();
         m_parts = new Dictionary();
         var _loc2_:MovieClip = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("movieClip")).GetRawClip();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.numChildren)
         {
            _loc4_ = _loc2_.getChildAt(_loc3_) as MovieClip;
            if(_loc4_ != null)
            {
               this.CreateBody(_loc4_);
            }
            _loc3_++;
         }
      }
   }
}

