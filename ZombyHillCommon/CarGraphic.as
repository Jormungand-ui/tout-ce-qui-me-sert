package ZombyHillCommon
{
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Properties.ObjectProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class CarGraphic extends Graphic
   {
      
      private var m_wheelPositions:Array;
      
      private var m_cachedChasis:MovieClipEx;
      
      private var m_cachedWheel:MovieClipEx;
      
      private var m_cachedWeapon:MovieClipEx;
      
      private var m_weaponTransform:Matrix;
      
      private var m_weaponFrame:int = 0;
      
      private var m_cachedBoost:MovieClipEx;
      
      private var m_boostTransform:Matrix;
      
      private var m_boostFrame:int = 0;
      
      public function CarGraphic()
      {
         super();
         AddProperty(StringProperty.Create("movieClip",""));
         AddProperty(ObjectProperty.Create("upgrade",new UpgradeDesc()));
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return new Rectangle(-50,-50,100,100);
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         this.m_cachedChasis = null;
      }
      
      private function UpdateMC() : void
      {
         var _loc13_:MovieClip = null;
         var _loc14_:int = 0;
         var _loc15_:MovieClip = null;
         var _loc16_:MovieClip = null;
         var _loc17_:DisplayObject = null;
         var _loc1_:MovieClipEx = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("movieClip"));
         var _loc2_:MovieClip = new (Utils.GetClass(_loc1_.GetRawClip()))();
         this.m_wheelPositions = [];
         var _loc3_:UpgradeDesc = GetObjectPropertyValue("upgrade") as UpgradeDesc;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         while(!_loc4_)
         {
            _loc4_ = true;
            _loc13_ = _loc2_.getChildByName("gun" + _loc5_) as MovieClip;
            if(_loc13_ != null)
            {
               if(_loc5_ > 0 && _loc5_ == _loc3_.Weapon)
               {
                  this.m_cachedWeapon = new MovieClipEx(_loc13_);
                  this.m_weaponTransform = new Matrix();
                  this.m_weaponTransform.translate(_loc13_.x,_loc13_.y);
               }
               _loc13_.visible = false;
               _loc4_ = false;
            }
            _loc14_ = 0;
            while(_loc14_ < 3)
            {
               _loc16_ = _loc2_.getChildByName("wheel" + _loc5_ + "_" + _loc14_) as MovieClip;
               if(_loc16_ != null)
               {
                  if(_loc5_ == _loc3_.Wheels)
                  {
                     if(_loc14_ == 0)
                     {
                        this.m_cachedWheel = new MovieClipEx(new (Utils.GetClass(_loc16_))());
                     }
                     this.m_wheelPositions.push(new Point(_loc16_.x,_loc16_.y));
                  }
                  _loc16_.visible = false;
                  _loc4_ = false;
               }
               _loc14_++;
            }
            _loc15_ = _loc2_.getChildByName("boost" + _loc5_) as MovieClip;
            if(_loc15_ != null)
            {
               if(_loc5_ > 0 && _loc5_ == _loc3_.Boost)
               {
                  this.m_cachedBoost = new MovieClipEx(_loc15_);
                  this.m_boostTransform = new Matrix();
                  this.m_boostTransform.translate(_loc15_.x,_loc15_.y);
               }
               _loc15_.visible = false;
               _loc4_ = false;
            }
            _loc5_++;
         }
         var _loc6_:MovieClip = _loc2_.getChildByName("fueltank") as MovieClip;
         if(_loc6_ != null)
         {
            _loc6_.visible = false;
         }
         var _loc7_:MovieClip = _loc2_.getChildByName("transmission") as MovieClip;
         if(_loc7_ != null)
         {
            _loc7_.visible = false;
         }
         var _loc8_:MovieClip = _loc2_.getChildByName("engine") as MovieClip;
         if(_loc8_ != null)
         {
            _loc8_.visible = false;
         }
         var _loc9_:MovieClip = _loc2_.getChildByName("wheel") as MovieClip;
         if(_loc9_ != null)
         {
            _loc9_.visible = false;
         }
         var _loc10_:MovieClip = _loc2_.getChildByName("boost") as MovieClip;
         if(_loc10_ != null)
         {
            _loc10_.visible = false;
         }
         var _loc11_:MovieClip = _loc2_.getChildByName("gun") as MovieClip;
         if(_loc11_ != null)
         {
            _loc11_.visible = false;
         }
         var _loc12_:int = 0;
         while(_loc12_ < _loc2_.numChildren)
         {
            _loc17_ = _loc2_.getChildAt(_loc12_);
            if(_loc17_.name.indexOf("dummy") == 0 || _loc17_.name.indexOf("bar_up") == 0)
            {
               _loc17_.visible = false;
            }
            _loc12_++;
         }
         this.m_cachedChasis = new MovieClipEx(_loc2_);
      }
      
      public function GetWheelPositions() : Array
      {
         if(this.m_cachedChasis == null)
         {
            this.UpdateMC();
         }
         return this.m_wheelPositions;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _loc8_:PhysicalBody = null;
         if(this.m_cachedChasis == null)
         {
            this.UpdateMC();
         }
         var _loc4_:CarBehaviour = GetEntity().GetBehaviourByClass(CarBehaviour) as CarBehaviour;
         var _loc5_:CarWeaponBehaviour = GetEntity().GetBehaviourByClass(CarWeaponBehaviour) as CarWeaponBehaviour;
         var _loc6_:Matrix = Utils.Concat(param2,param3);
         if(this.m_cachedBoost != null)
         {
            if(_loc4_.IsBoosting())
            {
               ++this.m_boostFrame;
               if(this.m_boostFrame >= this.m_cachedBoost.GetRawClip().totalFrames)
               {
                  this.m_boostFrame = 1;
               }
            }
            else
            {
               this.m_boostFrame = 0;
            }
            this.m_cachedBoost.Render(param1,this.m_boostFrame + 1,Utils.Concat(this.m_boostTransform,_loc6_),true);
         }
         if(this.m_cachedWeapon != null)
         {
            if(_loc5_.JustShoot())
            {
               this.m_weaponFrame = 1;
            }
            else if(this.m_weaponFrame > 0)
            {
               ++this.m_weaponFrame;
               if(this.m_weaponFrame >= this.m_cachedWeapon.GetRawClip().totalFrames)
               {
                  this.m_weaponFrame = 0;
               }
            }
            this.m_cachedWeapon.Render(param1,this.m_weaponFrame + 1,Utils.Concat(this.m_weaponTransform,_loc6_),true);
         }
         this.m_cachedChasis.Render(param1,1,_loc6_,true);
         var _loc7_:Matrix = param2.clone();
         _loc7_.invert();
         if(_loc4_.GetWheels() != null)
         {
            for each(_loc8_ in _loc4_.GetWheels())
            {
               this.m_cachedWheel.Render(param1,0,Utils.Concat(_loc8_.GetTransform(),param3),true);
            }
         }
      }
   }
}

