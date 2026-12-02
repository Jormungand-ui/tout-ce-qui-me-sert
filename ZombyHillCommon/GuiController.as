package ZombyHillCommon
{
   import FGKit.Application;
   import FGKit.Utils;
   import ZombyHill.Objects.Hint_day;
   import ZombyHill.Objects.Hint_gun;
   import ZombyHill.Objects.Hint_out_of_ammo;
   import ZombyHill.Objects.Hint_out_of_boost;
   import ZombyHill.Objects.Hint_out_of_fuel;
   import ZombyHill.Objects.Hint_window;
   import ZombyHill.Objects.Hint_window_boost;
   import ZombyHill.Objects.LevelCompelte;
   import ZombyHill.Objects.LevelCompelte_time_kill;
   import ZombyHill.Objects.Panel;
   import ZombyHill.Objects.PauseMenu;
   import ZombyHill.Objects.final_text;
   import ZombyHill.Objects.kill_hint;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   
   public class GuiController
   {
      
      private var m_gameLogic:ZombyHillGameLogic;
      
      private var m_successScreen:MovieClip;
      
      private var m_pauseScreen:PauseMenu;
      
      private var m_guiScreen:Panel;
      
      private var m_guiBackBitmap:Bitmap;
      
      private var m_hintScreens:Array = [];
      
      private var m_curHintScreen:MovieClip = null;
      
      private var m_stuntText:kill_hint;
      
      private var m_messages:Array = [];
      
      private var m_shownMessages:Array = [];
      
      private var m_successScreenAnimTime:Number = 0;
      
      private var m_maxDistancebarWidth:Number = 0;
      
      private var m_successScreenAnimSpeed:Number = 1;
      
      public function GuiController(param1:ZombyHillGameLogic)
      {
         super();
         this.m_gameLogic = param1;
      }
      
      public function Init() : void
      {
         var _loc7_:DisplayObject = null;
         this.m_pauseScreen = new PauseMenu();
         this.m_pauseScreen.restartBtn.addEventListener(MouseEvent.CLICK,this.OnRaceAgainClicked,false,0,true);
         this.m_pauseScreen.garageBtn.addEventListener(MouseEvent.CLICK,this.OnGarageClicked,false,0,true);
         this.m_pauseScreen.continueBtn.addEventListener(MouseEvent.CLICK,this.OnContinueClicked,false,0,true);
         this.m_pauseScreen.music.visible = Music.Instance().IsEnabled();
         this.m_pauseScreen.music_off.visible = !Music.Instance().IsEnabled();
         this.m_pauseScreen.sound.visible = Sounds.IsEnabled();
         this.m_pauseScreen.sound_off.visible = !Sounds.IsEnabled();
         this.m_pauseScreen.music.addEventListener(MouseEvent.CLICK,this.OnMusicClick,false,0,true);
         this.m_pauseScreen.music_off.addEventListener(MouseEvent.CLICK,this.OnMusicClick,false,0,true);
         this.m_pauseScreen.sound.addEventListener(MouseEvent.CLICK,this.OnSoundClick,false,0,true);
         this.m_pauseScreen.sound_off.addEventListener(MouseEvent.CLICK,this.OnSoundClick,false,0,true);
         var _loc1_:Panel = new Panel();
         this.m_guiScreen = new Panel();
         var _loc2_:Array = ["arrow_speedometer","arrow_petrol","arrow_boost","counter_ammo","counter_dis","up_speedometer","up_boost","up_petrol","light_bt","btn_menuesc","doppler_logo"];
         var _loc3_:int = 0;
         while(_loc3_ < this.m_guiScreen.numChildren)
         {
            _loc7_ = this.m_guiScreen.getChildAt(_loc3_);
            _loc7_.visible = _loc2_.indexOf(_loc7_.name) != -1;
            _loc1_.getChildAt(_loc3_).visible = !_loc7_.visible;
            _loc3_++;
         }
         var _loc4_:UpgradeDesc = this.m_gameLogic.m_car.GetGraphic().GetObjectPropertyValue("upgrade") as UpgradeDesc;
         if(_loc4_.Boost == 0)
         {
            _loc1_.base_boost.visible = false;
            this.m_guiScreen.up_boost.visible = false;
            this.m_guiScreen.arrow_boost.visible = false;
         }
         if(_loc4_.Weapon == 0)
         {
            _loc1_.base_ammo.visible = false;
            this.m_guiScreen.counter_ammo.visible = false;
         }
         var _loc5_:ProgressData = ProgressManager.Instance().Progress();
         if(!this.m_gameLogic.m_isEditor)
         {
            if(_loc5_.day == 0)
            {
               this.m_hintScreens.push(new Hint_window());
            }
            if(_loc5_.hintsShown.indexOf("boost") == -1 && _loc4_.Boost > 0)
            {
               this.m_hintScreens.push(new Hint_window_boost());
               _loc5_.hintsShown.push("boost");
               ProgressManager.Instance().Update();
            }
            if(_loc5_.hintsShown.indexOf("weapon") == -1 && _loc4_.Weapon > 0)
            {
               this.m_hintScreens.push(new Hint_gun());
               _loc5_.hintsShown.push("weapon");
               ProgressManager.Instance().Update();
            }
            this.ShowNextHint();
         }
         this.m_guiBackBitmap = new Bitmap(new BitmapData(700,90,true,0));
         this.m_guiBackBitmap.y = 500 - 90;
         var _loc6_:Matrix = new Matrix();
         _loc6_.ty = -this.m_guiBackBitmap.y;
         this.m_guiBackBitmap.bitmapData.draw(_loc1_,_loc6_);
         this.m_gameLogic.GetContainer().addChild(this.m_guiBackBitmap);
         this.m_guiScreen.arrow_speedometer.rotation = -82;
         this.m_gameLogic.GetContainer().addChild(this.m_guiScreen);
         this.m_stuntText = new kill_hint();
         this.m_stuntText.stop();
         this.m_guiScreen.light_bt.gotoAndStop(0);
         this.m_guiScreen.btn_menuesc.addEventListener(MouseEvent.CLICK,this.OnEscMenuClicked,false,0,true);
         this.m_guiScreen.doppler_logo.addEventListener(MouseEvent.CLICK,this.OnLogoClick,false,0,true);
         this.m_pauseScreen.doppler_logo.addEventListener(MouseEvent.CLICK,this.OnPauseLogoClick,false,0,true);
         this.m_pauseScreen.more_games_Btn.addEventListener(MouseEvent.CLICK,this.OnPauseMoreGamesClick,false,0,true);
         if(NotDoppler.IsUse4399Branding())
         {
            this.m_guiScreen.doppler_logo.visible = false;
            this.m_pauseScreen.doppler_logo.visible = false;
            this.m_pauseScreen.more_games_Btn.visible = false;
         }
      }
      
      private function OnMusicClick(param1:MouseEvent) : void
      {
         Music.Instance().Toggle();
         this.m_pauseScreen.music.visible = Music.Instance().IsEnabled();
         this.m_pauseScreen.music_off.visible = !Music.Instance().IsEnabled();
      }
      
      private function OnSoundClick(param1:MouseEvent) : void
      {
         Sounds.Toggle();
         this.m_pauseScreen.sound.visible = Sounds.IsEnabled();
         this.m_pauseScreen.sound_off.visible = !Sounds.IsEnabled();
         this.m_gameLogic.GetWorld().GetSoundContext().SetEnabled(Sounds.IsEnabled());
      }
      
      public function ShowNextHint() : void
      {
         if(this.m_curHintScreen != null)
         {
            this.m_curHintScreen.parent.removeChild(this.m_curHintScreen);
            this.m_curHintScreen = null;
         }
         if(this.m_hintScreens.length > 0)
         {
            this.m_curHintScreen = this.m_hintScreens.shift();
            this.m_curHintScreen.Ok_btn.addEventListener(MouseEvent.CLICK,this.OnHintScreenOkClick,false,0,true);
            this.m_guiScreen.addChild(this.m_curHintScreen);
         }
         else
         {
            this.ShowMessage(Hint_day);
         }
      }
      
      private function OnHintScreenOkClick(param1:MouseEvent) : void
      {
         this.ShowNextHint();
      }
      
      public function IsShowingHint() : Boolean
      {
         return this.m_curHintScreen != null;
      }
      
      public function IsPaused() : Boolean
      {
         return this.m_pauseScreen != null && this.m_pauseScreen.parent != null;
      }
      
      public function TogglePause() : void
      {
         if(this.IsPaused())
         {
            this.m_pauseScreen.parent.removeChild(this.m_pauseScreen);
         }
         else
         {
            this.m_gameLogic.GetContainer().addChild(this.m_pauseScreen);
            this.m_gameLogic.GetWorld().GetSoundContext().StopAll();
         }
      }
      
      public function ShowSuccessScreen() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ProgressData = ProgressManager.Instance().Progress();
         var _loc2_:Boolean = _loc1_.gameMode == ProgressData.MODE_TIME && _loc1_.day == ProgressData.TIME_ATTACK_DAYS - 1;
         if(_loc2_)
         {
            _loc3_ = Math.max(this.m_gameLogic.DistanceToFeet(this.m_gameLogic.GetReachedDistance()),_loc1_.maxDistanceFt);
            this.m_successScreen = new LevelCompelte_time_kill();
            this.m_successScreen.mainmenu_btn.addEventListener(MouseEvent.CLICK,this.OnMainMenuClicked,false,0,true);
            this.m_successScreen.reach.htmlText = "After 3 days you\'ve reached " + _loc3_ + " ft";
            if(Kongregate.API != null)
            {
               Kongregate.API.stats.submit("challengeDistance" + _loc1_.upgrades.Chasis,_loc3_);
            }
         }
         else
         {
            this.m_successScreen = new LevelCompelte();
            this.m_successScreen.Race.htmlText = "Day " + (_loc1_.day + 1) + "<br/> complete";
            this.m_successScreen.garage_btn.addEventListener(MouseEvent.CLICK,this.OnGarageClicked,false,0,true);
            this.m_successScreen.distance_money.text = "$0";
            this.m_successScreen.tricks_ctr.text = "$" + this.m_gameLogic.m_stuntMoney;
            this.m_successScreen.money_ctr.text = "$0";
         }
         this.m_successScreen.distance_ctr.text = "0";
         this.m_maxDistancebarWidth = this.m_successScreen.bar_current.width;
         this.m_successScreen.bar_current.width = 0;
         this.m_successScreen.bar_record.width = _loc1_.maxDistanceFt * this.m_maxDistancebarWidth / this.m_gameLogic.DistanceToFeet(this.m_gameLogic.GetTotalDistance());
         this.m_successScreen.bar_record.visible = false;
         this.m_successScreen.record.visible = _loc1_.maxDistanceFt > 0;
         this.m_successScreen.record.x += this.m_successScreen.bar_record.width;
         this.m_successScreenAnimSpeed = Math.max(3 - this.m_gameLogic.GetReachedDistance() / this.m_gameLogic.GetTotalDistance() * 2,1);
         this.m_gameLogic.GetContainer().addChild(this.m_successScreen);
      }
      
      public function IsTimeAttackComplete() : Boolean
      {
         return this.m_successScreen != null && this.m_successScreen is LevelCompelte_time_kill;
      }
      
      public function AnimateSuccessScreen(param1:Number) : void
      {
         if(this.m_successScreen == null || this.m_successScreenAnimTime == 1)
         {
            return;
         }
         this.m_successScreenAnimTime = Utils.AdvanceNumber(this.m_successScreenAnimTime,1,param1 * this.m_successScreenAnimSpeed);
         this.m_successScreen.distance_ctr.text = int(this.m_gameLogic.DistanceToFeet(this.m_gameLogic.GetReachedDistance() * this.m_successScreenAnimTime).toString()) + " ft";
         this.m_successScreen.bar_current.width = this.m_successScreenAnimTime * this.m_gameLogic.GetReachedDistance() * this.m_maxDistancebarWidth / this.m_gameLogic.GetTotalDistance();
         if(this.m_successScreen is LevelCompelte)
         {
            this.m_successScreen.distance_money.text = "$" + int(this.m_gameLogic.m_distanceMoney * this.m_successScreenAnimTime).toString();
            this.m_successScreen.money_ctr.text = "$" + int((this.m_gameLogic.m_distanceMoney + this.m_gameLogic.m_stuntMoney) * this.m_successScreenAnimTime).toString();
         }
      }
      
      public function OnRaceAgainClicked(param1:MouseEvent) : void
      {
         Application.Instance()["ChangeState"]("level",null);
      }
      
      public function OnContinueClicked(param1:MouseEvent) : void
      {
         this.TogglePause();
      }
      
      public function OnGarageClicked(param1:MouseEvent) : void
      {
         Application.Instance()["ChangeState"]("garage",null);
      }
      
      public function OnMainMenuClicked(param1:MouseEvent) : void
      {
         Application.Instance()["ChangeState"]("mainmenu",null);
      }
      
      public function OnEscMenuClicked(param1:MouseEvent) : void
      {
         if(this.m_gameLogic.m_state == ZombyHillGameLogic.STATE_PLAY && !this.IsPaused())
         {
            this.TogglePause();
         }
      }
      
      public function IsSuccessScreenShown() : Boolean
      {
         return this.m_successScreen != null && this.m_successScreen.parent != null;
      }
      
      public function Update(param1:Number) : void
      {
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:int = 0;
         var _loc15_:Number = NaN;
         var _loc2_:CarBehaviour = this.m_gameLogic.m_car.GetBehaviourByClass(CarBehaviour) as CarBehaviour;
         var _loc3_:Number = _loc2_.GetBody().GetVelocity().x;
         var _loc4_:Number = Utils.Clamp(_loc3_ / 1400,0,1);
         var _loc5_:Number = Utils.Lerp(-82,82,_loc4_);
         this.m_guiScreen.arrow_speedometer.rotation = Utils.AdvanceNumber(this.m_guiScreen.arrow_speedometer.rotation,_loc5_,param1 * 50);
         var _loc6_:Number = _loc2_.GetFuel();
         var _loc7_:Number = Utils.Clamp(_loc6_ / 26,0,1);
         var _loc8_:Number = Utils.Lerp(-140,-40,_loc7_);
         this.m_guiScreen.arrow_petrol.rotation = _loc8_;
         if(_loc6_ < 3)
         {
            this.m_guiScreen.light_bt.play();
         }
         if(_loc2_.GetFuel() == 0)
         {
            this.ShowMessage(Hint_out_of_fuel);
         }
         if(this.m_guiScreen.arrow_boost.visible)
         {
            _loc11_ = _loc2_.GetBoost();
            _loc12_ = Utils.Clamp(_loc11_ / 5.5,0,1);
            _loc13_ = Utils.Lerp(-140,-40,_loc12_);
            this.m_guiScreen.arrow_boost.rotation = _loc13_;
            if(_loc11_ == 0)
            {
               this.ShowMessage(Hint_out_of_boost);
            }
         }
         if(this.m_guiScreen.counter_ammo.visible)
         {
            _loc14_ = (this.m_gameLogic.m_car.GetBehaviourByClass(CarWeaponBehaviour) as CarWeaponBehaviour).GetAmmoCount();
            this.m_guiScreen.counter_ammo.text = _loc14_.toString();
            if(_loc14_ == 0)
            {
               this.ShowMessage(Hint_out_of_ammo);
            }
         }
         var _loc9_:* = 0;
         while(_loc9_ < this.m_messages.length)
         {
            _loc15_ = this.m_messages[_loc9_].time - param1;
            if(_loc15_ > 0)
            {
               this.m_messages[_loc9_].time = _loc15_;
               this.m_messages[_loc9_].message.alpha = _loc15_ * 2;
            }
            else
            {
               this.m_messages[_loc9_].message.parent.removeChild(this.m_messages[_loc9_].message);
               this.m_messages.splice(_loc9_,1);
               _loc9_--;
            }
            _loc9_++;
         }
         var _loc10_:int = this.m_gameLogic.DistanceToFeet(this.m_gameLogic.GetTotalDistance() - this.m_gameLogic.GetCurrentDistance());
         _loc10_ = Math.max(0,_loc10_);
         this.m_guiScreen.counter_dis.text = _loc10_.toString();
         this.AnimateSuccessScreen(param1);
      }
      
      public function ShowStuntText(param1:String) : void
      {
         this.HideStuntText();
         this.m_stuntText.Kill_text_inst.kill_text.htmlText = param1;
         this.m_guiScreen.addChild(this.m_stuntText);
         this.m_stuntText.gotoAndPlay(1);
      }
      
      public function HideStuntText() : void
      {
         if(this.m_stuntText != null && this.m_stuntText.parent != null)
         {
            this.m_stuntText.parent.removeChild(this.m_stuntText);
            this.m_stuntText.stop();
         }
      }
      
      public function ShowWinText() : void
      {
         var _loc1_:final_text = new final_text();
         _loc1_.final_txt.text = "You\'ve reached the goal in " + (ProgressManager.Instance().Progress().daysComplete + 1) + " days";
         this.m_guiScreen.addChild(_loc1_);
      }
      
      public function ShowMessage(param1:Class) : void
      {
         if(this.m_shownMessages.indexOf(param1) != -1)
         {
            return;
         }
         this.m_shownMessages.push(param1);
         var _loc2_:MovieClip = new param1();
         if(_loc2_ is Hint_day)
         {
            _loc2_.Day.text = "Day " + (ProgressManager.Instance().Progress().day + 1);
         }
         if(this.m_messages.length > 0)
         {
            _loc2_.y = this.m_messages[this.m_messages.length - 1].message.y - 20;
         }
         else
         {
            _loc2_.y = 20;
         }
         this.m_guiScreen.addChild(_loc2_);
         this.m_messages.push({
            "message":_loc2_,
            "time":2
         });
      }
      
      public function Dispose() : void
      {
         if(this.m_successScreen != null && this.m_successScreen.parent != null)
         {
            this.m_successScreen.parent.removeChild(this.m_successScreen);
         }
         this.m_successScreen = null;
         if(this.m_pauseScreen != null && this.m_pauseScreen.parent != null)
         {
            this.m_pauseScreen.parent.removeChild(this.m_pauseScreen);
         }
         this.m_pauseScreen = null;
         this.m_guiBackBitmap.parent.removeChild(this.m_guiBackBitmap);
         this.m_guiBackBitmap = null;
         this.m_guiScreen.parent.removeChild(this.m_guiScreen);
         this.m_guiScreen = null;
         this.m_stuntText = null;
      }
      
      private function OnLogoClick(param1:MouseEvent) : void
      {
         NotDoppler.Click("gameplay_logo");
      }
      
      private function OnPauseLogoClick(param1:MouseEvent) : void
      {
         NotDoppler.Click("pause_logo");
      }
      
      private function OnPauseMoreGamesClick(param1:MouseEvent) : void
      {
         NotDoppler.Click("pause_moregames");
      }
   }
}

