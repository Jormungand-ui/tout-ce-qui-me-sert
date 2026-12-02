package ZombyHill.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.KeyCodes;
   import FGKit.MainTimer;
   import FGKit.MainWindow;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import ZombyHill.Application;
   import ZombyHill.Objects.Car1;
   import ZombyHill.Objects.Car2;
   import ZombyHill.Objects.Car3;
   import ZombyHill.Objects.First_car;
   import ZombyHill.Objects.Garage;
   import ZombyHill.Objects.Hint_window_new_car;
   import ZombyHill.Objects.Upgrades_boost_car1;
   import ZombyHill.Objects.Upgrades_boost_car2;
   import ZombyHill.Objects.Upgrades_boost_car3;
   import ZombyHill.Objects.Upgrades_car;
   import ZombyHill.Objects.Upgrades_engines_car1;
   import ZombyHill.Objects.Upgrades_engines_car2;
   import ZombyHill.Objects.Upgrades_engines_car3;
   import ZombyHill.Objects.Upgrades_fuel;
   import ZombyHill.Objects.Upgrades_hint;
   import ZombyHill.Objects.Upgrades_transmission_car1;
   import ZombyHill.Objects.Upgrades_transmission_car2;
   import ZombyHill.Objects.Upgrades_transmission_car3;
   import ZombyHill.Objects.Upgrades_weapon_car1;
   import ZombyHill.Objects.Upgrades_weapon_car2;
   import ZombyHill.Objects.Upgrades_weapon_car3;
   import ZombyHill.Objects.Upgrades_wheels_car1;
   import ZombyHill.Objects.Upgrades_wheels_car2;
   import ZombyHill.Objects.Upgrades_wheels_car3;
   import ZombyHill.Objects.hint;
   import ZombyHill.UpgradePrices;
   import ZombyHillCommon.AppStoreWindow;
   import ZombyHillCommon.NotDoppler;
   import ZombyHillCommon.ProgressData;
   import ZombyHillCommon.ProgressManager;
   import ZombyHillCommon.Sounds;
   import ZombyHillCommon.UpgradeDesc;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   
   public class GarageState extends AppState
   {
      
      private static var glow:GlowFilter = new GlowFilter(4292727208,1,4,4,7,1,false,false);
      
      private static var moreGlow:GlowFilter = new GlowFilter(4294937600,1,4,4,7,1,false,false);
      
      private var m_car:MovieClip;
      
      private var m_wheels:Array = [];
      
      private var m_gui:Garage;
      
      private var m_buyWindow:MovieClip;
      
      private var m_buyWindowUpgradeName:String;
      
      private var m_buyWindowProgressName:String;
      
      private var m_buyWindowClass:Class;
      
      private var m_hintWindow:hint;
      
      private var m_buyCarHint:First_car;
      
      private var m_fuelHint:MovieClip;
      
      public function GarageState()
      {
         super();
      }
      
      override public function OnEnter(param1:ObjectWithProperties) : void
      {
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         this.m_gui = new Garage();
         _loc2_.addChild(this.m_gui);
         this.m_gui.readyBtn.addEventListener(MouseEvent.CLICK,this.OnReadyClick,false,0,true);
         this.m_gui.backBtn.addEventListener(MouseEvent.CLICK,this.OnBackClick,false,0,true);
         this.m_gui.buyNewCarBtn.addEventListener(MouseEvent.CLICK,this.OnBuyCarClick,false,0,true);
         this.m_gui.buyNewCarBtn.visible = ProgressManager.Instance().Progress().gameMode == ProgressData.MODE_STORY;
         this.m_gui.moneyText.selectable = false;
         this.m_gui.moneyText.addEventListener(MouseEvent.CLICK,this.OnMoneyClicked,false,0,true);
         this.m_gui.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
         this.m_gui.stage.focus = this.m_gui.stage;
         var _loc3_:MovieClip = new MovieClip();
         _loc3_.name = "carContainer";
         this.m_gui.addChild(_loc3_);
         var _loc4_:MovieClip = new MovieClip();
         _loc4_.name = "buyWindowContainer";
         this.m_gui.addChild(_loc4_);
         this.UpdateMoneyText();
         this.UpdateCar();
         this.m_gui.RaceText.text = "Day " + (ProgressManager.Instance().Progress().day + 1);
         this.m_gui.doppler_logo.addEventListener(MouseEvent.CLICK,this.OnLogoClick,false,0,true);
         if(Utils.CheckDomains(["armorgames.com","toffeegames.com"]))
         {
            this.m_gui.doppler_logo.x = 350;
            this.m_gui.doppler_logo.y = 64;
         }
         this.m_gui.fgl_text.visible = false;
         if(NotDoppler.IsUse4399Branding())
         {
            this.m_gui.doppler_logo.visible = false;
         }
         if(ProgressManager.Instance().CheckShowAppStore())
         {
            new AppStoreWindow().Show(this.m_gui);
         }
         MainTimer.Instance().AddHandler(this);
      }
      
      private function UpdateMoneyText() : void
      {
         this.m_gui.moneyText.text = "$ " + ProgressManager.Instance().Progress().money;
      }
      
      private function OnMoneyClicked(param1:MouseEvent) : void
      {
      }
      
      private function UpdateCar() : void
      {
         var _loc13_:MovieClip = null;
         var _loc14_:MovieClip = null;
         var _loc15_:int = 0;
         var _loc16_:MovieClip = null;
         var _loc1_:MainWindow = Application.Instance().GetMainWindow();
         if(this.m_car != null)
         {
            this.m_car.parent.removeChild(this.m_car);
         }
         var _loc2_:UpgradeDesc = ProgressManager.Instance().Progress().upgrades;
         switch(_loc2_.Chasis)
         {
            case -1:
               return;
            case 0:
               this.m_car = new Car1();
               this.m_car.scaleX = 3.2;
               this.m_car.scaleY = 3.2;
               this.m_car.x = 350;
               break;
            case 1:
               this.m_car = new Car2();
               this.m_car.scaleX = 2.8;
               this.m_car.scaleY = 2.8;
               this.m_car.x = 350;
               break;
            case 2:
               this.m_car = new Car3();
               this.m_car.scaleX = 2;
               this.m_car.scaleY = 2;
               this.m_car.x = 400;
               break;
            default:
               throw new IllegalOperationError();
         }
         var _loc3_:Number = 0;
         (this.m_gui.getChildByName("carContainer") as DisplayObjectContainer).addChild(this.m_car);
         this.m_wheels = [];
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         while(!_loc4_)
         {
            _loc4_ = true;
            _loc13_ = this.m_car.getChildByName("gun" + _loc5_) as MovieClip;
            if(_loc13_ != null)
            {
               _loc13_.gotoAndStop(1);
               _loc13_.visible = _loc2_.Weapon == _loc5_;
               _loc4_ = false;
            }
            _loc14_ = this.m_car.getChildByName("boost" + _loc5_) as MovieClip;
            if(_loc14_ != null)
            {
               _loc14_.gotoAndStop(1);
               _loc14_.visible = _loc2_.Boost == _loc5_;
               _loc4_ = false;
            }
            _loc15_ = 0;
            while(_loc15_ < 3)
            {
               _loc16_ = this.m_car.getChildByName("wheel" + _loc5_ + "_" + _loc15_) as MovieClip;
               if(_loc16_ != null)
               {
                  if(_loc2_.Wheels == _loc5_)
                  {
                     _loc3_ = Math.max(_loc3_,_loc16_.getBounds(_loc16_).bottom + _loc16_.y);
                  }
                  else
                  {
                     _loc16_.visible = false;
                  }
                  _loc4_ = false;
               }
               _loc15_++;
            }
            _loc5_++;
         }
         var _loc6_:DisplayObject = this.m_car.getChildByName("driver");
         if(_loc6_ != null)
         {
            _loc6_.visible = false;
         }
         this.m_car.y = 390 - _loc3_ * this.m_car.scaleY;
         if(_loc2_.Chasis == 1 && _loc2_.Wheels == 0)
         {
            this.m_car.y += 7;
         }
         var _loc7_:MovieClip = this.m_car.getChildByName("fueltank") as MovieClip;
         this.MakeButton(_loc7_,true,this.OnFuelTankClicked);
         var _loc8_:MovieClip = this.m_car.getChildByName("transmission") as MovieClip;
         this.MakeButton(_loc8_,true,this.OnTransmissionClicked);
         var _loc9_:MovieClip = this.m_car.getChildByName("engine") as MovieClip;
         this.MakeButton(_loc9_,true,this.OnEngineClicked);
         var _loc10_:MovieClip = this.m_car.getChildByName("wheel") as MovieClip;
         this.MakeButton(_loc10_,true,this.OnWheelClicked);
         var _loc11_:MovieClip = this.m_car.getChildByName("boost") as MovieClip;
         (_loc11_.getChildByName("boost_0_anim") as MovieClip).gotoAndStop(1);
         this.MakeButton(_loc11_,true,this.OnBoostClicked);
         var _loc12_:MovieClip = this.m_car.getChildByName("gun") as MovieClip;
         (_loc12_.getChildByName("gun_0_anim") as MovieClip).gotoAndStop(1);
         this.MakeButton(_loc12_,true,this.OnWeaponClicked);
         this.InitBar("bar_up_gun",_loc2_.Weapon > 0 ? int(_loc2_.Bullets + 1) : 0);
         this.InitBar("bar_up_en",_loc2_.Engine + 1);
         this.InitBar("bar_up_trans",_loc2_.Transmission + 1);
         this.InitBar("bar_up_wheel",_loc2_.Wheels + 1);
         this.InitBar("bar_up_fuel",_loc2_.Fuel + 1);
         this.InitBar("bar_up_boost",_loc2_.Boost > 0 ? int(_loc2_.BoostCount + 1) : 0);
         this.m_gui.arrow.visible = this.IsNewCarSuggested();
      }
      
      private function IsNewCarSuggested() : Boolean
      {
         var _loc1_:ProgressData = ProgressManager.Instance().Progress();
         if(!this.m_gui.buyNewCarBtn.visible || this.m_buyWindow != null || _loc1_.upgrades.Chasis == 2)
         {
            return false;
         }
         if(_loc1_.money >= UpgradePrices.Get("Chasis",0,_loc1_.upgrades.Chasis + 1))
         {
            return true;
         }
         if(_loc1_.upgrades.BoostCount == 9 && _loc1_.upgrades.Bullets == 9 && _loc1_.upgrades.Engine == 2 && _loc1_.upgrades.Fuel == 9 && _loc1_.upgrades.Transmission == 2 && _loc1_.upgrades.Wheels == 2)
         {
            return true;
         }
         return false;
      }
      
      private function InitBar(param1:String, param2:int) : void
      {
         var _loc3_:MovieClip = this.m_car.getChildByName(param1) as MovieClip;
         _loc3_.mouseEnabled = false;
         _loc3_.mouseChildren = false;
         _loc3_.gotoAndStop(param2 + 1);
      }
      
      private function MakeButton(param1:MovieClip, param2:Boolean, param3:Function) : void
      {
         if(!param2)
         {
            param1.visible = false;
            return;
         }
         param1.buttonMode = true;
         param1.mouseChildren = false;
         param1.filters = [glow];
         param1.addEventListener(MouseEvent.MOUSE_OVER,this.OnMouseOver,false,0,true);
         param1.addEventListener(MouseEvent.MOUSE_OUT,this.OnMouseOut,false,0,true);
         param1.addEventListener(MouseEvent.CLICK,param3,false,0,true);
      }
      
      private function OnMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         if(this.m_wheels.indexOf(param1.target) != -1)
         {
            for each(_loc2_ in this.m_wheels)
            {
               _loc2_.filters = [moreGlow];
            }
         }
         else
         {
            (param1.target as MovieClip).filters = [moreGlow];
         }
      }
      
      private function OnMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         if(this.m_wheels.indexOf(param1.target) != -1)
         {
            for each(_loc2_ in this.m_wheels)
            {
               _loc2_.filters = [glow];
            }
         }
         else
         {
            (param1.target as MovieClip).filters = [glow];
         }
      }
      
      private function OnReadyClick(param1:MouseEvent) : void
      {
         var _loc2_:ProgressData = null;
         if(ProgressManager.Instance().Progress().upgrades.Chasis == -1)
         {
            if(this.m_buyCarHint == null)
            {
               this.m_buyCarHint = new First_car();
               this.m_gui.addChild(this.m_buyCarHint);
            }
         }
         else
         {
            _loc2_ = ProgressManager.Instance().Progress();
            if(_loc2_.gameMode == ProgressData.MODE_STORY)
            {
               Tracker.LevelCounter((_loc2_.day + 1).toString(),"StartDrive");
            }
            Application.Instance().ChangeState("level",null);
         }
      }
      
      private function OnBackClick(param1:MouseEvent) : void
      {
         Application.Instance().ChangeState("mainmenu",null);
      }
      
      private function Buy(param1:String, param2:int, param3:Boolean) : void
      {
         var _loc6_:int = 0;
         var _loc4_:ProgressData = ProgressManager.Instance().Progress();
         var _loc5_:int = 0;
         if(param3)
         {
            _loc6_ = _loc4_.upgrades[param1] + 1;
            while(_loc6_ <= param2)
            {
               _loc5_ += UpgradePrices.Get(this.m_buyWindowProgressName,_loc4_.upgrades.Chasis,_loc6_);
               _loc6_++;
            }
         }
         else
         {
            _loc5_ = UpgradePrices.Get(param1,_loc4_.upgrades.Chasis,param2);
         }
         if(_loc4_.money >= _loc5_)
         {
            _loc4_.money -= _loc5_;
            _loc4_.upgrades[param1] = param2;
            if(param1 != "Chasis")
            {
               this.RedrawBuyWindow();
            }
            else
            {
               _loc4_.upgrades.Engine = 0;
               _loc4_.upgrades.Wheels = 0;
               _loc4_.upgrades.Fuel = 0;
               _loc4_.upgrades.Boost = 0;
               _loc4_.upgrades.BoostCount = 0;
               _loc4_.upgrades.Transmission = 0;
               _loc4_.upgrades.Weapon = 0;
               _loc4_.upgrades.Bullets = 0;
               this.CloseBuyWindow();
               if(Kongregate.API != null)
               {
                  Kongregate.API.stats.submit("carBought",_loc4_.upgrades.Chasis);
               }
            }
            this.UpdateMoneyText();
            ProgressManager.Instance().Update();
            this.UpdateCar();
            Sounds.m_menuSoundContext.PlaySound(Sounds.m_buy,null,1,1.2);
         }
      }
      
      private function RegisterBuyClick(param1:SimpleButton, param2:int) : void
      {
         var buyBtn:SimpleButton = param1;
         var value:int = param2;
         var onBuyClick:Function = function(param1:MouseEvent):void
         {
            var confirm:Hint_window_new_car = null;
            var e:MouseEvent = param1;
            if(m_buyWindowUpgradeName == "Chasis" && value > 0)
            {
               confirm = new Hint_window_new_car();
               m_buyWindow.addChild(confirm);
               confirm.no_btn.addEventListener(MouseEvent.CLICK,function(param1:Event):void
               {
                  confirm.parent.removeChild(confirm);
               },false,0,false);
               confirm.yes_btn.addEventListener(MouseEvent.CLICK,function(param1:Event):void
               {
                  confirm.parent.removeChild(confirm);
                  Buy(m_buyWindowUpgradeName,value,false);
               },false,0,false);
            }
            else
            {
               Buy(m_buyWindowUpgradeName,value,false);
            }
         };
         buyBtn.addEventListener(MouseEvent.CLICK,onBuyClick,false,0,false);
      }
      
      private function RedrawBuyWindow() : void
      {
         var _loc3_:SimpleButton = null;
         var _loc4_:SimpleButton = null;
         var _loc5_:SimpleButton = null;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc9_:TextField = null;
         var _loc10_:int = 0;
         this.CloseBuyWindow();
         this.m_buyWindow = new this.m_buyWindowClass();
         (this.m_gui.getChildByName("buyWindowContainer") as DisplayObjectContainer).addChild(this.m_buyWindow);
         this.m_buyWindow.bt_closed.addEventListener(MouseEvent.CLICK,this.OnBuyWindowCloseClick,false,0,true);
         var _loc1_:int = this.m_buyWindowUpgradeName != "" ? int(ProgressManager.Instance().Progress().upgrades[this.m_buyWindowUpgradeName]) : 1;
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = this.m_buyWindow.getChildByName("slot_have_" + _loc2_) as SimpleButton;
            _loc4_ = this.m_buyWindow.getChildByName("slot_buy_" + _loc2_) as SimpleButton;
            _loc5_ = this.m_buyWindow.getChildByName("slot_cant_" + _loc2_) as SimpleButton;
            _loc6_ = UpgradePrices.Get(this.m_buyWindowUpgradeName,ProgressManager.Instance().Progress().upgrades.Chasis,_loc2_);
            _loc7_ = ProgressManager.Instance().Progress().money >= _loc6_;
            _loc8_ = _loc1_ >= _loc2_;
            if(_loc5_ != null)
            {
               _loc5_.enabled = false;
               _loc5_.visible = !_loc8_ && !_loc7_;
            }
            if(_loc4_ != null)
            {
               _loc4_.visible = !_loc8_ && _loc7_;
               if(!_loc8_ && _loc7_)
               {
                  this.RegisterBuyClick(_loc4_,_loc2_);
               }
            }
            if(_loc3_ != null)
            {
               _loc3_.enabled = false;
               _loc3_.visible = _loc8_;
            }
            _loc9_ = this.m_buyWindow.getChildByName("price_" + _loc2_) as TextField;
            if(_loc9_ != null)
            {
               _loc9_.selectable = false;
               _loc9_.text = "$ " + _loc6_;
               _loc9_.visible = !_loc8_;
               _loc9_.mouseEnabled = false;
            }
            _loc2_++;
         }
         if(this.m_buyWindow.ammo_fuel_have != null)
         {
            _loc10_ = int(ProgressManager.Instance().Progress().upgrades[this.m_buyWindowProgressName]);
            if(_loc1_ > 0)
            {
               this.m_buyWindow.ammo_fuel_have.visible = true;
               this.m_buyWindow.ammo_fuel_have.gotoAndStop(_loc10_ + 2);
               this.m_buyWindow.ammo_fuel_have.mouseEnabled = false;
               this.m_buyWindow.ammo_fuel_have.mouseChildren = false;
               this.m_buyWindow.ammo_fuel_buy.visible = true;
               this.m_buyWindow.ammo_fuel_buy.gotoAndStop(1);
               this.m_buyWindow.ammo_fuel_buy.mouseEnabled = false;
               this.m_buyWindow.ammo_fuel_buy.mouseChildren = false;
               this.m_buyWindow.ammo_fuel_cant.visible = true;
               this.m_buyWindow.ammo_fuel_cant.gotoAndStop(2);
               this.m_buyWindow.ammo_fuel_cant.mouseEnabled = false;
               this.m_buyWindow.ammo_fuel_cant.mouseChildren = false;
               this.m_buyWindow.ammo_fuel_back.addEventListener(MouseEvent.MOUSE_MOVE,this.OnAmmoFuelMouseMove,false,0,true);
               this.m_buyWindow.ammo_fuel_back.addEventListener(MouseEvent.MOUSE_OUT,this.OnAmmoFuelMouseOut,false,0,true);
               this.m_buyWindow.ammo_fuel_back.addEventListener(MouseEvent.CLICK,this.OnAmmoFuelMouseClick,false,0,true);
               this.m_buyWindow.ammo_fuel_back.buttonMode = true;
               if(_loc10_ == 0)
               {
                  this.m_fuelHint = new Upgrades_hint();
                  this.m_buyWindow.addChild(this.m_fuelHint);
               }
            }
            else
            {
               this.m_buyWindow.ammo_fuel_have.visible = false;
               this.m_buyWindow.ammo_fuel_buy.visible = false;
               this.m_buyWindow.ammo_fuel_cant.visible = false;
            }
         }
      }
      
      private function OnAmmoFuelMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = param1.localX / 11;
         var _loc3_:ProgressData = ProgressManager.Instance().Progress();
         var _loc4_:int = int(_loc3_.upgrades[this.m_buyWindowProgressName]);
         var _loc5_:int = 0;
         var _loc6_:int = _loc4_ + 1;
         while(_loc6_ <= _loc2_)
         {
            _loc5_ += UpgradePrices.Get(this.m_buyWindowProgressName,_loc3_.upgrades.Chasis,_loc6_);
            _loc6_++;
         }
         if(_loc5_ <= _loc3_.money && _loc4_ < _loc2_)
         {
            this.Buy(this.m_buyWindowProgressName,_loc2_,true);
         }
      }
      
      private function OnAmmoFuelMouseMove(param1:MouseEvent) : void
      {
         var _loc2_:int = param1.localX / 11;
         var _loc3_:ProgressData = ProgressManager.Instance().Progress();
         var _loc4_:int;
         var _loc5_:int = _loc4_ = int(_loc3_.upgrades[this.m_buyWindowProgressName]);
         var _loc6_:int = 0;
         var _loc7_:int = _loc4_ + 1;
         while(_loc7_ <= _loc2_)
         {
            _loc6_ += UpgradePrices.Get(this.m_buyWindowProgressName,_loc3_.upgrades.Chasis,_loc7_);
            if(_loc6_ <= _loc3_.money)
            {
               _loc5_ = _loc7_;
            }
            _loc7_++;
         }
         if(_loc5_ == _loc2_)
         {
            this.m_buyWindow.ammo_fuel_buy.gotoAndStop(_loc2_ + 2);
            this.m_buyWindow.ammo_fuel_cant.gotoAndStop(1);
         }
         else
         {
            this.m_buyWindow.ammo_fuel_buy.gotoAndStop(_loc5_ + 2);
            this.m_buyWindow.ammo_fuel_cant.gotoAndStop(_loc2_ + 2);
         }
         if(_loc2_ > _loc4_)
         {
            this.ShowHint(param1.localX,param1.localY,_loc6_);
         }
         else
         {
            this.HideHint();
         }
      }
      
      private function ShowHint(param1:int, param2:int, param3:int) : void
      {
         if(this.m_hintWindow != null && this.m_hintWindow.parent != null && this.m_hintWindow.parent != this.m_buyWindow.ammo_fuel_back)
         {
            this.m_hintWindow.parent.removeChild(this.m_hintWindow);
            this.m_hintWindow = null;
         }
         if(this.m_hintWindow == null)
         {
            this.m_hintWindow = new hint();
            this.m_buyWindow.ammo_fuel_back.addChild(this.m_hintWindow);
         }
         this.m_hintWindow.hint_text.text = "$ " + param3;
         this.m_hintWindow.x = param1;
         this.m_hintWindow.y = param2;
      }
      
      private function HideHint() : void
      {
         if(this.m_hintWindow != null)
         {
            this.m_hintWindow.parent.removeChild(this.m_hintWindow);
            this.m_hintWindow = null;
         }
      }
      
      private function OnAmmoFuelMouseOut(param1:MouseEvent) : void
      {
         this.m_buyWindow.ammo_fuel_buy.gotoAndStop(1);
         this.m_buyWindow.ammo_fuel_cant.gotoAndStop(1);
         this.HideHint();
      }
      
      private function InitBuyWindow(param1:Class, param2:String, param3:String) : void
      {
         this.m_buyWindowUpgradeName = param2;
         this.m_buyWindowProgressName = param3;
         this.m_buyWindowClass = param1;
         if(this.m_buyCarHint != null)
         {
            this.m_buyCarHint.parent.removeChild(this.m_buyCarHint);
            this.m_buyCarHint = null;
         }
         this.RedrawBuyWindow();
         this.m_gui.arrow.visible = false;
      }
      
      private function CloseBuyWindow() : void
      {
         if(this.m_buyWindow != null)
         {
            this.m_buyWindow.parent.removeChild(this.m_buyWindow);
            this.m_buyWindow = null;
         }
         this.m_gui.arrow.visible = this.IsNewCarSuggested();
      }
      
      private function OnBuyWindowCloseClick(param1:MouseEvent) : void
      {
         this.CloseBuyWindow();
      }
      
      private function OnBuyCarClick(param1:MouseEvent) : void
      {
         this.InitBuyWindow(Upgrades_car,"Chasis","");
      }
      
      private function OnWeaponClicked(param1:MouseEvent) : void
      {
         if(this.m_buyWindow == null)
         {
            var _loc2_:int = ProgressManager.Instance().Progress().upgrades.Chasis;
            switch(_loc2_)
            {
               case 0:
            }
            this.InitBuyWindow(Upgrades_weapon_car1,"Weapon","Bullets");
         }
      }
      
      private function OnEngineClicked(param1:MouseEvent) : void
      {
         if(this.m_buyWindow == null)
         {
            switch(ProgressManager.Instance().Progress().upgrades.Chasis)
            {
               case 0:
                  this.InitBuyWindow(Upgrades_engines_car1,"Engine","");
                  break;
               case 1:
                  this.InitBuyWindow(Upgrades_engines_car2,"Engine","");
                  break;
               case 2:
                  this.InitBuyWindow(Upgrades_engines_car3,"Engine","");
            }
         }
      }
      
      private function OnTransmissionClicked(param1:MouseEvent) : void
      {
         if(this.m_buyWindow == null)
         {
            switch(ProgressManager.Instance().Progress().upgrades.Chasis)
            {
               case 0:
                  this.InitBuyWindow(Upgrades_transmission_car1,"Transmission","");
                  break;
               case 1:
                  this.InitBuyWindow(Upgrades_transmission_car2,"Transmission","");
                  break;
               case 2:
                  this.InitBuyWindow(Upgrades_transmission_car3,"Transmission","");
            }
         }
      }
      
      private function OnFuelTankClicked(param1:MouseEvent) : void
      {
         if(this.m_buyWindow == null)
         {
            this.InitBuyWindow(Upgrades_fuel,"","Fuel");
         }
      }
      
      private function OnBoostClicked(param1:MouseEvent) : void
      {
         switch(ProgressManager.Instance().Progress().upgrades.Chasis)
         {
            case 0:
               this.InitBuyWindow(Upgrades_boost_car1,"Boost","BoostCount");
               break;
            case 1:
               this.InitBuyWindow(Upgrades_boost_car2,"Boost","BoostCount");
               break;
            case 2:
               this.InitBuyWindow(Upgrades_boost_car3,"Boost","BoostCount");
         }
      }
      
      private function OnWheelClicked(param1:MouseEvent) : void
      {
         switch(ProgressManager.Instance().Progress().upgrades.Chasis)
         {
            case 0:
               this.InitBuyWindow(Upgrades_wheels_car1,"Wheels","");
               break;
            case 1:
               this.InitBuyWindow(Upgrades_wheels_car2,"Wheels","");
               break;
            case 2:
               this.InitBuyWindow(Upgrades_wheels_car3,"Wheels","");
         }
      }
      
      private function OnKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == KeyCodes.VK_ENTER || param1.keyCode == KeyCodes.VK_SPACE)
         {
            this.OnReadyClick(null);
         }
      }
      
      override public function OnLeave() : void
      {
         MainTimer.Instance().RemoveHandler(this);
         this.m_gui.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
         var _loc1_:MainWindow = Application.Instance().GetMainWindow();
         _loc1_.removeChild(this.m_gui);
         this.m_gui = null;
         if(this.m_car != null)
         {
            this.m_car.parent.removeChild(this.m_car);
            this.m_car = null;
         }
         if(this.m_buyWindow != null)
         {
            this.m_buyWindow.parent.removeChild(this.m_buyWindow);
            this.m_buyWindow = null;
         }
         this.m_buyCarHint = null;
      }
      
      public function OnMainTimer(param1:Number) : void
      {
      }
      
      private function OnLogoClick(param1:MouseEvent) : void
      {
         NotDoppler.Click("garage_logo");
      }
   }
}

