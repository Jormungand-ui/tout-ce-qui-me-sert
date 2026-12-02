package ZombyHill.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Tracker.Tracker;
   import ZombyHill.Application;
   import ZombyHill.Objects.Credits;
   import ZombyHill.Objects.Hint_window_challenge_no;
   import ZombyHill.Objects.Hint_window_challenge_yes;
   import ZombyHill.Objects.MainMenu;
   import ZombyHill.SlotWindow;
   import ZombyHillCommon.AppStoreWindow;
   import ZombyHillCommon.Music;
   import ZombyHillCommon.NotDoppler;
   import ZombyHillCommon.ProgressData;
   import ZombyHillCommon.ProgressManager;
   import ZombyHillCommon.PromotionBanner;
   import ZombyHillCommon.Sounds;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class MainMenuState extends AppState
   {
      
      private var m_gui:MainMenu;
      
      private var m_slotWindow:SlotWindow;
      
      private var m_firstLoad:Boolean = true;
      
      private var m_remoteButton:MovieClip;
      
      public function MainMenuState()
      {
         super();
      }
      
      override public function OnEnter(param1:ObjectWithProperties) : void
      {
         var sendComplete:int = 0;
         var sendCar:int = 0;
         var sendDistance:int = 0;
         var i:int = 0;
         var data:ProgressData = null;
         var warn:Hint_window_challenge_yes = null;
         var params:ObjectWithProperties = param1;
         Music.Instance().Play("game");
         if(this.m_firstLoad)
         {
            this.m_firstLoad = false;
            if(Kongregate.API != null)
            {
               sendComplete = int.MAX_VALUE;
               sendCar = -1;
               sendDistance = -1;
               i = 0;
               while(i < 3)
               {
                  data = ProgressManager.Instance().SlotProgress(i);
                  if(data != null)
                  {
                     if(data.gameMode == ProgressData.MODE_STORY && data.daysComplete != -1)
                     {
                        sendComplete = Math.min(sendComplete,data.daysComplete);
                     }
                     if(data.gameMode == ProgressData.MODE_STORY && data.upgrades.Chasis >= 0)
                     {
                        sendCar = Math.max(sendCar,data.upgrades.Chasis);
                     }
                     if(data.gameMode == ProgressData.MODE_TIME && data.day >= ProgressData.TIME_ATTACK_DAYS && data.upgrades.Chasis == 0)
                     {
                        sendDistance = Math.max(sendDistance,data.maxDistanceFt);
                     }
                  }
                  i++;
               }
               if(sendCar > -1)
               {
                  Kongregate.API.stats.submit("carBought",sendCar);
               }
               if(sendDistance > -1)
               {
                  Kongregate.API.stats.submit("challengeDistance0",sendDistance);
               }
               if(sendComplete < int.MAX_VALUE)
               {
                  Kongregate.API.stats.submit("storyComplete",sendComplete + 1);
               }
            }
         }
         this.m_gui = new MainMenu();
         Application.Instance().GetMainWindow().addChild(this.m_gui);
         this.m_gui.newGame.addEventListener(MouseEvent.CLICK,this.OnNewGameClick,false,0,true);
         this.m_gui.continueGame.addEventListener(MouseEvent.CLICK,this.OnContinueGameClick,false,0,true);
         this.m_gui.credits.addEventListener(MouseEvent.CLICK,this.OnCreditsClick,false,0,true);
         this.m_gui.TimeAtack.addEventListener(MouseEvent.CLICK,this.OnTimeAttackClick,false,0,true);
         this.m_gui.appstore.addEventListener(MouseEvent.CLICK,this.OnAppStoreClick,false,0,true);
         this.m_gui.appstore_cn.addEventListener(MouseEvent.CLICK,this.OnAppStoreClick,false,0,true);
         this.m_gui.addicting_games.addEventListener(MouseEvent.CLICK,this.OnAddictingClicked,false,0,true);
         if(NotDoppler.IsUse4399Branding())
         {
            this.m_gui.appstore.visible = false;
         }
         else
         {
            this.m_gui.appstore_cn.visible = false;
            this.m_remoteButton = PromotionBanner.GetButton();
            if(this.m_remoteButton != null)
            {
               this.m_gui.appstore.visible = false;
               this.m_remoteButton.addEventListener(MouseEvent.CLICK,this.OnAppStoreClick,false,0,true);
               this.m_gui.addChild(this.m_remoteButton);
               this.m_remoteButton.x = -this.m_gui.x;
               this.m_remoteButton.y = -this.m_gui.y + this.m_gui.stage.stageHeight - 5;
            }
         }
         if(!NotDoppler.IsUseAddictingGamesBranding(this.m_gui.root))
         {
            this.m_gui.addicting_games.visible = false;
         }
         else
         {
            this.m_gui.doppler_logo.visible = false;
         }
         this.m_gui.music.visible = Music.Instance().IsEnabled();
         this.m_gui.music_off.visible = !Music.Instance().IsEnabled();
         this.m_gui.sound.visible = Sounds.IsEnabled();
         this.m_gui.sound_off.visible = !Sounds.IsEnabled();
         this.m_gui.music.addEventListener(MouseEvent.CLICK,this.OnMusicClick,false,0,true);
         this.m_gui.music_off.addEventListener(MouseEvent.CLICK,this.OnMusicClick,false,0,true);
         this.m_gui.sound.addEventListener(MouseEvent.CLICK,this.OnSoundClick,false,0,true);
         this.m_gui.sound_off.addEventListener(MouseEvent.CLICK,this.OnSoundClick,false,0,true);
         this.m_gui.doppler_logo.addEventListener(MouseEvent.CLICK,this.OnLogoClick,false,0,true);
         this.m_gui.more_games_Btn.addEventListener(MouseEvent.CLICK,this.OnMoreGamesClick,false,0,true);
         if(NotDoppler.IsUse4399Branding())
         {
            this.m_gui.doppler_logo.visible = false;
            this.m_gui.more_games_Btn.visible = false;
         }
         this.m_slotWindow = new SlotWindow();
         this.m_slotWindow.Init(this.m_gui);
         if(params != null && params.GetBoolPropertyValue("challengeHint") == true)
         {
            warn = new Hint_window_challenge_yes();
            this.m_gui.addChild(warn);
            warn.yes.addEventListener(MouseEvent.CLICK,function(param1:Event):void
            {
               warn.parent.removeChild(warn);
               OnTimeAttackClick(null);
            },false,0,false);
            warn.no.addEventListener(MouseEvent.CLICK,function(param1:Event):void
            {
               warn.parent.removeChild(warn);
            },false,0,false);
            new AppStoreWindow().Show(this.m_gui);
         }
      }
      
      private function OnNewGameClick(param1:MouseEvent) : void
      {
         this.m_slotWindow.Show(SlotWindow.MODE_NEWSTORY);
      }
      
      private function OnAppStoreClick(param1:MouseEvent) : void
      {
         MochiBot.track(this.m_gui.root as Sprite,"2504d5a7");
         new AppStoreWindow().Show(this.m_gui);
      }
      
      private function OnContinueGameClick(param1:MouseEvent) : void
      {
         this.m_slotWindow.Show(SlotWindow.MODE_CONTINUE);
      }
      
      private function OnTimeAttackClick(param1:MouseEvent) : void
      {
         var warn:Hint_window_challenge_no = null;
         var e:MouseEvent = param1;
         if(ProgressManager.Instance().IsGameComplete())
         {
            this.m_slotWindow.Show(SlotWindow.MODE_NEWTIMEATTACK);
         }
         else
         {
            warn = new Hint_window_challenge_no();
            this.m_gui.addChild(warn);
            warn.ok_btn.addEventListener(MouseEvent.CLICK,function(param1:Event):void
            {
               warn.parent.removeChild(warn);
            },false,0,false);
         }
      }
      
      private function OnCreditsClick(param1:MouseEvent) : void
      {
         var credits:Credits = null;
         var e:MouseEvent = param1;
         Tracker.Counter("ShowCredits");
         credits = new Credits();
         this.m_gui.addChild(credits);
         credits.build.text = "Build " + new String("08.08.2013").replace(/[.]/g,"");
         credits.backBtn.addEventListener(MouseEvent.CLICK,function(param1:Event):void
         {
            credits.parent.removeChild(credits);
         },false,0,false);
      }
      
      private function OnMusicClick(param1:MouseEvent) : void
      {
         Music.Instance().Toggle();
         this.m_gui.music.visible = Music.Instance().IsEnabled();
         this.m_gui.music_off.visible = !Music.Instance().IsEnabled();
      }
      
      private function OnSoundClick(param1:MouseEvent) : void
      {
         Sounds.Toggle();
         this.m_gui.sound.visible = Sounds.IsEnabled();
         this.m_gui.sound_off.visible = !Sounds.IsEnabled();
      }
      
      override public function OnLeave() : void
      {
         this.m_gui.parent.removeChild(this.m_gui);
         this.m_gui = null;
         this.m_slotWindow.Dispose();
         this.m_slotWindow = null;
         if(this.m_remoteButton != null)
         {
            this.m_remoteButton.removeEventListener(MouseEvent.CLICK,this.OnAppStoreClick);
         }
      }
      
      private function OnLogoClick(param1:MouseEvent) : void
      {
         NotDoppler.Click("mainmenu_logo");
      }
      
      private function OnMoreGamesClick(param1:MouseEvent) : void
      {
         NotDoppler.Click("mainmenu_moregames");
      }
      
      private function OnAddictingClicked(param1:MouseEvent) : void
      {
         navigateToURL(new URLRequest("http://www.addictinggames.com"));
      }
   }
}

