package FGKit.Graphics
{
   import FGKit.Behaviours.MCphysicalBodyBehaviourBase;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Physics.PhysicalBodyNape;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import nape.phys.Body;
   
   public class MCPhysicalBodyGraphic extends Graphic
   {
      
      private static var s_colorTransform:ColorTransform = new ColorTransform();
      
      private static var m_sGraphicalParts:Dictionary = new Dictionary();
      
      private static var m_sPoint:Point = new Point();
      
      private var m_alphaProperty:NumberProperty;
      
      private var m_bounds:Rectangle = new Rectangle();
      
      public function MCPhysicalBodyGraphic()
      {
         super();
         AddProperty(StringProperty.Create("movieClip",""));
         this.m_alphaProperty = NumberProperty.Create("alpha",1);
         AddProperty(this.m_alphaProperty);
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return this.m_bounds;
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      override public function IsUpdatable() : Boolean
      {
         return true;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc6_:PhysicalBodyNape = null;
         var _loc7_:Body = null;
         var _loc8_:Point = null;
         var _loc2_:MCphysicalBodyBehaviourBase = GetEntity().GetBehaviourByClass(MCphysicalBodyBehaviourBase) as MCphysicalBodyBehaviourBase;
         var _loc3_:Dictionary = _loc2_.GetParts();
         var _loc4_:Matrix = GetEntity().GetTransform().clone();
         _loc4_.invert();
         this.m_bounds.x = Number.NaN;
         for each(_loc6_ in _loc3_)
         {
            _loc7_ = _loc6_.GetRawBody();
            m_sPoint.x = _loc7_.px / Utils.PhysicsScale;
            m_sPoint.y = _loc7_.py / Utils.PhysicsScale;
            _loc8_ = _loc4_.transformPoint(m_sPoint);
            if(isNaN(this.m_bounds.x))
            {
               this.m_bounds.x = _loc8_.x;
               this.m_bounds.y = _loc8_.y;
               this.m_bounds.width = 1;
               this.m_bounds.height = 1;
            }
            else
            {
               this.m_bounds.left = Math.min(this.m_bounds.x,_loc8_.x);
               this.m_bounds.top = Math.min(this.m_bounds.y,_loc8_.y);
               this.m_bounds.right = Math.max(this.m_bounds.right,_loc8_.x);
               this.m_bounds.bottom = Math.max(this.m_bounds.bottom,_loc8_.y);
            }
         }
         this.m_bounds.x -= 10;
         this.m_bounds.y -= 10;
         this.m_bounds.width += 20;
         this.m_bounds.height += 20;
         dispatchEvent(new Event(SHAPE_CHANGED));
      }
      
      private function EnsurePartsExist() : void
      {
         var _loc8_:MovieClip = null;
         var _loc9_:MovieClipEx = null;
         var _loc1_:String = GetStringPropertyValue("movieClip");
         if(m_sGraphicalParts[_loc1_] != null)
         {
            return;
         }
         var _loc2_:MovieClipEx = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("movieClip"));
         var _loc3_:MovieClip = new (Utils.GetClass(_loc2_.GetRawClip()))();
         var _loc4_:MCphysicalBodyBehaviourBase = GetEntity().GetBehaviourByClass(MCphysicalBodyBehaviourBase) as MCphysicalBodyBehaviourBase;
         var _loc5_:Dictionary = _loc4_.GetParts();
         if(_loc5_ == null)
         {
            return;
         }
         var _loc6_:Vector.<MovieClipEx> = new Vector.<MovieClipEx>();
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_.numChildren)
         {
            _loc8_ = _loc3_.getChildAt(_loc7_) as MovieClip;
            if(_loc8_ != null && _loc5_[_loc8_.name] != null)
            {
               _loc9_ = new MovieClipEx(_loc8_);
               _loc6_.push(_loc9_);
            }
            _loc7_++;
         }
         m_sGraphicalParts[_loc1_] = _loc6_;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _loc11_:MovieClipEx = null;
         var _loc12_:MovieClip = null;
         var _loc13_:PhysicalBody = null;
         this.EnsurePartsExist();
         var _loc4_:Number = this.m_alphaProperty.GetValue();
         var _loc5_:ColorTransform = null;
         if(_loc4_ != 1)
         {
            if(_loc4_ == 0)
            {
               return;
            }
            _loc5_ = s_colorTransform;
            _loc5_.alphaMultiplier = _loc4_;
         }
         var _loc6_:MCphysicalBodyBehaviourBase = GetEntity().GetBehaviourByClass(MCphysicalBodyBehaviourBase) as MCphysicalBodyBehaviourBase;
         var _loc7_:Dictionary = _loc6_.GetParts();
         if(_loc7_ == null)
         {
            return;
         }
         var _loc8_:String = GetStringPropertyValue("movieClip");
         var _loc9_:Vector.<MovieClipEx> = m_sGraphicalParts[_loc8_];
         var _loc10_:Matrix = new Matrix();
         for each(_loc11_ in _loc9_)
         {
            _loc12_ = _loc11_.GetRawClip();
            _loc13_ = _loc7_[_loc12_.name];
            _loc10_.a = _loc12_.scaleX;
            _loc10_.d = _loc12_.scaleY;
            _loc11_.Render(param1,1,Utils.Concat(_loc10_,Utils.Concat(_loc13_.GetTransform(),param3)),true,_loc5_);
         }
      }
   }
}

